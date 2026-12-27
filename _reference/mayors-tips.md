---
title: Mayor's tips
names: [tips, tip book, mayors tips]
pic: Mayor_Menu_Book_And_Vases_Shelf
order: 1
see: ["Tip Top", "Town Hall", "Tutorials"]
---
The mayor keeps a book of tips at the [[Town Hall]]. In the Turmoil campaign, opening all 20 earns [[Tip Top]].
{% for t in site.data.game.tips.data %}{% if t.in_tip_book %}
<h2>{{ t.name }}</h2>{% if t.art %}<div class="shot">{{ t.art | art: t.name, "tip", 260 }}</div>{% endif %}
<figure class="says"><span class="who">{{ "spr_portrait_mayor_0" | art: "The mayor", "", 110 }}</span><blockquote>{{ t.text | said }}</blockquote></figure>{% endif %}{% endfor %}
