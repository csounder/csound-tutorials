/* The Grain Lab: the instruments. p4 seconds that are already over, p5 loudness, p6 left and right, p7 Hz. Dr.B & Dr.C, December 30, 2026 */
const OUT=`aL, aR pan2 asig, p5
gaL    = gaL+aL
gaR    = gaR+aR
endin`;
export const TAB=`giSine ftgen 0, 0, 8192, 10, 1
giFive ftgen 0, 0, 8192, 10, 1, .7, .5, .35, .2
giComb ftgen 0, 0, 8192, 10, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1  ; a small train of pulses inside one grain: a trainlet
giHann ftgen 0, 0, 4097, 20, 2                    ; the four windows of a grain
giTuk  ftgen 0, 0, 4097, 7, 0, 410, 1, 3277, 1, 410, 0
giExp  ftgen 0, 0, 4097, 5, .001, 60, 1, 4037, .001
giRev  ftgen 0, 0, 4097, 5, .001, 4037, 1, 60, .001
giDice ftgen 0, 0, 1024, 21, 1                    ; for the lighthouse: which flashes are missing
opcode Win, i, i
 iw    xin
 ires  = (iw == 0 ? giHann : (iw == 1 ? giTuk : (iw == 2 ? giExp : giRev)))
       xout ires
endop
opcode Scale, k, kki                              ; draws a pitch into a scale. 0 no scale
 kf, kbase, is xin
 kst   = 12*log(kf/kbase)/log(2)
 if is == 1 then
  kst  = round(kst)
 elseif is == 2 then                              ; five tones
  koct = floor(kst/12)
  kx   = kst-koct*12
  kx   = (kx < 1 ? 0 : (kx < 3.5 ? 2 : (kx < 5.5 ? 4 : (kx < 8 ? 7 : (kx < 10.5 ? 9 : 12)))))
  kst  = koct*12+kx
 endif
 kres  = kbase*2^(kst/12)
 if is == 3 then                                  ; harmonics
  kres = kbase*max(1, round(kf/kbase))
 endif
       xout kres
endop`;
export const FILES={voice:[401,'grain-voice.wav'],drums:[402,'grain-drums.wav'],beads:[403,'grain-beads.wav'],slinky:[404,'grain-slinky.wav'],own:[409,'grain-own.wav']};
export const ft=k=>`gi${k[0].toUpperCase()+k.slice(1)} ftgen ${FILES[k][0]}, 0, 0, 1, "${FILES[k][1]}", 0, 0, 1`;
export const I={
1:`instr 1                              ; the sower. p8 whole length, p9 p10 grains in a second (begin, end), p11 p12 milliseconds, p13 width in half-tones, p14 where it wanders, p15 disorder, p16 kind, p17 the window, p18 scale, p19 how wide in the room, p20 the glide of each grain
kt     line p4, p3, p4+p3
knext  init p4
ku     = kt/p8
kdens  = p9*(p10/p9)^ku
kms    = p11*(p12/p11)^ku
klev   = min(1, ku*8+.12)*min(1, (1-ku)*6+.05)
kn     = 0
while knext <= kt && kn < 24 do              ; is it time for the next grain?
 kst   = p13*(random:k(0, 1)-random:k(0, 1))+p14*ku
 kf    Scale p7*2^(kst/12), p7, p18
 kf    = limit(kf, 25, 14000)
 kd    = kms*.001*(p16 == 2 ? limit(500/kf, .1, 6) : 1)     ; grainlet: low grains are long, high ones are short
 kgain = klev*p5/(1+.55*sqrt(kdens*kd))*(300/max(120, kf))^.18
 kpan  = limit(p6+p19*random:k(-.5, .5), 0, 1)
       event "i", 51, max(0, knext-kt), max(.0015, kd), kgain*random:k(.65, 1), kpan, kf, kf*2^(p20*random:k(-1, 1)/12), p16, p17
 kgap  = (1-p15)+p15*(-log(max(.0001, random:k(0, 1))))     ; order, or the clock of radioactive atoms
 knext = knext+max(.0004, kgap/kdens)
 kn    = kn+1
od
endin

instr 51                             ; one grain. p4 loudness, p5 left and right, p6 p7 Hz, p8 kind, p9 window
aw     tablei line:a(0, p3, 1), Win(p9), 1
kf     line p6, p3, p7
if p8 == 4 then
 asig  butterbp rand:a(6), p6, p6*.25
elseif p8 == 3 then
 asig  poscil .5, p6/4, giComb
elseif p8 == 1 then
 asig  poscil .8, kf, giFive
else
 asig  poscil 1, kf, giSine
endif
asig   = asig*aw*p4
${OUT}`,
2:`instr 2                              ; the harvester. p8 whole length, p9 the recording, p10 where it begins (0 to 1), p11 how fast it walks, p12 scatter in seconds, p13 grains in a second, p14 milliseconds, p15 half-tones, p16 swarm, p17 disorder, p18 how many run backward, p19 window, p20 how wide
kt     line p4, p3, p4+p3
knext  init p4
isec   = ftlen(p9)/ftsr(p9)
ku     = kt/p8
klev   = min(1, kt*12+.05)*min(1, (p8-kt)*4+.02)
kn     = 0
while knext <= kt && kn < 24 do
 kwh   = p10*isec+knext*p11+p12*(random:k(0, 1)-random:k(0, 1))
 kwh   wrap kwh, 0, isec
 ksp   = 2^((p15+p16*(random:k(0, 1)-random:k(0, 1)))/12)
 if random:k(0, 1) < p18 then
  ksp  = -ksp
 endif
 kd    = p14*.001
 kgain = klev*p5/(1+.5*sqrt(p13*kd))
       event "i", 52, max(0, knext-kt), max(.003, kd), kgain, limit(p6+p20*random:k(-.5, .5), 0, 1), p9, kwh, ksp, p19
 kgap  = (1-p17)+p17*(-log(max(.0001, random:k(0, 1))))
 knext = knext+max(.0004, kgap/p13)
 kn    = kn+1
od
endin

instr 52                             ; a grain from a recording. p6 which one, p7 where, in seconds, p8 speed, p9 window
isr    = ftsr(p6)
ilen   = ftlen(p6)
ast    = (p8 < 0 ? p7+p3*abs(p8) : p7)
apos   line 0, p3, p3*p8
asig   tablei wrap(((p8 < 0 ? p7-p3*p8 : p7)+apos)*isr, 0, ilen), p6
asig   = asig*tablei:a(line:a(0, p3, 1), Win(p9), 1)*p4*1.5
${OUT}`,
3:`instr 3                              ; the mill: one slice. p7 speed, p8 the recording, p9 where it is cut, in seconds, p10 1 = backward, p11 fade
isr    = ftsr(p8)
ilen   = ftlen(p8)
idir   = (p10 == 1 ? -1 : 1)
ibeg   = p9+(p10 == 1 ? p3*p7 : 0)
apos   line ibeg+p4*p7*idir, p3, ibeg+(p4+p3)*p7*idir
asig   tablei limit(apos*isr, 0, ilen-1), p8
asig   = asig*linseg:a(0, .0015, 1, max(.001, p3-.0015-p11), 1, p11, 0)*p5*linsegr:a(1, .02, 0)
aL, aR pan2 asig, p6
gaL    = gaL+aL
gaR    = gaR+aR
endin`,
4:`instr 4                              ; the lighthouse, pulsar synthesis. p7 the color in Hz, p8 whole length, p9 p10 flashes in a second (begin, end), p11 waves in one flash, p12 half-tones that the color wanders, p13 p14 so many on, so many off, p15 how many are missing by chance, p16 window, p17 left, right, left, right
kt     line p4, p3, p4+p3
ku     = kt/p8
kfp    = p9*(p10/p9)^ku
kfd    = p7*2^(p12*ku/12)
aph    phasor kfp                    ; 0 to 1: the time between two flashes
along  phasor kfp/1024               ; counts the flashes, up to 1024
anum   = floor(along*1024+.0005)
kduty  = min(1, p11*kfp/kfd)         ; how much of this time is light
aq     = aph/kduty
awin   tablei limit(aq, 0, 1), Win(p16), 1
awave  = sin(6.283185*aph*kfd/kfp)
amask  = 1-limit(wrap(anum, 0, p13+p14)-p13+1, 0, 1)   ; so many on, so many off
adice  table anum, giDice
apart  = limit(ceil(adice-p15), 0, 1)
klev   = min(1, kt*20)*min(1, (p8-kt)*5)
asig   = awave*awin*amask*apart*interp(klev)*p5*linsegr:a(1, .03, 0)
aside  = .5+p17*.5*(wrap(anum, 0, 2)*2-1)
aL     = asig*sqrt(limit(1-aside, 0, 1))
aR     = asig*sqrt(limit(aside, 0, 1))
gaL    = gaL+aL*1.3*(1.2-p6*.4)
gaR    = gaR+aR*1.3*(.8+p6*.4)
endin`,
5:`instr 5                              ; the lighthouse under your finger
kfp    port chnget:k("bfp"), .02, chnget:i("bfp")
kfd    port chnget:k("bfd"), .02, chnget:i("bfd")
kn     chnget "bn"
aph    phasor kfp
kduty  = min(1, kn*kfp/max(20, kfd))
aq     = aph/kduty
asig   = sin(6.283185*aph*kfd/kfp)*tablei:a(limit(aq, 0, 1), giHann, 1)*.42*linsegr:a(0, .01, 1, .06, 0)
gaL    = gaL+asig
gaR    = gaR+asig
endin`};
export const prune=(used,l=[])=>{const f=new Set(l.filter(o=>o.k==='harv'||o.k==='mill').map(o=>o.src)),n=[1,2,3,4].filter(i=>used.has(i)||i===1&&used.has(51)||i===2&&used.has(52));return TAB+'\n'+[...f].map(ft).join('\n')+'\n\n'+n.map(i=>I[i]).join('\n\n')};
export const LIVE=()=>TAB+'\n'+Object.keys(FILES).filter(k=>k!=='own').map(ft).join('\n')+'\n'+ft('own')+'\n\n'+[1,2,3,4,5].map(i=>I[i]).join('\n\n');
