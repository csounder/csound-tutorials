/* Csound Clouds: the instruments. p4 seconds that are already over, p5 loudness, p6 left and right, p7 Hz, p8 whole length. Dr.B & Dr.C, December 31, 2026 */
export const TAB=`giSine ftgen 0, 0, 8192, 10, 1
; five colors of an orchestra, each one twice: with many harmonics for low tones, and with few for high ones
giC0   ftgen 200, 0, 4096, 10, 1, .62, .45, .36, .3, .22, .2, .15, .13, .1, .09, .07, .06, .05, .04, .04, .03, .03   ; strings
giC1   ftgen 201, 0, 4096, 10, 1, .22, .07, .02                                                                     ; flutes
giC2   ftgen 202, 0, 4096, 10, 1, .04, .55, .05, .36, .06, .2, .04, .1, .03, .06                                    ; clarinets
giC3   ftgen 203, 0, 4096, 10, .7, .9, 1, .85, .66, .48, .34, .22, .15, .1, .06                                     ; horns
giC4   ftgen 204, 0, 4096, 10, 1                                                                                    ; only the string itself: harmonics
giC5   ftgen 210, 0, 4096, 10, 1, .5, .3, .15
giC6   ftgen 211, 0, 4096, 10, 1, .15
giC7   ftgen 212, 0, 4096, 10, 1, .03, .35, .03, .12
giC8   ftgen 213, 0, 4096, 10, 1, .6, .4, .2
giC9   ftgen 214, 0, 4096, 10, 1
opcode Tint, a, akk                               ; reads a wave in a color between 0 and 4: 0 strings, 1 flutes, 2 clarinets, 3 horns, 4 harmonics
 aph, kco, kf xin
 kco   limit kco, 0, 3.999
 kn    = int(kco)
 kb    = (kf > 700 ? 210 : 200)+kn
 a1    tableikt aph, kb, 1, 0, 1
 a2    tableikt aph, kb+1, 1, 0, 1
 ax    interp kco-kn
       xout a1+(a2-a1)*ax
endop`;
const OUT=`gaL    = gaL+aL*sqrt(limit(2*(1-p6), 0, 1))*p5
gaR    = gaR+aR*sqrt(limit(2*p6, 0, 1))*p5
endin`,T=`kt     line p4, p3, p4+p3\n`;
export const I={
1:`instr 1                              ; one tone of the cloud. p9 color at the beginning, p10 at the end, p11 it needs so long to come, p12 and so long to go, p13 how restless
${T}kx     = kt/p8
kvi    randi .0035*(1+p13), 4.3+rnd(1.4), 2
kf     = p7*(1+kvi)
aph    phasor kf, rnd(1)
ap2    phasor kf*1.0021, rnd(1)
kco    = p9+(p10-p9)*kx
a1     Tint aph, kco, kf
a2     Tint ap2, kco, kf
kbr    randi 1, .7+rnd(1), 2
kfl    randi 1, 3+p13*9, 2
ke     = min(1, kt/p11)*min(1, max(0, (p8-kt)/p12))
ke     = ke*ke*(3-2*ke)*(1+.3*kbr)*(1-p13*.5*(1+kfl))
anz    rand 1
anz    butterbp anz, kf*2, kf*.5+200
asig   = ((a1+a2)*.5+anz*(kco < 1 ? .1 : .16))*interp(ke)*.085*(300/max(110, p7))^.3
aL     = asig
aR     = asig
${OUT}`,
2:`instr 2                              ; a singer in the choir. p9 vowel at the beginning, p10 at the end: 0 oo, 1 oh, 2 ah, 3 eh, 4 ee
${T}kv     = limit(p9+(p10-p9)*kt/p8, 0, 4)
kv1    = (kv < 1 ? 310+140*kv : (kv < 2 ? 450+300*(kv-1) : (kv < 3 ? 750-300*(kv-2) : 450-150*(kv-3))))
kv2    = (kv < 1 ? 700+100*kv : (kv < 2 ? 800+380*(kv-1) : (kv < 3 ? 1180+620*(kv-2) : 1800+500*(kv-3))))
kvib   oscili limit(kt-.4, 0, 1)*.006, 4.9+rnd(.8), giSine
kja    randi .003, 6, 2
kf     = p7*(1+kvib+kja)
asr    vco2 .5, kf
asr    tone asr, 1500+p7
anz    rand .05
asr    = asr+anz
a1     butterbp asr, max(kv1, kf), 90+kf*.12
a2     butterbp asr, max(kv2, kf*1.1), 130+kf*.1
a3     butterbp asr, 2850, 260
a0     oscili .16, kf, giSine
ke     = min(1, kt/min(.5, p8*.35))*min(1, max(0, (p8-kt)/min(.6, p8*.4)))
asig   = (a1*2.6+a2*1.5+a3*.7+a0)*interp(ke*ke*(3-2*ke))*.3
aL     = asig
aR     = asig
${OUT}`,
3:`instr 3                              ; a harpsichord: the quill, and a thin string. p9 1: the small string an octave above sounds, too
${T}ke     = exp(-kt*(1.6+p7*.0016))*min(1, max(0, (p8-kt)*35))
a1     vco2 .5, p7, 2, .09
a1     butterhp a1, 280
a1     butterlp a1, 2600+6500*exp(-kt*9)
if p9 == 1 then
 a2    vco2 .3, p7*2.001, 2, .07
 a1    = a1+a2*.8
endif
anz    rand exp(-kt*420)*.5
asig   = (a1+butterhp(anz, 2200))*interp(ke)*.34
aL     = asig
aR     = asig
${OUT}`,
4:`instr 4                              ; a metronome: a small wooden pyramid says tick. p9 its size
${T}anz    rand exp(-kt*620)
a1     oscili exp(-kt*95), p7, giSine
a2     oscili exp(-kt*140)*.6, p7*2.37, giSine
a3     oscili exp(-kt*60)*.35, p7*.31, giSine
asig   = (a1+a2+a3+butterhp(anz, 2500)*.55)*min(1, kt*3000)*.34
aL     = asig
aR     = asig
${OUT}`,
5:`instr 5                              ; the end: breath goes through the horns, and somebody brushes over the strings of the piano. p9 0 breath, 1 strings
${T}kx     = kt/p8
ke     = sin(3.14159*min(1, kx))
aL     = 0
aR     = 0
if p9 == 0 then
 an1   rand 1
 an2   rand 1
 kce   = p7*(1.1+.5*randi:k(1, .4, 2))
 aL    butterbp an1, kce, kce*.7
 aR    butterbp an2, kce*1.07, kce*.7
 aL    = aL*ke*.2
 aR    = aR*ke*.2
else
 kgr   metro 26
 ksw   = p7*2^(1.7*sin(kt*.9)+.25*rnd(1))
 if kgr == 1 then
       event "i", 6, 0, 3, 0, p5*.12*ke, limit(p6+random:k(-.35, .35), 0, 1), 55*2^(round(12*log2(ksw/55)+random:k(-2, 2))/12), 3
 endif
endif
${OUT}`,
6:`instr 6                              ; one string of the piano, only touched
${T}a1     oscili exp(-kt*2.2), p7, giSine, rnd(1)
a2     oscili exp(-kt*3.4)*.5, p7*2.003, giSine
a3     oscili exp(-kt*6)*.3, p7*3.011, giSine
asig   = (a1+a2+a3)*min(1, kt*160)*min(1, max(0, (p8-kt)*3))*.5
aL     = asig
aR     = asig
${OUT}`};
/* the orchestra under your hands: 66 tones from the double bass to the piccolo. Channels: clo chi the edges (MIDI), cco color, cse which tones, cre restless, cam loudness */
export const HANDS=`giAm   ftgen 0, 0, 66, -2, 0
giWh   ftgen 0, 0, 48, -2, 1,1,1,1,1,1,1,1,1,1,1,1, 1,0,1,0,1,1,0,1,0,1,0,1, 0,1,0,1,0,0,1,0,1,0,1,0, 1,0,0,1,0,0,1,0,0,1,0,0
opcode Desk, aa, ii                               ; one player after the other: this one reads only one number out of the table
 in1, imx xin
 im    = 29+in1
 if1   = 440*2^((im-69)/12)
 kvi   randi .0035, 4+rnd(1.6), 2
 kf    = if1*(1+kvi*(1+gkCre*2))
 aph   phasor kf, rnd(1)
 kam   tab in1, giAm
 a1    Tint aph, gkCco, kf
 a1    = a1*interp(kam)*.09*(300/max(110, if1))^.3
 ipa   = .5+.42*sin(in1*2.4)
 a2    = 0
 a3    = 0
 if in1 < imx then
  a2, a3 Desk in1+1, imx
 endif
       xout a2+a1*sqrt(1-ipa), a3+a1*sqrt(ipa)
endop
instr 20                                          ; which tones are inside of the cloud? Each one comes and goes slowly
gkCco  port chnget:k("cco"), .12, chnget:i("cco")
gkCre  chnget "cre"
klo    port chnget:k("clo"), .08, chnget:i("clo")
khi    port chnget:k("chi"), .08, chnget:i("chi")
kse    chnget "cse"
kal    port chnget:k("cam"), .25, 0
kn     init 0
kj     = 0
while kj < 8 do                                   ; eight tones in each moment, that is enough
 km    = 29+kn
 kin   = limit((km-klo+.5)*2, 0, 1)*limit((khi-km+.5)*2, 0, 1)*tab:k(kse*12+(km%12), giWh)
 kra   = 1-gkCre*.75*random:k(0, 1)
 kin   = kin*kra/sqrt(max(4, (khi-klo)*(kse > 0 ? .5 : 1)))*4*kal
 kol   tab kn, giAm
       tabw kol+(kin-kol)*(.06+gkCre*.4), kn, giAm
 kn    = (kn+1)%66
 kj    = kj+1
od
aL, aR Desk 0, 65
anz    rand .05*kal                                ; the bows and the breath of all of them
kmid   = 440*2^(((klo+khi)/2-69)/12)
anz    butterbp anz, kmid*2, kmid*1.5+300
aL     = aL+anz
aR     = aR+anz
gaL    = gaL+aL*linsegr:k(1, .4, 0)
gaR    = gaR+aR*linsegr:k(1, .4, 0)
endin`;
export const prune=used=>TAB+'\n\n'+Object.keys(I).map(Number).filter(i=>used.has(i)||(i===6&&used.has(5))).map(i=>I[i]).join('\n\n');
export const LIVE=()=>prune(new Set(Object.keys(I).map(Number)))+'\ngkCco  init 0\ngkCre  init 0\n'+HANDS;
