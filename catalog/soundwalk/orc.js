/* The Soundwalk: what sounds on the map, the walker, the ground under the feet, and the way from the world to the dream. Dr.B & Dr.C, January 2027 */
/* name, how far it carries (meters), code. Every source writes its sound into gaPt[p4]. Age: how many seconds since it last began? */
const B={
sea:['The sea',16,`k1     = .5+.5*poscil:k(1, 1/8.3, -1, .7)
k2     = .5+.5*poscil:k(1, 1/11.1, -1, .2)
an     pinker
asig   = butterlp(an, 350+3400*k1^3)*(.1+.9*k1^3)+butterbp(an, 1100+1500*k2, 1600)*k2^4*.9
asig   = asig*1.5`],
gulls:['Seagulls',22,`kage, kch Age 1.4, 5.5, .3
kph    = frac(kage*(2.6+1.5*kch))
kon    = (kage < .5+1.5*kch ? 1 : 0)
kf     = (760+500*kch)*(1+.75*sin(3.14159*sqrt(kph)))
as     vco2 .5, portk(kf, .008, 900)
asig   = butterbp(as, 2100, 1400)*1.6+butterbp(as, 3600, 900)*.7
asig   = asig*portk(kon*sin(3.14159*kph)*(kph > .82 ? 0 : 1), .012)*.9`],
ship:['A ship with its engine running',14,`ae     mpulse 1, 1/6.4
asig   = mode(ae, 74, 7)*1.1+mode(ae, 131, 9)*.6+mode(ae, 410, 9)*.22
asig   = asig+butterlp(pinker(), 260)*(.5+.3*poscil:k(1, 6.4))*.8+poscil:a(.05, 312)*(.6+.4*poscil:k(1, .7))`],
ropes:['Ropes that beat against the masts',10,`kage, kch Age .22, 1.5, .1
ae     diff a(kage == 0 ? .5+.5*kch : 0)
asig   = mode(ae, 1830+340*int(kch*3), 90)+mode(ae, 3210, 110)*.5+mode(ae, 5270, 100)*.3
asig   = asig*2.2`],
horn:['A foghorn',60,`kage, kch Age 13, 19, 1.5
as     vco2 .5, 92
a2     vco2 .4, 116.5
asig   butterlp as+a2, 620
asig   = asig*portk((kage < 3.2 ? 1 : 0), .16)*.9`],
church:['The church bell',48,`kage, kch Age 3.1, 3.3, .2
ae     diff a(kage == 0 ? .9+.1*kch : 0)
asig   = mode(ae, 110, 700)*.5+mode(ae, 220, 800)*.8+mode(ae, 262, 700)*.7+mode(ae, 331, 500)*.4+mode(ae, 441, 700)*.6+mode(ae, 663, 500)*.3+mode(ae, 1180, 500)*.16
asig   = asig*1.1`],
fountain:['A fountain',10,`an     pinker
ad     dust .8, 70
asig   = butterhp(an, 900)*.5+butterbp(an, 620, 300)*.5+mode(ad, 830, 14)*.5+mode(ad, 1390, 16)*.4+mode(ad, 2270, 16)*.25`],
market:['People at the market',12,`asig   = 0
ki     = 0
while ki < 1 do
ki     += 1
od
kp1    = 128+24*jspline:k(1, .7, 3)
kp2    = 196+38*jspline:k(1, .8, 3.5)
kp3    = 236+50*jspline:k(1, .6, 3)
aw     pinker
av1    = (vco2:a(.4, kp1)+aw*.16)*portk((randomh:k(0, 1, 4.6, 3) > .34 ? 1 : 0), .03)
av2    = (vco2:a(.35, kp2)+aw*.16)*portk((randomh:k(0, 1, 5.3, 3) > .4 ? 1 : 0), .03)
av3    = (vco2:a(.3, kp3)+aw*.2)*portk((randomh:k(0, 1, 4.1, 3) > .5 ? 1 : 0), .03)
asig   = butterbp(av1, portk(randomh:k(330, 760, 5.2, 3), .03, 500), 110)+butterbp(av1, portk(randomh:k(900, 2100, 4.7, 3), .03, 1400), 190)*.9
asig   = asig+butterbp(av2, portk(randomh:k(380, 860, 5.7, 3), .03, 600), 120)+butterbp(av2, portk(randomh:k(1100, 2500, 5.1, 3), .03, 1700), 220)*.9
asig   = asig+butterbp(av3, portk(randomh:k(420, 950, 4.4, 3), .03, 600), 130)+butterbp(av3, portk(randomh:k(1200, 2700, 4.9, 3), .03, 1900), 230)*.9+butterhp(aw, 4500)*.06
asig   = asig*2.4`],
accordion:['Somebody plays the accordion',13,`kn     = int(phasor:k(1/12)*24)
kk     table kn, 210
kf     = cpsmidinn(portk(kk, .012, 69))
as     vco2 .22, kf*.9965
a2     vco2 .22, kf*1.0035
a3     vco2 .1, kf*2
kb     = int(phasor:k(1/12)*4)
kbf    = cpsmidinn(kb == 0 ? 45 : kb == 1 ? 50 : kb == 2 ? 52 : 45)
kwz    = phasor:k(8/12*3/3*1)
k3     = int(phasor:k(1/12)*12)%3
a4     vco2 .22, portk(kbf*(k3 == 0 ? 1 : 2), .006, 110)
ksh    = 1-.75*exp(-22*(phasor:k(24/12)/2))
asig   = butterlp(as+a2+a3, 3600)*ksh+butterlp(a4, 700)*exp(-5*phasor:k(12/12))*1.2
asig   = asig*.85*(.85+.15*poscil:k(1, .21))`],
pigeons:['Pigeons',7,`kage, kch Age 1.6, 4.6, .4
kon    = (kage < .9+.7*kch ? 1 : 0)
kf     = 330+60*kch+45*sin(kage*5.5)
asig   poscil .7, kf
asig   = (asig+poscil:a(.15, kf*2))*portk(kon*(.35+.65*abs(sin(kage*38))), .008)*.9`],
bird:['A blackbird',18,`kage, kch Age 1.7, 4.8, .1
kn     = int(kage*7.5)
kph    = frac(kage*7.5)
kon    = (kage < .7+1.1*kch ? 1 : 0)
kf     = 1900+1500*abs(sin(kn*2.4+kch*19))+500*sin(kn*5+kch*7)*kph
asig   poscil .6, portk(kf, .006, 2400)
asig   = (asig+poscil:a(.1, kf*2))*portk(kon*sin(3.14159*kph), .006)*.75`],
leaves:['The wind in the trees',14,`kw     = .5+.5*jspline:k(1, .12, .5)
an     pinker
asig   = butterbp(an, 1500+2200*kw, 2600)*(.12+kw*kw*1.1)+butterlp(an, 300)*.25*kw`],
brook:['A brook',10,`an     pinker
ad     dust 1, 26
ad2    dust 1, 31
asig   = mode(ad, portk(randomh:k(380, 900, 23), .004, 500), 16)*.7+mode(ad2, portk(randomh:k(800, 2100, 27), .004, 1200), 20)*.55+butterbp(an, 1300, 1700)*.28+butterbp(an, 420, 200)*.3
asig   = asig*.9`],
pecker:['A woodpecker',26,`kage, kch Age 4.5, 9, 1
kon    = (kage < .75 ? 1 : 0)
ktr    metro 17
ae     diff a(ktr*kon*(1-kage*.9))
asig   = mode(ae, 840, 18)+mode(ae, 1470, 20)*.7+mode(ae, 2510, 18)*.4
asig   = asig*1.9`],
crickets:['Crickets',9,`kph    phasor 2.3
kg     = portk((kph < .46 ? 1 : 0)*(.5+.5*poscil:k(1, 31)), .002)
asig   = poscil:a(.3, 4310)*kg+poscil:a(.22, 4790)*portk((phasor:k(1.9) < .5 ? 1 : 0)*(.5+.5*poscil:k(1, 27)), .002)
asig   = asig*.55`],
train:['A train that waits',13,`asig   = poscil:a(.3, 100)+poscil:a(.22, 200)+poscil:a(.13, 300)+poscil:a(.06, 617)*(.7+.3*poscil:k(1, .31))
asig   = asig+butterlp(pinker(), 900)*.35
kage, kch Age 6, 11, 2
ah     = butterhp(pinker(), 2200)*portk((kage < 1.1 ? exp(-2.4*kage) : 0), .01)
asig   = asig*.7+ah*.8`],
speaker:['The loudspeaker on the platform',26,`kage, kch Age 11, 17, .6
ag     = poscil:a(1, 523)*portk((kage < 1.4 ? exp(-3*kage) : 0), .006)+poscil:a(1, 415)*portk((kage > .55 && kage < 2.4 ? exp(-2.6*(kage-.55)) : 0), .006)+poscil:a(1, 349)*portk((kage > 1.1 && kage < 3.4 ? exp(-2*(kage-1.1)) : 0), .006)
kv     = (kage > 3 && kage < 7.5+2*kch ? 1 : 0)*(randomh:k(0, 1, 5.1, 3) > .22 ? 1 : 0)
av     = vco2:a(.5, 178+30*jspline:k(1, .6, 2.2))+pinker()*.2
av     = butterbp(av, portk(randomh:k(400, 850, 5.6, 3), .025, 600), 110)+butterbp(av, portk(randomh:k(1000, 2300, 5.1, 3), .025, 1500), 190)
av     = av*portk(kv, .025)*4
asig   = ag*.34+butterhp(butterlp(av, 3000), 380)
asig   = asig+delay(asig, .31)*.35`],
clock:['The large clock',9,`kage, kch Age 1, 1, .1
ae     diff a(kage == 0 ? 1 : 0)
asig   = mode(ae, 1240, 26)+mode(ae, 2630, 30)*.7+mode(ae, 4470, 24)*.4
asig   = asig*2`],
lamp:['A lamp that hums',5,`as     vco2 .4, 120, 2, .2
asig   = butterbp(as, 1200, 900)*.6+poscil:a(.3, 120)+poscil:a(.14, 240)
asig   = asig*(.8+.2*(randomh:k(0, 1, 9, 3) > .88 ? -1 : 1))*.55`],
smith:['A workshop, and a hammer',20,`kph    = phasor:k(1/4.8)*8
kn     = int(kph)
kon    = (kn == 0 || kn == 1 || kn == 2 || kn == 4 || kn == 5 ? 1 : 0)
ae     diff a(changed2:k(kn)*kon*(kn == 0 || kn == 4 ? 1 : .6))
asig   = mode(ae, 1270, 130)+mode(ae, 2740, 190)*.7+mode(ae, 4130, 170)*.4+mode(ae, 330, 12)*.8
asig   = asig*1.7`],
frogs:['Frogs at the pond',12,`k1     = (phasor:k(.9) < .32 ? 1 : 0)
k2     = (phasor:k(.67, .4) < .3 ? 1 : 0)
a1     vco2 .5, 88+6*poscil:k(1, .3)
a2     vco2 .5, 117
asig   = butterbp(a1, 640, 200)*portk(k1, .015)+butterbp(a2, 980, 260)*portk(k2, .015)
asig   = asig*1.7`],
owl:['An owl',28,`kage, kch Age 6, 11, .8
kon    = (kage < .5 ? 1 : 0)+(kage > .95 && kage < 1.15 ? .7 : 0)+(kage > 1.3 && kage < 2.3 ? 1 : 0)
kf     = 392-26*limit(kage-1.3, 0, 1)+5*poscil:k(1, 7)
asig   = (poscil:a(.7, kf)+poscil:a(.08, kf*2)+butterbp(pinker(), 400, 120)*.15)*portk(kon, .05)`],
window:['A piano behind a window',11,`kn     = int(phasor:k(1/14.4)*32)
kt     changed2 kn
kk     table kn, 211
ae     diff a(kt*(kk > 0 ? 1 : 0))
kf     = cpsmidinn(samphold:k(kk, kt*kk))
ae     = ae+butterlp(pinker(), 900)*.0
asig   = 0
a1     = reson(ae, kf, 1.1, 0)*.0018+reson(ae, kf*2.003, 2, 0)*.0014+reson(ae, kf*3.01, 3, 0)*.0008
asig   butterlp a1*7, 1500
asig   = asig+butterbp(pinker(), 1500, 900)*.012`]};
export const KIND=Object.keys(B),NAME=Object.fromEntries(KIND.map(k=>[k,B[k][0]])),REACH={...Object.fromEntries(KIND.map(k=>[k,B[k][1]])),own:12};NAME.own='Your own sound';
const GAIN={brook:2.2,clock:5,crickets:2,fountain:2,lamp:1.5,leaves:2.8,pecker:3,ropes:5.5,smith:2,window:1.6,church:0.8,owl:0.7,frogs:1.4,speaker:0.9};
export const NUM=k=>k==='own'?60:11+KIND.indexOf(k);
const HEADS=`gaPt[]  init 13                      ; one signal for every sound on the map
gaW     init 0
gaF     init 0
giMel   ftgen 210, 0, 32, -2, 69,72,76,76,74,72, 74,77,81,81,79,77, 76,79,83,83,81,79, 76,72,74,71,69,69
giPia   ftgen 211, 0, 32, -2, 64,0,67,71,0,69,67,0, 62,0,66,69,0,74,71,0, 60,64,67,0,71,0,67,64, 59,0,62,66,0,0,0,0
giWay   ftgen 200, 0, -768, -2, 0    ; the way: 256 times x, y and where you look. The score fills it
giDream ftgen 201, 0, -65, -2, 0     ; from the world to the dream
giPts   ftgen 202, 0, -64, -2, 0     ; the sounds: x, y, loud, how far they carry
giGrnd  ftgen 203, 0, -384, -2, 0    ; the ground: 24 x 16 squares
giChord ftgen 204, 0, -32, -2, 110,164.8,220,277.2,329.6,415.3,493.9,554.4, 98,146.8,220,246.9,293.7,392,440,587.3, 87.3,130.8,207.7,261.6,311.1,392,466.2,523.3, 82.4,164.8,185,246.9,329.6,370,493.9,659.3
gkX     init 50
gkY     init 30
gkH     init 0
gkGo    init 0
gkD     init 0
gkProg  init 0

opcode Age, kk, iii                  ; now and then: how long ago did it begin? And a number by chance for this time
imin, imax, ifirst xin
knext  init ifirst
kage   init 99
kch     init .5
kage   = kage+ksmps/sr
knext  = knext-ksmps/sr
knew   random imin, imax
kc     random 0, 1
if knext <= 0 then
  kage  = 0
  knext = knew
  kch    = kc
endif
       xout kage, kch
endop
`;
const VARS=s=>['rain','wind','feet','lx','ly','lh','dream'].map(k=>`gk${k[0].toUpperCase()+k.slice(1)} init ${s[k]??0}`).join('\n');
const WALK=`instr 1                              ; you. p4: where on the way, in seconds, p5: how long the way is, p6: 1 = led by hand
if p6 > .5 then
  kx     = gkLx
  ky     = gkLy
  gkH    = gkLh
  gkD    = gkDream
  gkProg = frac((timeinsts:k()+p4)/64)
else
  kpos   = limit((timeinsts:k()+p4)/p5, 0, 1)
  kj     = kpos*254.999
  ki     = int(kj)
  kfr    = kj-ki
  kx     = table:k(ki*3, 200)*(1-kfr)+table:k(ki*3+3, 200)*kfr
  ky     = table:k(ki*3+1, 200)*(1-kfr)+table:k(ki*3+4, 200)*kfr
  gkH    = table:k(ki*3+2, 200)*(1-kfr)+table:k(ki*3+5, 200)*kfr
  gkD    tablei kpos*63.99, 201
  gkProg = kpos*.999
endif
kx0    init i(kx)
ky0    init i(ky)
gkGo   portk sqrt((kx-kx0)^2+(ky-ky0)^2)*sr/ksmps, .12   ; meters in a second
kx0    = kx
ky0    = ky
gkX    = kx
gkY    = ky
endin

instr 2                              ; your steps. Every 75 centimeters the next one, and the ground gives it its sound
kway   init .4
kway   = kway+gkGo*ksmps/sr/.75
kst    = (kway >= 1 && gkGo > .25 && timeinsts:k() > .3 ? 1 : 0)
kway   = (kway >= 1 ? kway-1 : kway)
kgr    table int(limit(gkY, 0, 63.9)/4)*24+int(limit(gkX, 0, 95.9)/4), 203
kage   init 9
kage   = (kst == 1 ? 0 : kage+ksmps/sr)
kch     random .7, 1
ks     samphold kch, kst+.0001
ae     diff a(kst*ks)
an     pinker
k1     = portk(exp(-kage*26)*(kage < .5 ? 1 : 0), .003)
k2     = portk(exp(-abs(kage-.11)*30)*(kage < .6 ? 1 : 0), .006)
ast    = butterbp(an, 1900, 1500)*k1*.5+mode(ae, 190, 5)*.5+butterbp(an, 2900, 1500)*k2*.13           ; 0 stone
awd    = mode(ae, 118, 7)*1.5+mode(ae, 262, 8)*.9+butterbp(an, 900, 800)*k1*.25                        ; 1 wood
agr    = (butterbp(an, 3100, 2600)*(k1+k2)*(.4+randomh:k(0, 1, 140)))*.5+butterbp(an, 700, 500)*k1*.2  ; 2 gravel
afo    = (butterbp(an, 4300, 3800)*(k1*.5+k2)*(.2+randomh:k(0, 1, 70)))*.42+butterlp(an, 200)*k1*.5     ; 3 leaves and earth
awa    = butterbp(an, 1100+1400*exp(-kage*14), 900)*(k1+k2)*.8                                       ; 4 water
kw0    portk (kgr == 0 ? 1 : 0), .05
kw1    portk (kgr == 1 ? 1 : 0), .05
kw2    portk (kgr == 2 ? 1 : 0), .05
kw3    portk (kgr == 3 ? 1 : 0), .05
kw4    portk (kgr == 4 ? 1 : 0), .05
asig   = (ast*kw0+awd*kw1+agr*kw2+afo*kw3+awa*kw4)*gkFeet*.55*(1-.75*gkD)
kside  init 1
kside  = (kst == 1 ? -kside : kside)
aL, aR pan2 asig, .5+.1*portk(kside, .01)
gaL    = gaL+aL
gaR    = gaR+aR
gaW    = gaW+asig*(.08+.5*gkD)
endin

instr 3                              ; the weather is everywhere
an1    pinker
an2    pinker
kg     = .5+.5*jspline:k(1, .1, .45)
ad     dust 1, 5+70*gkRain
ar1    = (butterhp(an1, 1900)*.5+butterbp(an1, 700, 500)*.25)*gkRain^1.4+mode(ad, 2100+900*randomh:k(0, 1, 50), 9)*gkRain^.7*.3
ar2    = (butterhp(an2, 1900)*.5+butterbp(an2, 700, 500)*.25)*gkRain^1.4+mode(delay(ad, .17), 2700, 9)*gkRain^.7*.3
aw1    = butterbp(an1, 260+700*kg, 160+200*kg)*kg*kg*2.4*gkWind
aw2    = butterbp(an2, 300+620*kg, 160+200*kg)*kg*kg*2.4*gkWind
gaL    = gaL+(ar1+aw1)*.42*(1-.5*gkD)
gaR    = gaR+(ar2+aw2)*.42*(1-.5*gkD)
gaW    = gaW+(ar1+aw2)*.25*gkD
endin
`;
const PLACE=flat=>`instr 80                             ; what you hear of it, from where you stand. p4: which one
asig   = gaPt[p4]
gaPt[p4] = 0
ksx    portk table:k(p4*4, 202), .05, table:i(p4*4, 202)
ksy    portk table:k(p4*4+1, 202), .05, table:i(p4*4+1, 202)
kl     portk table:k(p4*4+2, 202), .05, table:i(p4*4+2, 202)
krch   table p4*4+3, 202
kdx    = ksx-gkX
kdy    = gkY-ksy                      ; on the map, up is in front
kdis   = sqrt(kdx*kdx+kdy*kdy)
kazim  = taninv2(kdx, kdy+.0001)*57.2958-gkH
kelev  = 0
ksid   = sin(kazim*.0174533)*limit(kdis/2.5, 0, 1)   ; very near, it is all around you
kfro   = cos(kazim*.0174533)
asig   dcblock asig*kl
; 1. the dream: near a sound, it begins to sing. Three tones of a chord ring in it, and the chord changes on the way
kdr    = gkD*(.3+.7*exp(-kdis/22))
kc     = int(gkProg*4)*8
kf1    portk table:k(kc+(p4*3)%8, 204), .4, 220
kf2    portk table:k(kc+(p4*3+2)%8, 204), .4, 330
kf3    portk table:k(kc+(p4*3+5)%8, 204)*2, .4, 440
kvb    = 1+.003*poscil:k(1, 4.3+p4*.17)
ain    = asig+pinker()*.00001
as1    = resonz(ain, kf1*kvb, 2.2, 1)+resonz(ain, kf2*kvb, 2.6, 1)*.8+resonz(ain, kf3*kvb, 3.4, 1)*.6
kpk    init 0
kbl    max_k asig, 1, 1
kpk    = max(kpk*(1-.8*ksmps/sr), kbl)
kr1    portk max(rms:k(asig), kpk*.16), .9
kr2    portk rms:k(as1), .9
as1    = as1*portk(limit(kr1*.9/(kr2+.0003), .2, 60), .3, 8)
asig   = asig*(1-.9*kdr)+tanh(as1*.8)*kdr
; 2. the air, and the way
kloud  = (krch/(krch+kdis))^(1.9-.5*gkD)
asig   butterlp asig, 1100+15500*exp(-kdis/30)
asig   = asig*kloud
abak   butterlp asig, 2600
kbk    = limit(-kfro, 0, 1)*.6
asig   = asig*(1-kbk)+abak*kbk
kwet   = (.045+.1*limit(kdis/50, 0, 1)+.75*gkD)
${flat?`kplace = .5+.47*ksid
aL, aR pan2 asig, kplace
gaL    = gaL+aL
gaR    = gaR+aR
gaW    = gaW+asig*kwet*1.3`:`; 3. two ears: the sound comes to the far one a little later and darker
al     vdelay3 asig, a(.34+.33*ksid), 5
ar     vdelay3 asig, a(.34-.33*ksid), 5
al     tone al, 15000*(1-limit(ksid, 0, 1)*.84)+400
ar     tone ar, 15000*(1-limit(-ksid, 0, 1)*.84)+400
gaL    = gaL+al*sqrt(.5-.4*ksid)*1.25
gaR    = gaR+ar*sqrt(.5+.4*ksid)*1.25
gaW    = gaW+asig*kwet*1.3`}
endin`;
const clean=c=>c.replace(/asig   = 0\nki     = 0\nwhile ki < 1 do\nki     \+= 1\nod\n/,'').replace(/kwz    = .*\n/,'').replace(/ae     = ae\+butterlp\(pinker\(\), 900\)\*\.0\nasig   = 0\n/,'');
export const ORC=(only,flat,s={})=>VARS(s)+'\n'+HEADS+'\n'+KIND.map(k=>only&&!only.includes(k)?'':`instr ${NUM(k)}                             ; ${B[k][0]}\nseed   p4*17+3\n${clean(B[k][2])}\ngaPt[p4] = gaPt[p4]+asig*${+(.5*(GAIN[k]||1)).toFixed(3)}\nendin`).filter(Boolean).join('\n\n')+(only&&!only.includes('own')?'':`\n\ninstr 60                             ; a sound that you have recorded yourself. p5: its table, p6: how long it is
asig   poscil3 .9, 1/p6, p5
gaPt[p4] = gaPt[p4]+asig
endin`)+'\n\n'+WALK+'\n'+PLACE(flat);
export const RC=`instr 90                             ; the air around it all. In the dream, it does not forget
kfb    = .72+.245*gkD
aw1, aw2 reverbsc gaW, delay(gaW, .013), kfb, 5200-1200*gkD
aL     dcblock gaL+aw1*gkRoom*1.5
aR     dcblock gaR+aw2*gkRoom*1.5
       outs tanh(aL*gkVol*1.5)*.9, tanh(aR*gkVol*1.5)*.9
gaL    = 0
gaR    = 0
gaW    = 0
endin`;
