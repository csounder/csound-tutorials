/* A Thousand Cuts: ways to cut a sound while it runs. Dr.B & Dr.C, January 2027 */
export const INIT=`gaRev  init 0
giSrL  ftgen 1, 0, 0, -1, "source.wav", 0, 0, 1     ; the sound, left
giSrR  ftgen 2, 0, 0, -1, "source.wav", 0, 0, 2     ; ... and right
giLen  = ftlen(1)
giSin  ftgen 3, 0, 8192, 10, 1

opcode Src, aa, a                     ; read the sound at a place, in seconds
asec xin
aL     tablei asec*sr, 1, 0, 0, 1
aR     tablei asec*sr, 2, 0, 0, 1
       xout aL, aR
endop

opcode Dress, aa, aaiiiiiiii          ; what every cut may wear: loudness, filter, place, crumbs
aL, aR, ia0, ia1, ifl, if0, if1, ipan, icr, ip3 xin
kt     line 0, ip3, 1
aL     = aL*a(ia0+(ia1-ia0)*kt)
aR     = aR*a(ia0+(ia1-ia0)*kt)
if icr > 1 then                       ; only every n-th number: it crumbles
 aL    fold aL, icr
 aR    fold aR, icr
endif
if ifl > 0 then
 kf    = if0*(if1/if0)^kt
 if ifl == 1 then
  aL   butterlp aL, kf
  aL   butterlp aL, kf
  aR   butterlp aR, kf
  aR   butterlp aR, kf
 elseif ifl == 2 then
  aL   butterhp aL, kf
  aL   butterhp aL, kf
  aR   butterhp aR, kf
  aR   butterhp aR, kf
 else
  aL   butterbp aL, kf, kf*.35
  aR   butterbp aR, kf, kf*.35
  aL   = aL*2.6
  aR   = aR*2.6
 endif
endif
if ipan == 2 then                     ; it walks from left to right
 am    = (aL+aR)*.7
 aL    = am*a(sqrt(1-kt))
 aR    = am*a(sqrt(kt))
endif
aenv   linseg 0, .002, 1, max(ip3-.004, .0005), 1, .002, 0
       xout aL*aenv, aR*aenv
endop
`;
const OUT=`gaL    = gaL+aL
gaR    = gaR+aR`;
/* p4 where in the sound, p5 loudness at the beginning, p6 at the end, p7 filter, p8 and p9 from and to, p10 place, p11 crumbs; from p12 on, each in its own way */
const W=`aL, aR Dress aL, aR, p5, p6, p7, p8, p9, p10, p11, p3`;
export const CUT={
1:`instr 1                              ; the sound as it is. p4 where
asec   line p4, 1, p4+1
aL, aR Src asec
aenv   linseg 0, .002, 1, max(p3-.004, .0005), 1, .002, 0
gaL    = gaL+aL*aenv
gaR    = gaR+aR*aenv
endin`,
2:`instr 2                              ; repeat. p12 how often in a second, p13 at the end, p14 how long each one is, p15 direction, p16 pitch, p17 pitch at the end
krate  expon p12, p3, p13
kpit   expon p16, p3, p17
aph    phasor krate
if p15 == 1 then                      ; backward
 apos  = (1-aph)
elseif p15 == 2 then                  ; there and back
 apos  = 1-abs(2*aph-1)
else
 apos  = aph
endif
asec   = p4+apos*a(kpit/krate)
aL, aR Src asec
kfade  = min(.45, .0025*krate)        ; each piece opens and closes softly, in 2.5 milliseconds
agate  = limit(aph/a(kfade), 0, 1)*limit((p14-aph)/a(kfade), 0, 1)
aL     = aL*agate
aR     = aR*agate
if p10 == 1 then                      ; left, right, left, right
 ahalf phasor krate/2
 aside = limit((ahalf-.5)*1e6, 0, 1)
 am    = aL+aR
 aL    = am*(1-aside)*.9
 aR    = am*aside*.9
endif
${W}
${OUT}
endin`,
3:`instr 3                              ; the gate: the sound runs on, and a door opens and closes. p12 how often, p13 at the end, p14 how long the door is open, p15 = 1: the right side goes the other way
; after the cutters that Richard Boulanger and Danny Patterson made with loopseg in 2005
krL    expon p12, p3, p13
krR    expon p13, p3, p12
krR    = (p15 == 1 ? krR : krL)
asec   line p4, 1, p4+1
aL, aR Src asec
apL    phasor krL
apR    phasor krR
agL    = limit(apL*100, 0, 1)*limit((p14-apL)/p14, 0, 1)     ; opens in one hundredth of the time, and then falls
agR    = limit(apR*100, 0, 1)*limit((p14-apR)/p14, 0, 1)
aL     = aL*agL*1.5
aR     = aR*agR*1.5
${W}
${OUT}
endin`,
4:`instr 4                              ; somebody holds the tape. p12 speed at the beginning, p13 at the end
kv     = p12+(p13-p12)*line:k(0, p3, 1)^1.4
asec   integ interp(kv)
aL, aR Src p4+asec/sr
${W}
${OUT}
endin`,
5:`instr 5                              ; four tubes that are tuned. p12 to p15: their keys, p16 how long they ring
asec   line p4, 1, p4+1
aL, aR Src asec
am     = (aL+aR)*.28
a1     comb am, p16, 1/cpsmidinn(p12)
a2     comb am, p16, 1/cpsmidinn(p13)
a3     comb am, p16, 1/cpsmidinn(p14)
a4     comb am, p16, 1/cpsmidinn(p15)
aL     = tanh((a1+a3)*.5+am*.4)
aR     = tanh((a2+a4)*.5+am*.4)
${W}
${OUT}
endin`,
6:`instr 6                              ; time stands still. p12 how quickly it goes on (0 = not at all), p13 pitch
asec   line p4, p3, p4+p3*p12+.0001
aj     randi .008, 23, 2
aL     mincer asec+aj, 1, p13, 1, 1, 2048
aR     mincer asec-aj, 1, p13, 2, 1, 2048
aL     = aL*.9
aR     = aR*.9
${W}
${OUT}
endin`,
7:`instr 7                              ; shuffled. p12 pieces in a second, p13 how many pieces it may choose from, p14 how long each one is, p15 where chance begins
aph    phasor p12
ktr    metro p12, .9999
kx     randh .5, p12, p15
kpiece = int((kx+.5)*p13)
asec   = int(p4*p12+.5)/p12+(a(kpiece)+aph)/p12
aL, aR Src asec
ifast  = 400/p12
agate  = limit(aph*ifast, 0, 1)*limit((p14-aph)*ifast, 0, 1)
aL     = aL*agate
aR     = aR*agate
${W}
${OUT}
endin`};
