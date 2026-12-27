// Node 18+ offline test for both copies of the calculator. No external packages.
const fs=require('node:fs'), path=require('node:path'), vm=require('node:vm'), assert=require('node:assert/strict');
const root=path.join(__dirname,'..');
const pages=['geometry-calibration.html','../lean-proofs/geometry-fixing.html'];
let baseline='';
for (const page of pages){
 const html=fs.readFileSync(path.join(root,page),'utf8');
 const scripts=Array.from(html.matchAll(/<script>([\s\S]*?)<\/script>/g),m=>m[1]).filter(s=>s.includes('function grid()'));
 assert.equal(scripts.length,1);
 if(baseline)assert.equal(scripts[0],baseline);
 baseline=scripts[0];
 const elements={};
 for (const m of html.matchAll(/\bid="r-([a-z0-9-]+)"/g)){
  const name=m[1];
  assert(!elements[name],name);
  elements[name]={value:name==='mode'?'pure':name==='unit'?'u':'',textContent:'',validity:{badInput:false},addEventListener(k,fn){this[k]=fn}};
 }
 vm.runInNewContext(baseline,{document:{getElementById:id=>elements[id.slice(2)]}},{timeout:3000});
 const f=id=>elements[id], text=id=>f(id).textContent;
 const fill=(...values)=>{for(let i=0;i<5;i++)f(i).value=String(values[i]??'');f(0).input()};
 const set=k=>{f('mode').value=k;f('mode').change()};
 const r=()=>['e','s','c'].map(x=>parseFloat(text(x)));
 const check=expected=>r().forEach((x,i)=>assert(Math.abs(x/expected[i]-1)<8e-10, x+' versus '+expected[i]));
 const invalid=()=>assert.equal(text('e'),'To be determined');
 const e=3/(2*Math.PI),uneq=[e,3*Math.sqrt(3)/(4*Math.PI),Math.sqrt(6)/(2*Math.PI)];
 invalid();
 for(const mode of ['pure','pairs','freq']){
  set(mode);invalid();f('equal').click();check([e,e,e]);f('unequal').click();check(uneq);f('clear').click();invalid();
 }
 set('pure');fill(3,2,3);check(uneq);assert.match(text('pred'),/3.464101615/);
 fill(3,5,5,7,0);assert.match(text('status'),/Within/);assert.match(text('status'),/predicted = 0 /);
 const keep=r();fill(3,5,5,'7.01','.01');assert.match(text('status'),/Within/);
 fill(3,5,5,'7.01001','.01');assert.match(text('status'),/Outside/);assert.deepEqual(r(),keep);
 fill('.3','.1',1);invalid();fill(3,2,1);invalid();fill(-1,2,2);invalid();fill(3,2,3,1,-1);invalid();
 fill(3,2);invalid();fill(3e-16,2e-16,3e-16);check(uneq.map(t=>t*1e-16));
 f('unit').value='fm';f('unit').change();invalid();
 set('pairs');fill(3,4,5);invalid();fill(8,3,4);invalid();fill(2,3,Math.sqrt(11),Math.sqrt(12),1e-10);
 check(uneq);assert.match(text('status'),/Within/);
 set('freq');fill(3,4,3,Math.sqrt(11),1e-10);assert.match(text('status'),/Within/);
 check([299792458,Math.sqrt(2)*299792458/4,Math.sqrt(3)*299792458/3]);
 console.log('PASS  '+page+'  Examples, blank state, units, both inverse formulas, mixed mode, decimal boundaries and reserved test.');
}

