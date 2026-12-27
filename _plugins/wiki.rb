# frozen_string_literal: true

require "cgi"
require "json"

# Everything around the text of a page: titles and descriptions, dates, search index, category pages, contents list,
# numbered sources and "What links here".
module Wiki
  GAME = "Turmoil"
  # collection => [what one is called, list page title, list page address]
  PARTS = {
    "upgrades" => ["Upgrade", "Upgrades", "/upgrades/"], "tools" => ["Building or tool", "Buildings and tools", "/tools/"], "companies" => ["Oil company", "Oil companies", "/companies/"],
    "ground" => ["Underground", "Under the ground", "/ground/"], "treasures" => ["Treasure", "Treasures", "/treasures/"], "animals" => ["Animal", "Animals", "/animals/"],
    "buildings" => ["Town building", "Town buildings", "/town/"], "services" => ["Town service", "Deals and services", "/services/"], "auctions" => ["Auction", "Auctions", "/auctions/"],
    "areas" => ["Area", "Areas", "/areas/"], "maps" => ["Map", "Maps", "/maps/"], "people" => ["Character", "People", "/people/"],
    "campaigns" => ["Campaign", "Campaigns and modes", "/campaigns/"], "awards" => ["Multiplayer award", "Multiplayer awards", "/awards/"],
    "achievements" => ["Achievement", "Achievements", "/achievements/"], "mechanics" => ["Mechanic", "How it works", "/mechanics/"], "music" => ["Music", "Music", "/music/"],
    "versions" => ["Game version", "Game versions", "/versions/"], "cut" => ["Cut or unused", "Cut and unused", "/cut/"], "reference" => ["Reference", "Reference", "/reference/"],
    "calculators" => ["Calculator", "Calculators", "/calculators/"], "guides" => ["Guide", "Guides", "/guides/"], "walkthroughs" => ["Walkthrough", "Walkthroughs", "/walkthroughs/"]
  }.freeze
  BODY = %r{<!--body-->(.*)<!--/body-->}m

  module_function

  def part(doc) = doc.respond_to?(:collection) ? doc.collection.label : nil
  def path(doc) = doc.respond_to?(:relative_path) ? doc.relative_path : doc.path

  class Build < Jekyll::Generator
    priority :lowest

    def generate(site)
      @site = site
      @dates = dates
      docs = site.pages.select(&:html?) + site.pages.select { |p| p.ext == ".md" } + site.documents
      docs.uniq.each { |d| finish(d) unless d.data["layout"] == "progress" }
      site.data["lists"] = lists
      site.data["search"] = docs.uniq.reject { |d| d.data["sitemap"] == false || d.data["layout"] == "progress" || d.url == "/" }.map { |d| entry(d) }
      site.data["changes"] = changes(docs)
      site.data["parts"] = PARTS.map { |k, v| { "id" => k, "one" => v[0], "name" => v[1], "url" => v[2], "size" => site.collections[k]&.docs&.size.to_i } }
    end

    private

    def finish(doc)
      part = Wiki.part(doc)
      row = part && Game::FILES[part] && Array(doc.data["ids"]).first ? Game.row(@site, Game::FILES[part], Array(doc.data["ids"]).first) : nil
      title = doc.data["title"].to_s
      text = Game.links(@site, Game.fill(@site, (doc.data["about"] || about(part, title, row, doc)).to_s)).gsub(/<[^>]+>/, "")
      doc.data["about_text"] = text
      doc.data["seo_title"] = doc.url == "/" || doc.data["home"] ? "#{@site.config['title']}: #{GAME} stats and guides" : fit(title, doc.data["seo"] || hint(part), @site.config["title"])
      doc.data["seo_description"] = shorten(text.empty? ? @site.config["description"] : text)
      doc.data["pic"] ||= row && row["art"] || (part == "achievements" && row && "ach-#{row['id']}") || nil
      doc.data["pic"] = nil if doc.data["pic"] == ""
      pic = doc.data["pic"] && Game.picture(@site, doc.data["pic"])
      doc.data["seo_image"] = pic ? "/assets/art/#{pic['file']}" : nil
      parent = PARTS[part]
      doc.data["crumbs"] = doc.url == "/" || doc.data["home"] ? [] : [parent && parent[1..], [title, doc.url]].compact
      doc.data["changed"] = @dates[Wiki.path(doc)] || (@dates.empty? && File.file?(File.join(@site.source, Wiki.path(doc))) ? File.mtime(File.join(@site.source, Wiki.path(doc))).iso8601 : nil)
      doc.data["json_ld"] = JSON.generate("@context" => "https://schema.org", "@graph" => graph(doc)).gsub("</", '<\/')
      doc.data["kind"] = parent && parent[0]
    end

    def hint(part)
      { "upgrades" => "price and stats", "people" => "Turmoil character", "achievements" => "how to get it", "areas" => "levels and oil", "treasures" => "price and where to find it", "buildings" => "what it sells", "versions" => "patch notes" }[part]
    end

    def fit(title, hint, name)
      [["#{title}: #{hint}", hint], [title, true]].each { |t, ok| return "#{t} | #{name}" if ok && "#{t} | #{name}".length <= 65 }
      title.length <= 65 ? title : "#{title[0, 62].sub(/\s+\S*\z/, '')}..."
    end

    def about(part, title, row, doc)
      case part
      when "upgrades"
        c = row["campaigns"].values.first
        "#{title} in #{GAME} costs $#{Game.number(c['price'])} at the #{c['shop'] == 'water' ? 'water tower' : c['shop']}. Every level, what it changes and when it opens in each campaign."
      when "achievements" then "How to get #{title} in #{GAME}. #{row['text']}"
      when "people" then "#{title} in #{GAME}: #{row['playable'] ? 'where you can play them, what they are good at and what they say' : 'who they are, where you meet them and what they do'}."
      when "versions" then "#{title}, #{Date.parse(row['date']).strftime('%-d %B %Y')}. What changed in this #{GAME} update."
      when "treasures" then "#{title} in #{GAME}: where to dig it up, what buyers pay and what the underground market asks. #{row['text']}"
      when "areas" then "#{title} in #{GAME}: levels, plots, how much oil is under them and what gets in the way."
      when "buildings" then "The #{title} in #{GAME}: who runs it, when it opens and what you can do there."
      else ""
      end
    end

    def shorten(text, limit = 158)
      text = CGI.unescapeHTML(text.to_s).gsub(/\s+/, " ").strip
      text.length <= limit ? text : "#{text[0, limit - 3].sub(/\s+\S*\z/, '').sub(/[\s,.:;]+\z/, '')}..."
    end

    def entry(doc)
      base = @site.config["baseurl"].to_s
      { "t" => doc.data["title"], "k" => doc.data["kind"] || (doc.data["layout"] == "category" ? "Category" : "Page"), "u" => base + doc.url, "a" => doc.data["names"], "d" => doc.data["seo_description"], "i" => doc.data["seo_image"] && base + doc.data["seo_image"] }.compact
    end

    # Rows for the list pages, in the order a page asks for
    def lists
      PARTS.keys.to_h do |k|
        docs = (@site.collections[k]&.docs || []).sort_by { |d| [d.data["order"] || 999, d.data["title"].to_s.downcase] }
        [k, docs.map { |d| { "title" => d.data["title"], "url" => d.url, "pic" => d.data["pic"], "group" => d.data["group"], "about" => d.data["brief"] || first_line(d) || (d.data["about"] || part_text?(k) ? d.data["about_text"] : ""), "ids" => d.data["ids"], "kind" => d.data["kind"], "doc" => d } }]
      end
    end

    # First sentence of the page, for its card on the list page
    def first_line(doc)
      text = doc.content.to_s.lstrip
      return nil if text.empty? || text.match?(/\A[#<{*|\d-]/)

      text = Game.links(@site, Game.fill(@site, text[/\A.*?(?=\n\s*\n|\z)/m])).gsub(/<[^>]+>|\*\*/, "").gsub(/\s+/, " ")
      shorten(text[/\A.*?[^.\d][.!?](?=\s|\z)/] || text, 110)
    end

    def part_text?(part) = %w[treasures versions].include?(part)

    def graph(doc)
      base = @site.config["url"].to_s + @site.config["baseurl"].to_s
      game = { "@type" => "VideoGame", "@id" => "#{base}/#game", "name" => GAME, "url" => @site.config["steam_url"], "gamePlatform" => %w[PC Mac Linux], "author" => { "@type" => "Organization", "name" => "Gamious", "url" => @site.config["studio_url"] } }
      page = { "@type" => "WebPage", "url" => "#{base}#{doc.url}", "name" => doc.data["title"], "description" => doc.data["seo_description"], "inLanguage" => "en", "about" => { "@id" => "#{base}/#game" } }
      page["dateModified"] = doc.data["changed"] if doc.data["changed"]
      return [game, page] if doc.data["crumbs"].empty?

      list = [["Home", "/"], *doc.data["crumbs"]].each_with_index.map { |(t, u), i| { "@type" => "ListItem", "position" => i + 1, "name" => t, "item" => "#{base}#{u}" } }
      [game, page, { "@type" => "BreadcrumbList", "itemListElement" => list }]
    end

    def git(*args) = IO.popen(["git", "-C", @site.source, "-c", "core.quotePath=false", *args], err: File::NULL, &:read)

    # Last commit that touched each file. Empty before the first commit.
    def dates
      now = nil
      git("log", "--format=@%cI", "--name-only").each_line(chomp: true).with_object({}) { |l, all| l.start_with?("@") ? now = l[1..] : (all[l] ||= now unless l.empty?) }
    end

    def changes(docs)
      pages = docs.to_h { |d| [Wiki.path(d), d] }
      git("log", "-n", "60", "--format=@%H %cI %s", "--name-only").each_line(chomp: true).with_object([]) do |line, list|
        if line.start_with?("@")
          id, date, text = line[1..].split(" ", 3)
          text = text.to_s.sub(/\A\w+(\([^)]*\))?!?: /, "")
          list << { "id" => id, "date" => date, "text" => "#{text[0]&.upcase}#{text[1..]}", "pages" => [] }
        elsif (d = pages[line]) && d.data["layout"] != "progress"
          list.last["pages"] << { "title" => d.data["title"], "url" => d.url }
        end
      end
    end
  end

  # Category pages out of the `cats:` list on each page
  class Categories < Jekyll::Generator
    priority :low

    def generate(site)
      all = Hash.new { |h, k| h[k] = [] }
      site.documents.each { |d| auto(site, d).each { |c| all[c] << d } }
      made = all.select { |_, docs| docs.size > 1 }.sort.to_h do |name, docs|
        page = Jekyll::PageWithoutAFile.new(site, site.source, "categories/#{Jekyll::Utils.slugify(name)}", "index.html")
        page.data.merge!("title" => name, "layout" => "category", "generated" => true, "common" => true, "about" => "#{name} in Turmoil: #{docs.map { |d| d.data['title'] }.first(6).join(', ')}.", "members" => docs.sort_by { |d| d.data["title"].downcase })
        site.pages << page
        [name, page.url]
      end
      site.data["categories"] = made.map { |n, u| { "title" => n, "url" => u, "size" => all[n].size } }
      site.documents.each { |d| d.data["cat_links"] = auto(site, d).filter_map { |c| made[c] && { "title" => c, "url" => made[c] } } }
    end

    def auto(site, doc)
      part = Wiki.part(doc)
      list = Array(doc.data["cats"]).dup
      rows = Game::FILES[part] ? Array(doc.data["ids"]).map { |i| Game.row(site, Game::FILES[part], i) } : []
      case part
      when "upgrades"
        camps = rows.flat_map { |r| r["campaigns"].keys }.uniq
        list += camps.map { |c| "Upgrades in #{Game::CAMPAIGNS[c]}" } + rows.flat_map { |r| r["campaigns"].values.map { |c| c["shop"] } }.uniq.map { |s| "Sold at the #{s == 'water' ? 'water tower' : s}" }
      when "people"
        r = rows.first
        list += r["playable_in"].map { |c| "Playable in #{Game::CAMPAIGNS[c['campaign']]}" }.uniq if r["playable"]
        list << (r["playable"] ? "Playable characters" : "Townspeople")
      when "achievements"
        dlc = rows.first["text"][/\((The Heat Is On|Deeper Underground)\)/, 1] || doc.data["dlc"]
        list << (dlc ? "Achievements for #{dlc}" : "Achievements for the base game")
      when "areas" then list << "Areas in #{Game::CAMPAIGNS[rows.first['campaign']]}"
      when "versions" then list << "Updates from #{rows.first['date'][0, 4]}"
      when "treasures" then list << "The Heat Is On"
      end
      list.uniq
    end
  end

  # After every page is rendered
  module After
    SKIP = ["See also"].freeze
    LISTS = %w[section category home].freeze

    module_function

    def run(site)
      base = site.config["baseurl"].to_s
      docs = (site.pages + site.documents).select { |d| d.output&.match?(BODY) }
      known = docs.to_h { |d| [d.url, d] }
      prune(site, base)
      links = Hash.new { |h, k| h[k] = [] }
      docs.each do |d|
        next if LISTS.include?(d.data["layout"]) || d.data["list"]

        d.output[BODY, 1].scan(/href="#{Regexp.escape(base)}(\/[^"#?]*)/).flatten.uniq.each { |u| links[u] << d if known[u] && u != d.url }
      end
      docs.each do |d|
        list = []
        html, toc = headings(d.output[BODY, 1])
        html = mark(site, html, d, list)
        d.output = d.output.sub(BODY) { html }.sub("<!--toc-->") { contents(toc) }.sub("<!--sources-->") { sources(site, list) }.sub("<!--links-->") { backlinks(links[d.url], base) }
      end
    end

    # Menu entries and calculator buttons for pages that aren't written yet stay out
    def prune(site, base)
      urls = (site.pages + site.documents).map(&:url)
      (site.pages + site.documents).each do |d|
        d.output = d.output&.gsub(%r{<li><a href="#{Regexp.escape(base)}(/[^"#?]*)[^"]*">[^<]*</a></li>}) { |li| urls.include?($1) || $1.include?(".") ? li : "" }&.gsub(%r{<ul class="go">\s*</ul>}, "")
      end
    end

    def backlinks(from, base)
      return "" if from.empty?

      rows = from.sort_by { |d| d.data["title"].to_s.downcase }.map { |d| %(<li><a href="#{base}#{d.url}">#{CGI.escapeHTML(d.data['title'].to_s)}</a></li>) }
      %(<details class="fold"><summary>What links here (#{from.size})</summary><ul class="cols">#{rows.join}</ul></details>)
    end

    def headings(html)
      seen = html.scan(/\bid="([^"]+)"/).flatten
      depth = 0
      toc = []
      out = html.gsub(%r{<(/?)(details|a|aside|button|blockquote)\b[^>]*>|<h2([^>]*)>(.*?)</h2>}m) do |tag|
        if $2
          depth += $1.empty? ? 1 : -1
          next tag
        end
        attrs, inner = $3, $4
        next tag if depth.positive?

        text = inner.gsub(/<[^>]+>/, "").strip
        unless (id = attrs[/\bid="([^"]+)"/, 1])
          id = slug = Jekyll::Utils.slugify(CGI.unescapeHTML(text))
          n = 1
          id = "#{slug}-#{n += 1}" while seen.include?(id)
          seen << id
          attrs += %( id="#{id}")
        end
        toc << [id, text]
        %(<h2#{attrs}>#{inner}<a class="anchor" href="##{id}" aria-label="Link to #{text}">#</a></h2>)
      end
      [out, toc]
    end

    def contents(toc)
      return "" if toc.size < 3

      %(<nav class="pipe" aria-label="Contents"><p>Contents</p><ol>#{toc.map { |id, t| %(<li><a href="##{id}">#{t}</a></li>) }.join}</ol></nav>)
    end

    # Marks go after the last sentence of a section, or on a line under its table. Never in a heading.
    def mark(site, html, doc, list)
      conf = site.data["sources"]
      wanted = doc.data["sources"] || conf["defaults"][Wiki.part(doc) || doc.url] || {}
      wanted = { "All" => wanted } if wanted.is_a?(Array)
      parts = html.split(/(?=<h2\b)/)
      parts.unshift("") if html.start_with?("<h2")
      out = parts.each_with_index.map do |text, i|
        name = i.zero? ? "Lead" : CGI.unescapeHTML(text[%r{<h2[^>]*>(.*?)<a class="anchor"}m, 1].to_s.gsub(/<[^>]+>/, "")).strip
        kinds = wanted[name] || (SKIP.include?(name) || (i.zero? && wanted["Lead"].nil? && text !~ %r{<p>.*\w}) ? nil : wanted["All"])
        kinds ? place(text, kinds, list, conf["kinds"]) : text
      end.join
      list << "art" if out.include?("/assets/art/") && !list.include?("art")
      out
    end

    NOT_TEXT = %r{<(noscript|nav|figure|button|label|aside|blockquote|details|form)\b.*?</\1>|<ul class="[^"]*">.*?</ul>}m

    def place(html, kinds, list, known)
      numbers = kinds.map do |k|
        raise "unknown source #{k}" unless known.key?(k)

        list << k unless list.include?(k)
        list.index(k) + 1
      end
      sup = numbers.sort.map { |n| %(<sup class="src"><a href="#source-#{n}" aria-label="Source #{n}">[#{n}]</a></sup>) }.join
      masked = html.gsub(NOT_TEXT) { |s| " " * s.length }
      at = nil
      masked.scan(%r{<(p|li)\b[^>]*>((?:(?!<(?:p|li|ul|ol|table|div)\b).)*?)</\1>}m) { m = $~; at = m.end(2) if m[2].gsub(/<[^>]+>/, "").match?(/\w.*\w/m) }
      return html.dup.insert(at, sup) if at

      table = masked.rindex("</table>") or return html
      table += 8
      table += 6 if masked[table..].start_with?("</div>")
      html.dup.insert(table, %(<p class="src-line">Source: #{sup}</p>))
    end

    def sources(site, list)
      return "" if list.empty?

      rows = list.each_with_index.map do |k, i|
        s = site.data["sources"]["kinds"][k]
        text = CGI.escapeHTML(s["text"].gsub("BUILD", site.config["game_build"]))
        text = %(<a href="#{site.config[s['link']] || s['link']}">#{text}</a>) if s["link"]
        %(<li id="source-#{i + 1}">#{text}</li>)
      end
      %(<section class="sources"><h2 id="sources">Sources</h2><ol>#{rows.join}</ol></section>)
    end
  end
end

Jekyll::Hooks.register(:site, :post_render, priority: :high) { |site| Wiki::After.run(site) }
