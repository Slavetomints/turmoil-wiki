# frozen_string_literal: true

require "cgi"

# Looks things up in _data/game and turns two bits of shorthand in page text into real content:
#   {RigPrice}  {SiloPrice.0}  {RefineryPrice@underground}  {= RigPrice + 40 * PipeUnitPrice.0}  a level value
#   {up:pipe-width-3.PipeOilTransfer}   what an upgrade sets that value to
#   {@services.dice.costs.0}            anything else in the data, by file, id and keys
#   [[Pipe Width]]  [[Rig|a rig]]  [[tools:mole|moles]]   a link to a page by its title, alias or folder:name
module Game
  FILES = { "upgrades" => "upgrades", "buildings" => "buildings", "treasures" => "treasures", "areas" => "areas", "people" => "people",
            "achievements" => "achievements", "versions" => "versions" }.freeze
  CAMPAIGNS = { "turmoil" => "Turmoil", "thio" => "The Heat Is On", "underground" => "Deeper Underground", "turmoil_mpmap" => "Multiplayer", "deep" => "Deep Mode" }.freeze

  module_function

  def data(site, file) = site.data.dig("game", file, "data") || raise("no data file #{file}")
  def row(site, file, id) = index(site, file)[id] || raise("#{file} has no #{id}")

  def index(site, file)
    (site.config["game_index"] ||= {})[file] ||= data(site, file).to_h { |r| [r["id"] || r["field"], r] }
  end

  def level(site, path)
    path, camp = path.split("@")
    field, at = path.split(".")
    value = index(site, "raw_level")[field] or raise "no level value #{field}"
    value = value[camp || "turmoil"]
    value = value[(at || 0).to_i] if value.is_a?(Array)
    value
  end

  def upgraded(site, path)
    path, camp = path.split("@")
    id, field, at = path.split(".")
    camps = row(site, "upgrades", id)["campaigns"]
    set = (camp ? camps[camp] : camps.values.first)["effects"].select { |e| e["field"] == field }
    (set[(at || 0).to_i] || raise("#{id} does not set #{field}"))["after"]
  end

  def dig(site, path)
    file, *keys = path.split(".")
    keys.reduce(data(site, file)) do |at, k|
      found = at.is_a?(Array) ? (k.match?(/\A\d+\z/) ? at[k.to_i] : at.find { |r| r["id"] == k }) : at[k]
      found.nil? ? raise("#{path}: nothing at #{k}") : found
    end
  end

  def value(site, token)
    case token
    when /\A=(.+)\z/
      sum = $1.gsub(/up:[\w-]+\.\w+(?:\.\d+)?(?:@\w+)?|@[a-z]\w*(?:\.[\w-]+)+|[A-Z]\w+(?:\.\d+)?(?:@\w+)?/) { |t| "(#{value(site, t).to_f})" }
      raise "odd sum #{token}" unless sum.match?(%r{\A[\d\s().+*/e-]+\z})

      eval(sum) # rubocop:disable Security/Eval -- only digits and operators get this far
    when /\Aup:(.+)\z/ then upgraded(site, $1)
    when /\A@(.+)\z/ then dig(site, $1)
    else level(site, token)
    end
  end

  def number(value, places = 2)
    return value.to_s unless value.is_a?(Numeric)

    whole, part = format("%.#{places}f", value).split(".")
    part = part.to_s.sub(/0+\z/, "")
    [whole.gsub(/(\d)(?=(\d{3})+\z)/, '\1,'), part].reject(&:empty?).join(".")
  end

  TOKEN = /\{(=[^{}%\n]+?|up:[\w.@-]+|@[a-z]\w*\.[\w.-]+|[A-Z][A-Za-z0-9]+(?:\.\d+)?(?:@\w+)?)(?::(\d))?\}/

  def fill(site, text)
    text.gsub(TOKEN) do
      m = $~
      v = value(site, m[1])
      cents = m.pre_match.end_with?("$") && !m[2] && v.is_a?(Float) && v < 100 && v != v.round
      cents ? format("%.2f", v) : number(v, (m[2] || 2).to_i)
    end
  end

  # title, alias and folder:name => page
  def names(site)
    site.config["page_names"] ||= begin
      all = {}
      docs = site.documents + site.pages.select { |p| p.data["title"] }
      docs.each { |d| all["#{d.collection.label}:#{d.basename_without_ext}"] = d if d.respond_to?(:collection) }
      docs.each { |d| all[d.data["title"].to_s.downcase] ||= d unless d.data["common"] }
      docs.each { |d| Array(d.data["names"]).each { |n| all[n.downcase] ||= d } }
      all
    end
  end

  # collection and data id => page
  def owners(site)
    site.config["page_owners"] ||= site.collections.each_with_object({}) do |(label, c), all|
      c.docs.each { |d| Array(d.data["ids"]).each { |i| all["#{label}/#{i}"] = d } }
    end
  end

  def link(site, name, text = nil)
    text ||= name.sub(/\A[a-z]+:/, "")
    page = names(site)[name.downcase] || owners(site)[name]
    unless page
      (site.config["lost_links"] ||= Hash.new(0))[name] += 1
      return CGI.escapeHTML(text)
    end
    %(<a href="#{site.config['baseurl']}#{page.url}">#{text.include?('<') ? text : CGI.escapeHTML(text)}</a>)
  end

  def links(site, text)
    text.gsub(/\[\[([^\]|]+)(?:\|([^\]]+))?\]\]/) { link(site, $1, $2) }
  end

  def picture(site, name)
    key = name.to_s.sub(/\.(png|jpg|webp)\z/, "")
    site.data.dig("game", "pictures", "data", key) || raise("no picture #{key}, run site_art.py")
  end

  # img tag. Shown at natural size or smaller, so nothing gets blown up and blurry.
  def image(site, name, alt = "", cls = nil, tall = nil)
    p = picture(site, name)
    w, h = p["w"], p["h"]
    w, h = (w * tall.to_f / h).round, tall.to_i if tall && h > tall.to_i
    %(<img#{" class=\"#{cls}\"" if cls} src="#{site.config['baseurl']}/assets/art/#{p['file']}" alt="#{CGI.escapeHTML(alt.to_s)}" width="#{w}" height="#{h}" loading="lazy">)
  end

  module Filters
    def site_of = @context.registers[:site]
    def wl(name, text = nil) = Game.link(site_of, name, text)
    def art(name, alt = "", cls = nil, tall = nil) = Game.image(site_of, name, alt, cls, tall)
    def art_url(name) = "/assets/art/#{Game.picture(site_of, name)['file']}"
    def row_of(id, file) = Game.row(site_of, file, id)
    def level_value(path) = Game.level(site_of, path)
    def fill(text) = Game.links(site_of, Game.fill(site_of, text.to_s))
    def num(value, places = 2) = value.nil? ? "" : Game.number(value, places)
    def usd(value) = value.nil? ? "" : "$#{value.is_a?(Float) && value < 100 ? format('%.2f', value) : Game.number(value, 0)}"
    def campaign(key) = Game::CAMPAIGNS[key] || key
    def day(value) = value ? Date.parse(value.to_s).strftime("%-d %B %Y") : ""
    def range(pair, places = 0) = pair[0] == pair[1] ? Game.number(pair[0], places) : "#{Game.number(pair[0], places)} to #{Game.number(pair[1], places)}"

    # A tenant or guy key such as "mayor2" or "guy1" => link to the person
    def person(key)
      p = Game.data(site_of, "people").find { |x| x["keys"].include?(key) || x["id"] == key } or raise "nobody is called #{key}"
      Game.link(site_of, "people/#{p['id']}", p["name"])
    end

    def family_of(id)
      doc = Game.owners(site_of)["upgrades/#{id}"]
      doc ? doc.data["title"] : Game.row(site_of, "upgrades", id)["name"]
    end

    # An upgrade by id or by the game's own key, as a link with its level when the page covers several
    def upgrade(id)
      u = Game.data(site_of, "upgrades").find { |x| x["id"] == id || x["key"] == id } or raise "no upgrade #{id}"
      doc = Game.owners(site_of)["upgrades/#{u['id']}"] or return Game.full_name(u)
      Game.link(site_of, "upgrades/#{u['id']}", Game.step(doc, u))
    end

    def step_name(id, page) = Game.short(page["ids"], id)
  end

  # "Silo Size 2" for an upgrade whose page isn't written yet
  def full_name(row)
    group, name = row.values_at("group", "name")
    %w[Pipe Silo Rig Joint Dowser Mole Scanner Wagon].include?(group) && !name.downcase.include?(group.downcase) ? "#{group} #{name}" : name
  end

  # "Pipe Width 2" out of the page "Pipe Width" and the upgrade "Width 2"
  def step(doc, row)
    many = Array(doc.data["ids"])
    many.size > 1 ? "#{doc.data['title']} #{row['name'][/\d+\z/] || many.index(row['id']) + 1}" : doc.data["title"]
  end

  def short(ids, id) = id[/\d+\z/] || (ids.index(id) + 1).to_s

  # {% art Name | what it shows | caption %}
  class Art < Liquid::Tag
    def render(context)
      name, alt, text, tall = @markup.split("|").map(&:strip)
      site = context.registers[:site]
      img = Game.image(site, name, alt, nil, tall)
      %(<figure class="pic">#{img}#{"<figcaption>#{Game.links(site, Game.fill(site, text))}</figcaption>" if text && !text.empty?}</figure>)
    end
  end
end

Liquid::Template.register_filter(Game::Filters)
Liquid::Template.register_tag("art", Game::Art)
Jekyll::Hooks.register(:site, :after_reset) { |s| %w[game_index page_names page_owners lost_links].each { |k| s.config.delete(k) } }
Jekyll::Hooks.register(%i[pages documents], :pre_render) do |doc|
  next unless doc.content && doc.data["fill"] != false && !doc.data["generated"] && doc.output_ext == ".html"

  doc.content = Game.links(doc.site, Game.fill(doc.site, doc.content))
rescue RuntimeError => e
  raise "#{doc.relative_path}: #{e.message}"
end
Jekyll::Hooks.register(:site, :post_render) do |s|
  lost = s.config["lost_links"]
  Jekyll.logger.warn("No page yet:", "#{lost.size} names, #{lost.sort_by { |_, n| -n }.first(60).map { |k, n| "#{k} (#{n})" }.join(', ')}") if lost
end

# Upgrade effects in words
module Effects
  def show(value, field)
    unit = (site_of.data["fields"][field] || [field, ""])[1]
    return value.to_f.positive? ? "Yes" : "No" if unit == "yes"
    return "Not available" if value.nil? || value.to_f.negative? || (unit == "root" && value.to_f.zero?)

    case unit
    when "$" then "$#{Game.number(value, 0)}"
    when "%" then "#{Game.number(value * 100, 0)}%"
    when "x" then "#{Game.number(value)}x"
    when "root" then Game.number(Math.sqrt(value), 0)
    else Game.number(value)
    end
  end

  # One line per thing the family changes: label, start value, then the value after each level.
  # The fallback only covers levels that do not touch the field.
  def effect_table(ids)
    rows = ids.map { |i| Game.row(site_of, "upgrades", i) }
    first = rows.map { |r| (r["campaigns"]["turmoil"] || r["campaigns"].values.first)["effects"] }
    keys = first.flatten.map { |e| e["field"] }.uniq
    keys.map do |k|
      seen = nil
      cells = first.map do |list|
        hit = list.find { |e| e["field"] == k }
        seen = hit["after"] if hit
        hit ? show(hit["after"], k) : (seen.nil? ? "" : show(seen, k))
      end
      start = first.flatten.find { |e| e["field"] == k }["before"]
      own = %w[SiloPrice WagonUpgradePrice RigSpeedPrice].include?(k)
      label = (site_of.data["fields"][k] || raise("fields.yml has no #{k}"))[0]
      { "label" => label, "start" => own ? "" : show(start, k), "cells" => own ? first.map { |l| (h = l.find { |e| e["field"] == k }) ? show(h["after"], k) : "" } : cells }
    end
  end

  # Upgrades that touch any of these level values
  def changed_by(fields)
    Game.data(site_of, "upgrades").select { |u| u["campaigns"].values.any? { |c| c["effects"].any? { |e| fields.include?(e["field"]) } } }.map do |u|
      c = u["campaigns"].values.first
      hits = c["effects"].select { |e| fields.include?(e["field"]) }.uniq { |e| e["field"] }
      { "id" => u["id"], "price" => c["price"], "camps" => u["campaigns"].keys, "what" => hits.map { |e| "#{site_of.data['fields'][e['field']][0]}: #{show(e['after'], e['field'])}" }.join("<br>") }
    end
  end

  # Pages about whatever a list of [label, "text with {tokens}"] facts names
  def facts(list) = (list || []).map { |k, v| { "k" => k, "v" => Game.links(site_of, Game.fill(site_of, v.to_s)) } }
  def sum_price(ids, camp) = ids.sum { |i| Game.row(site_of, "upgrades", i)["campaigns"].dig(camp, "price").to_i }
  def shop(key, _ = nil)
    b = Game.data(site_of, "buildings").find { |x| x["id"] == key || x["campaigns"].values.any? { |c| c["key"] == key } } or raise "no shop #{key}"
    Game.link(site_of, "buildings/#{b['id']}", b["name"] == "Water" ? "Water tower" : b["name"])
  end
  # Who runs a shop in a campaign
  def keeper(shop, camp)
    b = Game.data(site_of, "buildings").find { |x| x["campaigns"].dig(camp, "key") == shop } or return nil
    Game.data(site_of, "people").find { |x| x["keys"].include?(b["campaigns"][camp]["guy"]) }
  end
  def by_campaign(rows, key) = rows.select { |r| r["campaigns"][key] }
  # "The price is $@{x}" => "The price is $…"
  def said(text, params = nil) = CGI.escapeHTML(text.to_s.gsub(/@\{(\w+)\}/) { (params || {})[$1] || "…" }).gsub("\n", "<br>")
end
Liquid::Template.register_filter(Effects)
