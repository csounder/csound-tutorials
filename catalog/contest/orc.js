/* The Csound Catalog Contest: every sound is an instrument from the Library. Csound has played three keys of it, and here these three keys become a band. Dr.B & Dr.C, January 1, 2027 */
export const P={kick:['Kick drum',1,.5,0,0],snare:['Snare',2,.52,.06,0],hat:['Hi-hat',3,.68,0,0],clap:['Percussion',4,.34,.16,0],bass:['Bass',5,.5,0,1],keys:['Keys',6,.36,.12,1],pad:['Pad',7,.5,.05,1],lead:['Lead',8,.62,.3,0],hook:['Tune',9,.5,.22,0]};
export const GL=(bpm,echo)=>`gkBpm  init ${bpm}\ngkEcho init ${echo}\ngkDuck init 1                          ; the kick drum pushes the others aside\ngaE    init 0\n`;
const OP=`opcode Play, a, iii                    ; an instrument from the Library: three of its keys, played at every pitch
ikey, itab, ione xin                   ; the key, the first of its tables, and its key if there is only one
iwh    = (ione > 0 ? 0 : (ikey < 56 ? 0 : (ikey < 72 ? 1 : 2)))
iroot  = (ione > 0 ? ione : 48+16*iwh)
ax     loscil3 1, semitone(ikey-iroot), itab+iwh, 1, 0
       xout ax
endop

; p4 loudness, p5 left and right, p6 the key, p7 the first table, p8 the key of the table if there is only one
`;
const I=(k,flat)=>{const[t,n,,e,d]=P[k],dr=n<5,env=dr?'linsegr:a(1, max(.01, p3-.03), 1, .03, 0, .02, 0)':k==='pad'?'linsegr:a(0, .18, 1, .45, 0)':'linsegr:a(0, .003, 1, .07, 0)';
 return`instr ${String(n).padEnd(33)}; ${t}\n${k==='kick'?'gkDuck linseg .3, .2, 1, 1, 1\n':''}asig   Play p6, p7, p8\n${k==='bass'?'asig   butterlp asig, 3800\n':''}asig   = asig*p4*${env}${d?'*gkDuck':''}\n${e?`gaE    = gaE+asig*${e}\n`:''}aL, aR pan2 asig, p5\ngaL    = gaL+aL\ngaR    = gaR+aR\nendin`};
export const ORC=ks=>OP+'\n'+ks.map(k=>I(k)).join('\n\n');
export const ECHO=`instr 80                               ; the echo
aT     interp limit(60/gkBpm*.75, .05, 1.9)
aFB    init 0
aE     vdelayx gkEcho*gaE+aFB*.42, aT, 2, 16
aFB    butterlp aE, 3200
asig   = aE*.7
aL, aR pan2 asig, p5
gaL    = gaL+aL
gaR    = gaR+aR
gaE    = 0
endin`;
/* the mastering shelf: seven small machines in a row */
export const ROOMC=`instr 90                               ; the room, and then the mastering shelf
awL, awR reverbsc gaL, gaR, .8, 8500
aL     = (gaL+awL*gkRoom)*.24
aR     = (gaR+awR*gkRoom)*.24
aL     pareq aL, 90, ampdbfs(gkLow), .7, 1          ; 1. the low end, as a shelf
aR     pareq aR, 90, ampdbfs(gkLow), .7, 1
aL     pareq aL, 260, ampdbfs(-gkMud), .8, 0        ; 2. the mud between 200 and 350 Hz
aR     pareq aR, 260, ampdbfs(-gkMud), .8, 0
aL     pareq aL, 9000, ampdbfs(gkAir), .7, 2        ; 3. air
aR     pareq aR, 9000, ampdbfs(gkAir), .7, 2
krms   rms (aL+aR)*.5, 15                          ; 4. the glue: a slow compressor on everything
kover  = max(0, dbfsamp(krms+.00001)+30)*.65*gkGlue
kover  lagud kover, .02, .18
kg     = ampdbfs(4*gkGlue-kover)
aM     = (aL+aR)*.5*kg                              ; 5. the middle and the sides
aS     = (aL-aR)*.5*kg*gkWide
aS     butterhp aS, 130                            ; below this, everything stays in the middle
kin    = ampdbfs(gkLoud)*gkVol                     ; 6. louder, and 7. nobody gets over this wall
       outs tanh((aM+aS)*kin)*.89, tanh((aM-aS)*kin)*.89
gaL    = 0
gaR    = 0
endin`;
