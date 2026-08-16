import {spawn} from 'node:child_process';
const env={...process.env};
const api=spawn(process.execPath,['api-server.mjs'],{stdio:'inherit',env});
const vite=spawn(process.platform==='win32'?'node_modules/.bin/vite':'node_modules/.bin/vite',['--host','127.0.0.1'],{stdio:'inherit',env});
function stop(){try{api.kill('SIGTERM')}catch{}try{vite.kill('SIGTERM')}catch{}}
process.on('SIGINT',()=>{stop();process.exit(0)});process.on('SIGTERM',()=>{stop();process.exit(0)});
api.on('exit',code=>{if(code&&code!==0){console.error('API encerrada com código',code)}});
vite.on('exit',code=>{stop();process.exit(code??0)});
