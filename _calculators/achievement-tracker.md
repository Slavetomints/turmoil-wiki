---
layout: default
title: Achievement tracker
names: [achievement checklist, achievements list, tracker]
order: 2
pic: ach-cake
about: "Tick off all 39 Turmoil achievements. Saved in your browser."
see: ["Achievements"]
---
<p><strong id="count"></strong> Your ticks are saved in this browser.</p>
<div class="scroll"><table id="tracker"><thead><tr><th>Done</th><th></th><th>Achievement</th><th>What to do</th></tr></thead><tbody>{% for a in site.data.lists.achievements %}{% assign id = a.ids[0] %}{% assign row = site.data.game.achievements.data | where: "id", id | first %}<tr id="{{ id }}"><td><input type="checkbox" value="{{ id }}" aria-label="{{ a.title }}"></td><td>{{ a.pic | art: "", "", 46 }}</td><td><a href="{{ a.url | relative_url }}">{{ a.title }}</a></td><td>{{ row.text }}</td></tr>{% endfor %}</tbody></table></div>
<noscript><p>Ticking needs JavaScript.</p></noscript>
<script>
(() => {
  const boxes = [...document.querySelectorAll('#tracker input')], count = document.getElementById('count');
  let done = [];
  try { done = JSON.parse(localStorage.getItem('achievements')) || []; } catch {}
  const show = () => { count.textContent = `${boxes.filter(b => b.checked).length} of ${boxes.length} done.`; };
  for (const b of boxes) {
    b.checked = done.includes(b.value);
    b.addEventListener('change', () => { try { localStorage.setItem('achievements', JSON.stringify(boxes.filter(x => x.checked).map(x => x.value))); } catch {} show(); });
  }
  show();
})();
</script>
