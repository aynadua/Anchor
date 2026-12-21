// On-device food recognition (MobileCLIP-S0 + Anchor food head). No network, no key.
(function(){
const A={ready:null,sess:null};
function b64(s){const bin=atob(s);const u=new Uint8Array(bin.length);for(let i=0;i<bin.length;i++)u[i]=bin.charCodeAt(i);return u}
function load(src){return new Promise((ok,no)=>{const s=document.createElement('script');s.src=src;s.onload=ok;s.onerror=()=>no(new Error('load '+src));document.head.appendChild(s)})}
// model ships as a skeleton + half-precision weights; expand to the original fp32 file
function rebuild(V){
  const sk=b64(V.skel),hb=b64(V.half),h=new Uint16Array(hb.buffer,0,hb.length>>1);
  let tot=sk.length;for(const m of V.meta)tot+=m[1]*4;
  const out=new Uint8Array(tot),f=new Float32Array(1),fu=new Uint32Array(f.buffer);
  let sp=0,op=0,hp=0;
  const tab=new Float32Array(65536);for(let i=0;i<65536;i++){const s=i>>15,e=(i>>10)&31,m=i&1023;let v;if(e===0)v=m*Math.pow(2,-24);else if(e===31)v=m?NaN:Infinity;else v=(1+m/1024)*Math.pow(2,e-15);tab[i]=s?-v:v}
  for(const [at,n] of V.meta){out.set(sk.subarray(sp,at),op);op+=at-sp;sp=at;
    const dst=new Float32Array(n);for(let i=0;i<n;i++)dst[i]=tab[h[hp+i]];hp+=n;out.set(new Uint8Array(dst.buffer),op);op+=n*4}
  out.set(sk.subarray(sp),op);return out;
}
A.init=function(){
  if(A.ready)return A.ready;
  A.ready=(async()=>{
    const base='ai/';
    for(const f of ['ort.wasm.min.js','ort-glue.js','ort-wasm.js','vision.js','classes.js'])if(!(f==='classes.js'&&window.VIS_CLASSES))await load(base+f);
    ort.env.wasm.numThreads=1;ort.env.wasm.proxy=false;
    ort.env.wasm.wasmBinary=b64(window.__ORT_WASM_B64);window.__ORT_WASM_B64=null;
    const url=URL.createObjectURL(new Blob([window.__ORT_GLUE],{type:'text/javascript'}));
    ort.env.wasm.wasmPaths={mjs:url};
    const model=rebuild(window.__VIS);window.__VIS=null;
    A.sess=await ort.InferenceSession.create(model,{executionProviders:['wasm'],graphOptimizationLevel:'all'});
    return true;
  })().catch(e=>{A.ready=null;throw e});
  return A.ready;
};
// image source (img/canvas/video) -> Float32 CHW 256x256, shortest side resize + centre crop, /255
function prep(src){
  const w=src.videoWidth||src.naturalWidth||src.width,h=src.videoHeight||src.naturalHeight||src.height;
  const s=Math.min(w,h),c=document.createElement('canvas');c.width=c.height=256;
  const x=c.getContext('2d');x.imageSmoothingQuality='high';
  x.drawImage(src,(w-s)/2,(h-s)/2,s,s,0,0,256,256);
  const d=x.getImageData(0,0,256,256).data,N=256*256,o=new Float32Array(3*N);
  for(let i=0;i<N;i++){o[i]=d[i*4]/255;o[N+i]=d[i*4+1]/255;o[2*N+i]=d[i*4+2]/255}
  return o;
}
A.embed=async function(src){
  await A.init();
  const t=new ort.Tensor('float32',prep(src),[1,3,256,256]);
  const r=await A.sess.run({pixel_values:t});
  const e=Float32Array.from(r[Object.keys(r)[0]].data);let n=0;for(const v of e)n+=v*v;n=Math.sqrt(n);
  for(let i=0;i<e.length;i++)e[i]/=n;return e;
};
function unpack(s){const u=b64(s),i8=new Int8Array(u.buffer);const f=new Float32Array(i8.length);for(let i=0;i<i8.length;i++)f[i]=i8[i]/127;return f}
A.pack=function(e){const u=new Uint8Array(e.length);for(let i=0;i<e.length;i++){const v=Math.max(-127,Math.min(127,Math.round(e[i]*127)));u[i]=v&255}let s='';for(const b of u)s+=String.fromCharCode(b);return btoa(s)};
A.unpack=unpack;
let W=null;
function head(){if(W)return W;const C=window.VIS_CLASSES;W={rows:C.W.map(unpack),neg:C.neg.map(unpack),bank:{}};
  C.bank.k.forEach((k,i)=>{(W.bank[k]=W.bank[k]||[]).push(unpack(C.bank.e[i]))});return W}
// score = text match + a boost when the photo closely matches known photos of that dish
// (bundled photos, plus photos the user confirmed: mem = [{e:packed,k:classKey}])
A.classify=function(e,mem){
  const C=window.VIS_CLASSES,H=head(),D=e.length,B=C.bank;
  const dot=(a,b)=>{let s=0;for(let i=0;i<D;i++)s+=a[i]*b[i];return s};
  const sims=H.rows.map(r=>dot(e,r)),base=sims.slice();
  C.keys.forEach((k,i)=>{const L=H.bank[k];if(!L)return;const v=L.map(x=>dot(e,x)).sort((a,b)=>b-a).slice(0,B.K);const m=v.reduce((a,b)=>a+b,0)/v.length;sims[i]+=B.lam*Math.max(0,m-B.tau)});
  const mine=new Array(sims.length).fill(0);
  for(const m of (mem||[])){const i=C.keys.indexOf(m.k);if(i<0)continue;const s=dot(e,unpack(m.e));mine[i]=Math.max(mine[i],s)}
  mine.forEach((s,i)=>{if(s>0.75)sims[i]+=1.0*(s-0.75)});
  const z=sims.map(s=>s*C.scale),mx=Math.max(...z);
  const ex=z.map(v=>Math.exp(v-mx)),sum=ex.reduce((a,b)=>a+b,0);
  const out=ex.map((v,i)=>({k:C.keys[i],label:C.labels[i],foods:C.foods[i],p:v/sum,mine:mine[i]>0.75})).sort((a,b)=>b.p-a.p);
  const negS=Math.max(...H.neg.map(r=>dot(e,r)));
  return {top:out.slice(0,5),notFood:negS>Math.max(...base)+(C.negMargin||0)};
};
window.Vision=A;
})();
