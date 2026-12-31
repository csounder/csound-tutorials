/* Projekt Csound: the instruments. p4 seconds that are already over, p5 loudness, p6 left and right, p7 Hz, p8 whole length. Dr.B & Dr.C, December 31, 2026 */
export const TAB=`giSine ftgen 0, 0, 16384, 10, 1
; a row of steps. Slow, it is a melody. Fast, it is a wave
opcode Steps, a, kkikk
 kn, kcyc, itab, kbase, krange xin
 aph   phasor kcyc
 asi   table aph*kn, itab                 ; no interpolation: it jumps from step to step
 kst   downsamp asi
 kst   portk kst, .004
 kfa   = limit((log(max(.05, kcyc))-log(11))/(log(30)-log(11)), 0, 1)
 kcp   = kbase*2^(kst*krange/12)
 am    oscili 1.4*kcp, kcp*2, giSine
 amel  oscili .3, kcp+am, giSine
 awav  = asi-.5
 awav  dcblock2 awav
 awav  tone awav, 7000
       xout amel*sqrt(1-kfa)+awav*.5*sqrt(kfa)
endop
; sound out of numbers. 16 segments, each with 8 levels and 8 lengths, joined by straight lines
opcode Segments, a, ikkk
 itab, kuse, kpr, kslow xin
       setksmps 1
 kdk[] init 16
 kx    init 0
 kgo   init 0
 kin   init 0
 kpt   init 8
 kseg  init 0
 kpos  init 99
 krep  init 0
 kcnt  init 0
 if kgo <= 0 then
  if kpt >= 8 then
   kpt = 0
   kn  = limit(int(kuse), 1, 16)
   if kpr == 0 then                       ; alea
    kseg = int(random:k(0, kn-.001))
   elseif kpr == 1 then                   ; series
    if kpos >= kn then
     kpos = 0
     ki   = 0
     while ki < 16 do
      kdk[ki] = ki
      ki  += 1
     od
    endif
    kj   = kpos+int(random:k(0, kn-kpos-.001))
    kh   = kdk[kj]
    kdk[kj] = kdk[kpos]
    kdk[kpos] = kh
    kseg = kh
    kpos += 1
   elseif kpr == 2 then                   ; group
    if krep <= 0 then
     krep = int(random:k(6, 40))
     kseg = int(random:k(0, kn-.001))
    endif
    krep -= 1
   elseif kpr == 3 then                   ; tendency
    kce  = (kn-1)*(.5-.5*cos(kcnt*.004))
    kseg = limit(int(kce+random:k(-1.2, 1.99)), 0, kn-1)
   else                                   ; sequence
    kseg = kcnt % kn
   endif
   kcnt += 1
  endif
  kgo  tablekt kseg*16+8+kpt, itab
  kto  tablekt kseg*16+kpt, itab
  kgo  = max(2, int(kgo*kslow))
  kin  = (kto-kx)/kgo
  kpt += 1
 endif
 kx   += kin
 kgo  -= 1
 asi   = kx
       xout asi
endop`;
const OUT=`gaL    = gaL+aL*sqrt(limit(2*(1-p6), 0, 1))*p5
gaR    = gaR+aR*sqrt(limit(2*p6, 0, 1))*p5
endin`,T=`kt     line p4, p3, p4+p3\n`,E=`ke     = min(1, max(0, (p8-kt)*40))\n`;
export const I={
1:`instr 1                              ; the first player: a small bell
${T}${E}am     oscili exp(-kt*7)*p7*3.5, p7*2.76, giSine
a1     oscili exp(-kt*3.2/(.4+p8)), p7+am, giSine
aL     = a1*interp(ke)*.34
aR     = aL
${OUT}`,
2:`instr 2                              ; the second player: a string
${T}${E}a1     pluck .5, p7, p7, 0, 1
a1     butterlp a1, 1200+p7*3+5000*p5
aL     = a1*interp(ke)*.62
aR     = aL
${OUT}`,
3:`instr 3                              ; the third player: somebody blows
${T}ke     = min(1, max(0, (p8-kt)*12))*min(1, kt*25)
kvi    oscili .005*min(1, kt), 5.2, giSine
an     rand .6, 2
an     butterbp an, p7, p7*.09+20
a1     vco2 .3, p7*(1+kvi), 12
a1     butterlp a1, p7*2.5+300
aL     = (a1+an*(.5+2*exp(-kt*20)))*interp(ke)*.8
aR     = aL
${OUT}`,
4:`instr 4                              ; the fourth player: a ring modulator
${T}${E}ar     oscili 1, p7*1.414, giSine
a1     vco2 .5, p7*.5, 12
a1     = a1*ar*interp(exp(-kt*2.2/(.3+p8)))*min(1, kt*200)
aL     = a1*interp(ke)*1.15
aR     = aL
${OUT}`,
5:`instr 5                              ; the machine with many knobs. p9 the table, p10 how many steps, p11 and p12 rounds in a second, p13 half-tones
${T}ke     = min(1, max(0, (p8-kt)*8))*min(1, kt*20)
kcy    = p11*(p12/p11)^min(1, kt/p8)
a1     Steps p10, kcy, p9, p7, p13
aL     = a1*interp(ke)
aR     delay aL, .011
${OUT}`,
6:`instr 6                              ; sound out of numbers. p9 the table, p10 and p11 how many segments, p12 how one chooses, p13 how long they are
${T}ke     = min(1, max(0, (p8-kt)*6))*min(1, kt*20)
a1     Segments p9, p10+(p11-p10)*min(1, kt/p8), p12, p13
a1     dcblock2 a1
a1     tone a1, 9000
aL     = a1*interp(ke)*.42
aR     delay aL, .007
${OUT}`};
export const HANDS=`instr 25                                       ; the machine, under your hand. p4 how many steps
kcy    portk chnget:k("fcy"), .05, chnget:i("fcy")
kba    portk chnget:k("fba"), .05, chnget:i("fba")
kra    portk chnget:k("fra"), .05, 24
a1     Steps p4, max(.05, kcy), 890, kba, kra
a1     = a1*linsegr:k(0, .05, 1, .1, 0)*.75
gaL    = gaL+a1
gaR    = gaR+delay:a(a1, .011)
endin
instr 26                                       ; one of its knobs has been turned
       tablew p5, p4, 890
endin
instr 27                                       ; the numbers, under your hand. p4 the table
a1     Segments p4, chnget:k("sus"), chnget:k("spr"), chnget:k("ssl")
a1     dcblock2 a1
a1     tone a1, 9000
a1     = a1*linsegr:k(0, .05, 1, .12, 0)*.32
gaL    = gaL+a1
gaR    = gaR+delay:a(a1, .007)
endin`;
export const prune=used=>TAB+'\n\n'+Object.keys(I).map(Number).filter(i=>used.has(i)).map(i=>I[i]).join('\n\n');
export const LIVE=()=>prune(new Set(Object.keys(I).map(Number)))+'\n'+HANDS;
