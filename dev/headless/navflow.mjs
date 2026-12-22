import {launch} from './lib.mjs';
const {b,page}=await launch();
await page.addInitScript(()=>{const mk=()=>({pressed:false,value:0});window.__pad={id:'fake',index:0,connected:true,mapping:'standard',buttons:Array.from({length:17},mk),axes:[0,0,0,0]};navigator.getGamepads=()=>[window.__pad,null,null,null];});
const press=async(i,ms=200)=>{await page.evaluate(i=>{__pad.buttons[i].pressed=true;__pad.buttons[i].value=1},i);await page.waitForTimeout(ms);await page.evaluate(i=>{__pad.buttons[i].pressed=false;__pad.buttons[i].value=0},i);await page.waitForTimeout(500)};
const wait=(s,t=20000)=>page.waitForFunction(s=>__bomb.nav.screen===s&&__bomb.nav.on,s,{timeout:t}).then(()=>true,()=>false);
const sc=()=>page.evaluate(()=>({screen:__bomb.nav.screen,game:__bomb.nav.game,idx:__bomb.nav.idx,sc:Object.fromEntries(Object.entries(__bomb.nav.scores).map(([k,v])=>[k,+v.toFixed(2)]))}));
await page.goto('http://localhost:8080/?auto=1&hd=2');
await page.waitForFunction(()=>window.__ready,{timeout:60000});
console.log('title',await wait('title',40000));
// START GAME -> settings
await press(0); console.log('settings',await wait('settings',40000),JSON.stringify((await sc()).sc));
// OK -> charselect
await press(0); console.log('charselect',await wait('charselect',30000),JSON.stringify((await sc()).sc));
// A confirma -> partida
await press(0,300); await page.waitForTimeout(500);
const t0=Date.now(); let g=false; while(Date.now()-t0<90000){ if((await sc()).game){g=true;break} await page.waitForTimeout(1500) }
console.log('partida detectada (nav para)',g,JSON.stringify(await sc()));
await page.screenshot({path:'shots/flow_end.png'});
await b.close();
