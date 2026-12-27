const form = document.getElementById('calc'), answer = document.getElementById('answer'), D = JSON.parse(document.getElementById('calc-data').textContent), F = form.elements;
const usd = x => `$${Math.round(x).toLocaleString('en-US')}`;
const facts = rows => `<dl class="facts">${rows.filter(Boolean).map(([k, v, n]) => `<div><dt>${k}</dt><dd>${v}${n ? `<small>${n}</small>` : ''}</dd></div>`).join('')}</dl>`;
const ticked = name => [...form.querySelectorAll(`[name=${name}]:checked`)].map(x => x.value);
const calcs = {
  cost: {
    build(own, want) {
      const camp = F.camp.value, groups = {};
      for (const u of D.upgrades) if (u.in[camp]) (groups[u.group] ??= []).push(u);
      document.getElementById('ticks').className = 'pick';
      document.getElementById('ticks').innerHTML = Object.entries(groups).map(([g, list]) => `<h3>${g}</h3>${list.map(u => `<div><span>${u.name} <small>${usd(u.in[camp][0])}</small></span><label><input type="checkbox" name="own" value="${u.id}"${own.includes(u.id) ? ' checked' : ''}>Own</label><label><input type="checkbox" name="want" value="${u.id}"${want.includes(u.id) ? ' checked' : ''}>Want</label></div>`).join('')}`).join('');
    },
    run() {
      const camp = F.camp.value, own = new Set(ticked('own')), want = ticked('want'), by = Object.fromEntries(D.upgrades.map(u => [u.id, u])), buy = new Set();
      const add = id => { if (own.has(id) || buy.has(id)) return; by[id].in[camp][2].forEach(add); buy.add(id); };
      want.forEach(add);
      const extra = [...buy].filter(id => !want.includes(id)), total = [...buy].reduce((t, id) => t + by[id].in[camp][0], 0), last = Math.max(0, ...[...buy].map(id => by[id].in[camp][1]));
      if (!buy.size) return '<p>Tick something under Want.</p>';
      return facts([['Cost', usd(total)], ['Upgrades to buy', buy.size], ['All on sale from', `Level ${last}`]]) + (extra.length ? `<p>Includes what they need first: ${extra.map(id => `${by[id].group} ${by[id].name}, ${usd(by[id].in[camp][0])}`).join('; ')}.</p>` : '');
    }
  }
};
const calc = calcs[form.dataset.calc], url = new URLSearchParams(location.search), list = k => (url.get(k) ?? '').split('.').filter(Boolean);
if (url.get('camp')) F.camp.value = url.get('camp');
calc.build?.(list('own'), list('want'));
const show = () => {
  answer.innerHTML = calc.run();
  const q = new URLSearchParams();
  for (const [k, v] of new FormData(form)) q.set(k, q.has(k) ? `${q.get(k)}.${v}` : v);
  history.replaceState(null, '', `?${q}`);
};
form.addEventListener('change', e => { if (e.target.name === 'camp') calc.build?.(ticked('own'), ticked('want')); show(); });
show();
document.getElementById('shared').hidden = false;
document.getElementById('share').addEventListener('click', e => navigator.clipboard?.writeText(location.href).then(() => { e.target.textContent = 'Copied'; setTimeout(() => { e.target.textContent = 'Copy link to this result'; }, 1500); }));
