/* The players: a sampled band and a piano played inside. Dr.B & Dr.C, December 2026 */
export const GM='sf_GMbank.sf2',LV={0:1.15,6:2.29,8:1.93,9:1.17,11:0.73,12:1.26,19:1.88,40:0.75,41:0.92,42:0.87,43:1.01,46:0.54,48:0.79,52:1.19,56:1.29,57:1.46,60:0.62,68:0.74,70:1.19,71:0.84,73:0.63,79:0.26,45:0.74};
export const ORC=`giGM   sfload "${GM}"                ; 128 instruments
gindx  = 0
while gindx < 128 do
 gip   sfpreset gindx, 0, giGM, gindx
 gindx = gindx+1
od

instr 63                             ; a player. p4 key, p5 loudness, p6 left and right, p7 instrument, p8 how it is played, p9 level
ihz    = cpsmidinn(p4)
if p8 == 11 then                     ; a string inside the piano, plucked with a finger
 asig  pluck 1, ihz, ihz, 0, 1
 asig  butterlp asig, limit(ihz*(3+6*p5), 400, 7000)
 ahit  butterbp rand:a(expon:a(.4, .02, .001)), 1500, 900
 asig  = (asig+ahit)*p5*.62*linseg:a(0, .002, 1, max(p3-.4, .01), 1, .39, 0)
elseif p8 == 12 then                 ; a fingernail on a string that is wound with copper
 ano   rand 1
 kmv   randi 1, 9
 a1    reson ano, ihz*(7+kmv), ihz*.5, 2
 a2    reson ano, ihz*(19+kmv*3), ihz*2, 2
 a3    reson ano, ihz*2, 3, 2
 asig  = (a1+a2*.6+a3*1.5)*p5*.3*linseg:a(0, p3*.45, 1, p3*.55, 0)
elseif p8 == 13 then                 ; somebody whistles
 kvb   = linseg:k(0, .3, 0, .4, .006, 1, .006)*poscil:k(1, 5.1)
 asig  = poscil:a(1, ihz*(1+kvb+expon:k(.03, .08, .0001)))+butterbp:a(rand:a(.35), ihz, ihz*.08)
 asig  = asig*p5*.3*linseg:a(0, .05, 1, max(p3-.15, .01), 1, .1, 0)
else
 iprog = (p7 >= 40 && p7 <= 48 && p7 != 46 ? (p8 == 1 || p8 == 6 ? 45 : (p8 == 2 ? 44 : p7)) : p7)
 ilev  = (iprog == 45 ? .95 : p9)
 if p8 == 9 && p7 < 40 then          ; an overtone of a piano string: the tone, an octave higher and thin
  asig = (poscil:a(expon:a(1, 2.6, .01), ihz*2)+poscil:a(expon:a(.25, 1.1, .01), ihz*4))*p5*.34*linseg:a(0, .003, 1, max(p3-.3, .01), 1, .29, 0)
 else
  aL, aR sfplay3 int(35+80*p5), int(p8 == 9 ? p4+12 : p4), 1, 1, iprog
  aenv = linseg:a(0, (iprog < 40 || iprog >= 45 && iprog <= 46 ? .002 : .03), 1, max(p3-.17, .01), 1, .14, 0)
  asig = (aL+aR)/65536*aenv*p5*ilev*4
  if p8 == 10 then                   ; with a mute
   asig butterlp asig, 1300
   asig = asig*1.2
  elseif p8 == 9 then
   asig butterlp asig, ihz*4.4
   asig = asig*.8
  elseif p8 == 6 then                ; the string hits the wood
   ahit butterbp rand:a(expon:a(.6*p5, .02, .001)), 1900, 1800
   asig = asig*1.3+ahit
  endif
 endif
endif
aL, aR pan2 asig, p6
gaL    = gaL+aL
gaR    = gaR+aR
endin`;
