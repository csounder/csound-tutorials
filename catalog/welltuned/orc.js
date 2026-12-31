/* The Well-Tuned Csound: the instruments. p4 seconds that are already over, p5 loudness, p6 left and right, p7 Hz, p8 whole length. Dr.B & Dr.C, December 31, 2026 */
export const TAB=`giSine ftgen 0, 0, 16384, 10, 1
giOrg  ftgen 0, 0, 16384, 10, 1, .6, .42, .3, .2, .15, .1, .08, .05, .04
; what stands in a room at one place: a wave between the walls, x and y from 0 to 1
opcode Stand, k, kkii
 kx, ky, ihz, iph xin
 k1    = abs(cos(6.28318*ihz*(kx*7.3)/343+iph))
 k2    = abs(cos(6.28318*ihz*(ky*5.1)/343+iph*1.7))
       xout .05+.95*k1*k2
endop`;
const T=`kt     line p4, p3, p4+p3\n`,O=`aL     = a1*sqrt(1-p6)*1.41*p5
aR     = a1*sqrt(p6)*1.41*p5
gaL    = gaL+aL
gaR    = gaR+aR
endin`;
export const I={
1:`instr 1                              ; one stroke on a string, with the pedal down. p9 how hard, 0 to 1
${T}ih     = 1.1+1.3*(p7/500)^.6
ke     = exp(-kt*ih)*min(1, kt*500+.1)*min(1, max(0, (p8-kt)*6))
a1     oscili .5, p7, giSine
a2     oscili .3*exp(-kt*ih*.6), p7*2.0006, giSine
a3     oscili (.1+.25*p9)*exp(-kt*ih), p7*3.002, giSine
a4     oscili (.04+.2*p9)*exp(-kt*ih*1.6), min(15000, p7*4.005), giSine
an     rand .35*p9+.05, 2
an     butterlp an, 900+3000*p9
a1     = (a1+a2+a3+a4+an*exp(-kt*110))*interp(ke)*.85
${O}`,
2:`instr 2                              ; one tone that stands in the room, while somebody walks from p9, p10 to p11, p12
${T}ku     = min(1, kt/p8)
ku     = ku*ku*(3-2*ku)
ka     Stand p9+(p11-p9)*ku, p10+(p12-p10)*ku, p7, p7*.37
kb     Stand p9+.025+(p11-p9)*ku, p10+(p12-p10)*ku, p7, p7*.37
ke     = min(1, kt*.7)*min(1, max(0, (p8-kt)*.7))
a1     oscili p5*.5*ke, p7, giSine
gaL    = gaL+a1*interp(ka)
gaR    = gaR+a1*interp(kb)
endin`,
3:`instr 3                              ; a string that is bowed, without vibrato
${T}ke     = min(1, kt*9)*min(1, max(0, (p8-kt)*7))
kjt    randi .0006, 5, rnd(1)
a0     vco2 .55, p7*(1+kjt), 0
a2     vco2 .3, p7*(1.0007-kjt), 0
a1     butterlp a0+a2, 900+p7*3*ke
a1     butterhp a1, p7*.6
a1     = a1*interp(ke)*.75
${O}`,
4:`instr 4                              ; a pipe with ten partials, so that one can hear whether it is in tune
${T}ke     = min(1, kt*30)*min(1, max(0, (p8-kt)*8))*(.45+.55*exp(-kt*1.4))
a1     oscili .5, p7, giOrg
a1     butterlp a1, 5200
a1     = a1*interp(ke)*.75
${O}`};
export const HANDS=`instr 51                                       ; eight tones stand in the room, and you stand somewhere, too
kx     portk chnget:k("sx"), .12, chnget:i("sx")
ky     portk chnget:k("sy"), .12, chnget:i("sy")
ii     = 0
aL     = 0
aR     = 0
kg     linsegr 0, 1.5, 1, 1.2, 0
#define TONE(N) #
ih$N   chnget "sf$N"
kh$N   portk chnget:k("sf$N"), .4, ih$N
kc$N   = abs(cos(6.28318*kh$N*(kx*7.3)/343+kh$N*.37))
kd$N   = abs(cos(6.28318*kh$N*(ky*5.1)/343+kh$N*.629))
ke$N   = abs(cos(6.28318*kh$N*((kx+.025)*7.3)/343+kh$N*.37))
km$N   portk (chnget:k("sm$N")), .15, 0
at$N   oscili .062*km$N, kh$N, giSine
aL     = aL+at$N*interp(.05+.95*kc$N*kd$N)
aR     = aR+at$N*interp(.05+.95*ke$N*kd$N)
#
$TONE(0)
$TONE(1)
$TONE(2)
$TONE(3)
$TONE(4)
$TONE(5)
$TONE(6)
$TONE(7)
gaL    = gaL+aL*kg*4
gaR    = gaR+aR*kg*4
endin`;
export const prune=used=>TAB+'\n\n'+Object.keys(I).map(Number).filter(i=>used.has(i)).map(i=>I[i]).join('\n\n');
export const LIVE=()=>prune(new Set(Object.keys(I).map(Number)))+'\n'+HANDS;
