@echo off
cd /d "%~dp0build\web" || exit /b 1
title SahaOlcu - Yerel onizleme
echo Sag panel adresi: http://127.0.0.1:8789/
node -e "const http=require('http'),fs=require('fs'),path=require('path'),root=process.cwd(); const server=http.createServer((q,r)=>{let p;try{p=path.resolve(root,'.'+decodeURIComponent(new URL(q.url,'http://localhost').pathname.replace(/\/$/,'/index.html')))}catch{r.writeHead(400).end();return}if(!p.startsWith(root+path.sep)){r.writeHead(403).end();return}fs.readFile(p,(e,b)=>{r.writeHead(e?404:200,{'Content-Type':({'.js':'text/javascript','.wasm':'application/wasm','.html':'text/html','.json':'application/json'})[path.extname(p)]||'application/octet-stream'});r.end(e?'':b)})});server.listen(8789,'127.0.0.1',()=>http.get('http://127.0.0.1:8789/',r=>console.log('HTTP',r.statusCode)))"
