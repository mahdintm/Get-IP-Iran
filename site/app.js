'use strict';
const search=document.querySelector('#search'), family=document.querySelector('#family'), format=document.querySelector('#format'), status=document.querySelector('#status');
const rows=[...document.querySelectorAll('tbody tr')];
function update(){
  const q=search.value.trim().toLowerCase(), f=family.value, ext=format.value;
  let visible=0;
  for(const row of rows){
    row.hidden=!row.dataset.search.includes(q);
    if(!row.hidden) visible++;
    const cell=row.querySelector('.downloads');
    cell.replaceChildren();
    const paths=ext==='json'?['country.json']:f==='both'&&ext==='rsc'?['list.rsc']:f==='both'?['ipv4.'+ext,'ipv6.'+ext]:[f+'.'+ext];
    for(const path of paths){
      const a=document.createElement('a');
      a.className='download';a.href='countries/'+row.dataset.code+'/'+path;
      a.setAttribute('download',row.dataset.code+'-'+path);
      a.textContent=paths.length===2?(path.startsWith('ipv4')?'IPv4 ↓':'IPv6 ↓'):'Download ↓';
      cell.append(a);
    }
  }
  status.textContent=visible+' regions · '+(ext==='json'?'JSON (IPv4 + IPv6)':family.selectedOptions[0].text+' · '+format.selectedOptions[0].text);
}
search.addEventListener('input',update);family.addEventListener('change',update);format.addEventListener('change',update);
