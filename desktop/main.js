// Bomb It (widescreen) para desktop: serve a pasta web/ (mesmo app da TV, com bridge.js/gamepads) em 127.0.0.1 e abre no Chromium do Electron.
const {app,BrowserWindow,Menu,globalShortcut}=require('electron');
const http=require('http'),fs=require('fs'),path=require('path');
app.commandLine.appendSwitch('autoplay-policy','no-user-gesture-required');
app.commandLine.appendSwitch('disable-renderer-backgrounding');
// Oculta o cursor do mouse do sistema sobre o jogo (inclusive dentro do shadow DOM do player do Ruffle). --cursor mantém o cursor.
const HIDE_CURSOR='<style>*,*::before,*::after{cursor:none !important}</style><script>(function(){var css="*,*::before,*::after{cursor:none !important}";var a=Element.prototype.attachShadow;Element.prototype.attachShadow=function(o){var r=a.call(this,o);try{var st=document.createElement("style");st.textContent=css;r.appendChild(st)}catch(e){}return r}})()</script>';
const ROOT=path.join(__dirname,'web');
const MIME={'.html':'text/html; charset=utf-8','.js':'application/javascript; charset=utf-8','.json':'application/json','.png':'image/png','.wasm':'application/wasm','.css':'text/css'};
function serve(){return new Promise(res=>{
  const s=http.createServer((req,rsp)=>{
    let p=decodeURIComponent((req.url||'/').split('?')[0]); if(p==='/')p='/index.html';
    const f=path.normalize(path.join(ROOT,p));
    if(!f.startsWith(ROOT)){rsp.writeHead(403);return rsp.end();}
    fs.readFile(f,(e,d)=>{ if(e){rsp.writeHead(404);return rsp.end();}
      if(path.basename(f)==='index.html'&&!process.argv.includes('--webgpu')){
        d=Buffer.from(d.toString('utf8').replace('<head>','<head><script>try{Object.defineProperty(Navigator.prototype,"gpu",{get:function(){return undefined},configurable:true})}catch(e){}</script>'+(process.argv.includes('--cursor')?'':HIDE_CURSOR)),'utf8'); }
      rsp.writeHead(200,{'Content-Type':MIME[path.extname(f)]||'application/octet-stream','Cache-Control':'no-store'}); rsp.end(d); });
  });
  s.listen(0,'127.0.0.1',()=>res(s.address().port));
});}
if(!app.requestSingleInstanceLock()){app.quit();}
const LOGF=path.join(path.dirname(app.getPath('exe')),'bombit-log.txt');
function log(t){try{fs.appendFileSync(LOGF,new Date().toISOString()+' '+t+'\n')}catch(e){}}
try{fs.writeFileSync(LOGF,'')}catch(e){}
app.on('child-process-gone',(e,d)=>log('PROCESSO GPU/OUTRO caiu: '+JSON.stringify(d)));
app.on('render-process-gone',(e,w,d)=>log('RENDERER caiu: '+JSON.stringify(d)));
app.whenReady().then(async()=>{
  log('Electron '+process.versions.electron+' | Chromium '+process.versions.chrome+' | args '+process.argv.slice(1).join(' '));
  Menu.setApplicationMenu(null);
  const port=await serve();
  const windowed=process.argv.includes('--windowed');
  const win=new BrowserWindow({width:1280,height:738,show:false,autoHideMenuBar:true,backgroundColor:'#000000',title:'Bomb It',
    webPreferences:{backgroundThrottling:false,contextIsolation:true,nodeIntegration:false}});
  const focar=()=>{try{win.show();win.focus();win.webContents.focus();}catch(e){}};
  win.once('ready-to-show',()=>{ focar(); if(!windowed){ win.setFullScreen(true); } setTimeout(focar,400); setTimeout(focar,1500); });
  win.on('enter-full-screen',()=>{ setTimeout(focar,300); setTimeout(focar,1500); });
  win.on('blur',()=>log('janela perdeu o foco')); win.on('focus',()=>log('janela ganhou o foco'));
  // diagnostico de controles: foco, visibilidade e gamepads vistos pelo Chromium (primeiros ~60 s)
  let n=0; const iv=setInterval(()=>{ if(++n>20||win.isDestroyed()){clearInterval(iv);return;}
    win.webContents.executeJavaScript("JSON.stringify({foco:document.hasFocus(),vis:document.visibilityState,gamepads:Array.prototype.slice.call(navigator.getGamepads?navigator.getGamepads():[]).filter(Boolean).map(function(g){return g.id.slice(0,50)+' | mapping='+g.mapping+' | botoes='+g.buttons.length})})").then(t=>log('controles: '+t)).catch(()=>{}); },3000);
  const q=process.argv.find(a=>a.startsWith('--query='));
  const extra=q?q.slice(8):'';
  // hd=4 (padrao do bridge.js) gera "Invalid BitmapData" no Ruffle e deixa a tela cinza; usa hd=3 salvo pedido explicito
  win.loadURL('http://127.0.0.1:'+port+'/?auto=1'+(/(^|&)hd=/.test(extra)?'':'&hd=3')+(extra?'&'+extra:'')+(process.argv.includes('--debug')?'&dbg=1':''));
  const shot=process.argv.find(a=>a.startsWith('--shot='));
  if(shot) setTimeout(()=>win.webContents.capturePage().then(i=>{fs.writeFileSync(shot.slice(7),i.toPNG());app.quit()}),+(process.env.SHOT_MS||40000));
  win.webContents.on('console-message',(e,lv,msg)=>{ const m=(e&&typeof e.message==='string')?e.message:msg; const l=(e&&e.level!==undefined)?e.level:lv; if(/error|warn|fail|panic|exception|gpu|webgl|render/i.test(String(m))||l===3||l==='error') log('[console] '+String(m).slice(0,400)); });
  win.webContents.on('did-finish-load',()=>{ win.webContents.executeJavaScript("(function(){var c=document.createElement('canvas'),g=c.getContext('webgl2')||c.getContext('webgl');var x=g&&g.getExtension('WEBGL_debug_renderer_info');return 'webgl: '+(g?g.getParameter(g.VERSION)+(x?' | '+g.getParameter(x.UNMASKED_RENDERER_WEBGL):''):'INDISPONIVEL')+' | navigator.gpu: '+(typeof navigator.gpu)})()").then(t=>log(t)).catch(()=>{}); });
  win.webContents.on('did-finish-load',()=>setTimeout(()=>{ win.webContents.executeJavaScript("(function(){var p=document.querySelector('ruffle-player'),r=p&&p.shadowRoot,c=r&&r.querySelector('canvas');return 'cursor html='+getComputedStyle(document.documentElement).cursor+' | player='+(p?getComputedStyle(p).cursor:'-')+' | canvas='+(c?getComputedStyle(c).cursor:'(shadowRoot fechado/ausente)')})()").then(t=>log(t)).catch(()=>{}); },12000));
  win.webContents.on('before-input-event',(e,i)=>{ if(i.type!=='keyDown')return; if(i.key==='F11'){win.setFullScreen(!win.isFullScreen());e.preventDefault();} if(i.key==='F12'){win.webContents.toggleDevTools();e.preventDefault();} });
});
app.on('window-all-closed',()=>app.quit());
