import {launch} from './lib.mjs';
const {b,page}=await launch();
await page.goto('http://localhost:8080/?auto=1&hd=2');
await page.waitForFunction(()=>window.__ready,{timeout:60000});
await page.waitForTimeout(9000);
console.log(JSON.stringify(await page.evaluate(()=>({screen:__bomb.nav.screen,scores:Object.fromEntries(Object.entries(__bomb.nav.scores).map(([k,v])=>[k,+v.toFixed(2)]))}))));
await b.close();
