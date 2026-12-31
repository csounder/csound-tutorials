/* The songs. A tune is a list of [beats, half-tones above the key note], and a third number 1 if the syllable before goes on. All of them are in the public domain. The chords are ours. Dr.B & Dr.C, December 31, 2026 */
const n=(s,step)=>s.trim().split(/\s+/).map(x=>{const m=x.match(/^(~?)(-?\d+)([,']?)(?::([\d.]+))?$/),D=[0,2,4,5,7,9,11];return[+(m[4]||step),D[+m[2]-1]+(m[3]===','?-12:m[3]==="'"?12:0),m[1]?1:0]});
export const TUNES={
 daisy:{t:'Daisy Bell',by:'Harry Dacre, 1892',m:3,bpm:165,key:53,up:0,x:n("5:3 3:3 1:3 5,:3 6,:1 7,:1 1:1 6,:2 1:1 5,:6 2:3 5:3 3:3 1:3 6,:1 7,:1 1:1 2:2 3:1 2:5 3:1 4:1 3:1 2:1 5:2 3:1 2:1 1:4 2:1 3:2 1:1 6,:2 1:1 6,:1 5,:4 5,:1 1:2 3:1 2:2 5,:1 1:2 3:1 2:1 3:1 4:1 5:1 3:1 1:1 2:2 5,:1 1:6",1),
  c:'I I I I IV IV I I V V I I II II V V V I V I I IV I V I V I V I V I I',
  w:"Daisy, Daisy, give me your answer, do! I'm half crazy, all for the love of you! It won't be a stylish marriage, I can't afford a carriage, but you'll look sweet upon the seat of a bicycle built for two!"},
 auld:{t:'Auld Lang Syne',by:'words by Robert Burns, 1788, to an old Scottish tune',m:4,bpm:104,key:53,up:1,x:n("5,:1 1:1.5 1:.5 1:1 3:1 2:1.5 1:.5 2:1 3:1 1:1.5 1:.5 3:1 5:1 6:3 6:1 5:1.5 3:.5 3:1 1:1 2:1.5 1:.5 2:1 3:1 1:1.5 6,:.5 6,:1 5,:1 1:3 6:1 5:1.5 ~3:.5 3:1 ~1:1 2:1.5 1:.5 2:1 6:1 5:1.5 ~3:.5 3:1 ~5:1 6:3 1':1 5:1.5 3:.5 3:1 1:1 2:1.5 1:.5 2:1 3:1 1:1.5 ~6,:.5 6,:1 ~5,:1 1:4",1),
  c:'I V I IV I V IV I I V I IV I V IV I',
  w:"Should auld acquaintance be forgot, and never brought to mind? Should auld acquaintance be forgot, and days of auld lang syne? For auld lang syne, my dear, for auld lang syne, we'll take a cup of kindness yet, for auld lang syne."},
 ode:{t:'Ode to Joy',by:'Ludwig van Beethoven, 1824',m:4,bpm:126,key:50,up:0,x:n("3 3 4 5 5 4 3 2 1 1 2 3 3:1.5 2:.5 2:2 3 3 4 5 5 4 3 2 1 1 2 3 2:1.5 1:.5 1:2",1),c:'I V I V I V I V',w:''},
 jacques:{t:'Frère Jacques',by:'an old French round',m:4,bpm:120,key:50,up:0,x:n("1 2 3 1 1 2 3 1 3 4 5:2 3 4 5:2 5:.5 6:.5 5:.5 4:.5 3 1 5:.5 6:.5 5:.5 4:.5 3 1 1 5, 1:2 1 5, 1:2",1),c:'I I I I I I I I',w:''},
 star:{t:'Twinkle, Twinkle',by:'an old French tune',m:4,bpm:116,key:50,up:0,x:n("1 1 5 5 6 6 5:2 4 4 3 3 2 2 1:2 5 5 4 4 3 3 2:2 5 5 4 4 3 3 2:2 1 1 5 5 6 6 5:2 4 4 3 3 2 2 1:2",1),c:'I IV IV V I V I V I IV IV V',w:''},
 chance:{t:'A tune out of chance',by:'Csound',m:4,bpm:112,key:50,up:0,x:null,c:'I VI IV V',w:''},
 speak:{t:'No tune: it speaks',by:'',m:4,bpm:120,key:45,up:0,x:null,c:'',w:''}};
/* the triads, in half-tones above the key note */
export const CH={I:[0,4,7],II:[2,6,9],IV:[5,9,12],V:[7,11,14,17],VI:[9,12,16]};
