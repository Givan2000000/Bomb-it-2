import {chromium} from 'playwright-core';
import sparticuz from '@sparticuz/chromium';
const name=process.argv[2], ty=+process.argv[3], extra=process.argv[4]||'';
const exe=await sparticuz.executablePath();
const b=await chromium.launch({executablePath:exe,headless:true,args:[...sparticuz.args.filter(a=>!a.startsWith('--headless')),'--autoplay-policy=no-user-gesture-required']});
const page=await (await b.newContext({viewport:{width:1600,height:900}})).newPage();
page.on('console',m=>{const t=m.text();if(/error|warn|panic|exception/i.test(t))console.log('CON',t.slice(0,300))});page.on('pageerror',e=>console.log('PAGEERR',e.message));
await page.goto('http://localhost:8080/?auto=1&nav=0&hd=2'+extra);
await page.waitForFunction(()=>window.__ready,{timeout:90000});
await page.evaluate(()=>{const d=document.getElementById('dbg');if(d)d.remove();document.getElementById('toast').style.display='none'});
await page.waitForTimeout(12000);
const MX=90; const tap=async(x,y,w=1200)=>{await page.evaluate(([x,y])=>__bomb.tapAt(x,y),[x+MX,y]);await page.waitForTimeout(w)};
await tap(505,135,1800); await tap(309,332,1000); await tap(290,ty,1000);
await tap(405,425,5000);
await page.evaluate(()=>{__bomb.sendKey('keydown','Space');setTimeout(()=>__bomb.sendKey('keyup','Space'),80)});
for(let i=0;i<+(process.env.N||4);i++){await page.waitForTimeout(+(process.env.W||15000));await page.screenshot({path:`shots/${name}_${i}.png`});}
await page.screenshot({path:`shots/${name}.png`});
await b.close(); console.log('ok');
