/* MiCsound: one instrument for particles. p4 seconds that are already over, p5 loudness, p6 left and right, p7 Hz, p8 whole length. Dr.B & Dr.C, December 31, 2026 */
export const TAB=`giSine ftgen 0, 0, 16384, 10, 1`;
export const I={1:`instr 1                              ; one particle. p9 what: 0 string, 1 skin, 2 click, 3 hiss, 4 metal, 5 glass. p10 1: backwards. p11 half-tones that it glides. p12 thousandths of a second between the ears
kt     line p4, p3, p4+p3
ku     = min(1, kt/p8)
kw     = (p10 > .5 ? 1-ku : ku)
kc     = 7-4.5*exp(-p8*2.5)
kenv   = (exp(-kw*kc)-exp(-kc))/(1-exp(-kc))*min(1, kt*1800+.1)*min(1, max(0, (p8-kt)*900))
kf     = p7*2^(p11*ku/12)
if p9 < .5 then
 a1    vco2 .8, kf, 0
 a1    butterlp a1, min(12000, kf*(1.5+7*kenv)+300)
 a1    = a1*1.05
elseif p9 < 1.5 then
 a1    oscili .72, kf*(1+1.5*exp(-kt*60)), giSine
 an    rand .5, 2
 an    butterlp an, 1800
 a1    = a1+an*.6*exp(-kt*120)
elseif p9 < 2.5 then
 an    rand 2.3*min(1, sqrt(900/kf)), 2
 a1    butterbp an, min(9000, kf*4), kf*3+200
 a1    = a1*min(1, exp(-kt*150)+.12)
elseif p9 < 3.5 then
 an    rand .62, 2
 a1    butterhp an, min(7000, 900+kf*3)
elseif p9 < 4.5 then
 a1    oscili .45, kf, giSine
 a2    oscili .3, kf*2.76, giSine
 a3    oscili .18, kf*5.4, giSine
 a1    = a1+a2+a3
else
 am    oscili kf*2.2*kenv, kf*3.5, giSine
 a1    oscili .85, a(kf)+am, giSine
endif
a1     = a1*interp(kenv)
ad     vdelay a1, abs(p12), 90
aL     = (p12 < 0 ? ad : a1)*sqrt(1-p6)*1.41*p5
aR     = (p12 > 0 ? ad : a1)*sqrt(p6)*1.41*p5
gaL    = gaL+aL
gaR    = gaR+aR
endin`};
export const prune=()=>TAB+'\n\n'+I[1];
export const LIVE=prune;
