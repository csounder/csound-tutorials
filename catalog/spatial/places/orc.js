/* Places: every sound is made once, and then it gets a place in the room. Dr.B & Dr.C, January 2027 */
export const NS=14;
/* p4 loud, p5 Hertz, p6 which point in the room, p7 a color from 0 to 1 */
const B=[
['a section of cellos',`kvib   = 1+.004*poscil:k(linseg:k(0, 1, 1), 4.9+rnd(.6))
asig   vco2 .2, p5*kvib
as2    vco2 .2, p5*1.0045*(1+.004*poscil:k(1, 5.3))
as3    vco2 .2, p5*.9961*(1+.004*poscil:k(1, 4.6))
asig   = asig+as2+as3+pinker()*.035
asig   butterlp asig, 900+1500*p7+500*linseg:k(0, p3*.4, 1, p3*.6, 0)
asig   = asig+butterbp(asig, 230, 90)*.5+butterbp(asig, 1500, 700)*.35
asig   = asig*linsegr:a(0, min(.55, p3*.3), 1, .5, 0)*1.1`],
['a violin, alone',`kvib   = 1+.0065*poscil:k(linseg:k(0, .5, 0, .6, 1), 5.6)
asig   vco2 .3, p5*kvib
asig   = asig+butterhp(pinker(), 2500)*.05
asig   butterlp asig, 5200
asig   = asig*.5+butterbp(asig, 480, 200)*.5+butterbp(asig, 2900, 1100)*.8
asig   = asig*linsegr:a(0, min(.18, p3*.3), 1, .3, 0)*1.3`],
['a flute',`kvib   = 1+.004*poscil:k(linseg:k(0, .6, 0, .6, 1), 4.8)
asig   poscil .5, p5*kvib
asig   = asig+poscil:a(.13, p5*2*kvib)+poscil:a(.05, p5*3*kvib)
asig   = asig+butterbp(pinker(), p5*2, p5)*.32*expseg:k(3, .09, 1, 1, 1)
asig   = asig*linsegr:a(0, .06, 1, .15, 0)*.8`],
['a choir on ah',`kvib   = 1+.005*poscil:k(1, 5+rnd(.5))
asig   vco2 .25, p5*kvib
as2    vco2 .25, p5*1.006*(1+.005*poscil:k(1, 5.4))
as3    vco2 .25, p5*.994*(1+.005*poscil:k(1, 4.7))
aexc   = asig+as2+as3+pinker()*.12
asig   = butterbp(aexc, 700, 110)*1.6+butterbp(aexc, 1150, 130)+butterbp(aexc, 2750, 240)*.6+butterbp(aexc, 3600, 300)*.35
asig   = asig*linsegr:a(0, min(.6, p3*.3), 1, .6, 0)*1.15`],
['a piano',`asig   = 0
ki     = 0
a1     poscil expsegr:a(1, 2.6, .05, 2, .01, .25, .001), p5*1.0003
a2     poscil expsegr:a(.6, 1.7, .03, 2, .005, .25, .001), p5*2.002
a3     poscil expsegr:a(.35, 1.1, .01, 2, .002, .25, .001), p5*3.006
a4     poscil expsegr:a(.25, .7, .005, 2, .001, .25, .0005), p5*4.014
a5     poscil expsegr:a(.14, .45, .002, 2, .001, .25, .0005), p5*5.03
asig   = (a1+a2+a3+a4+a5)*.42+butterbp(pinker(), 1400, 1500)*expon:a(.5, .03, .001)
asig   = asig*linsegr:a(0, .002, 1, .25, 0)`],
['a bell',`aexc   mpulse 1, 0
asig   = mode(aexc, p5*.5, 900)*.6+mode(aexc, p5, 700)+mode(aexc, p5*1.19, 620)*.8+mode(aexc, p5*1.5, 520)*.5+mode(aexc, p5*2.01, 430)*.7+mode(aexc, min(p5*2.66, 9000), 330)*.4+mode(aexc, min(p5*3.01, 10000), 260)*.3
asig   = asig*1.1+butterhp(pinker(), 3000)*expon:a(.35, .02, .001)`],
['a large drum',`asig   poscil expon:a(1, 1.3, .001), expseg:k(118, .07, 62, 2, 52)
anoi   pinker
asig   = asig*.85+butterbp(anoi, 900, 1100)*expon:a(1.1, .05, .001)+butterlp(anoi, 260)*expon:a(.8, .4, .001)`],
['a clock',`aexc   mpulse 1, 0
asig   = mode(aexc, 2350+650*p7, 22)+mode(aexc, 4300+900*p7, 26)*.7+mode(aexc, 7100, 20)*.5
asig   = asig*2.8+butterhp(pinker(), 2500)*expon:a(.35, .012, .001)`],
['a drop of water',`kf     expseg 700+900*p7, .045, 1900+1500*p7, 1, 1900+1500*p7
asig   poscil expon:a(1.1, .13, .001), kf
asig   = asig+butterhp(pinker(), 4500)*expon:a(.35, .018, .001)`],
['somebody who whispers',`anoi   pinker
ksyl   = abs(jspline:k(1, 2.2, 5.5))
kf1    = 620+randomh:k(-260, 380, 5.1, 3)
kf2    = 1700+randomh:k(-700, 900, 4.3, 3)
kf1    port kf1, .035, 600
kf2    port kf2, .035, 1700
asig   = butterbp(anoi, kf1, 240)*1.4+butterbp(anoi, kf2, 340)*2+butterbp(anoi, 3300, 700)*1.3+butterhp(anoi, 5600)*(.25+randomh:k(0, 1, 6.2, 3))*.9
asig   = asig*port(limit(ksyl*1.7, 0, 1), .025)*linsegr:a(0, .05, 1, .15, 0)*1.05`],
['a glass, rubbed at the edge',`asig   poscil .5, p5*(1+.0012*poscil:k(1, 4.1))
asig   = asig+poscil:a(.16, p5*2.32)*(.6+.4*poscil:k(1, 3.3))+poscil:a(.1, p5*4.25)*(.5+.5*poscil:k(1, 5.1))
asig   = asig+butterhp(pinker(), 5000)*.05
asig   = asig*linsegr:a(0, min(.8, p3*.35), 1, 1, 0)*.75`],
['a guitar',`asig   pluck 1.5, p5, p5, 0, 1
asig   = asig*.9+butterbp(asig, 220, 110)*.4+butterbp(pinker(), 2600, 2000)*expon:a(.5, .015, .001)
asig   butterlp asig, 3200+3200*p7
asig   = asig*linsegr:a(0, .002, 1, .2, 0)`],
['a piece of wood',`aexc   mpulse 1, 0
asig   = mode(aexc, 520+380*p7, 24)+mode(aexc, 1350+900*p7, 24)*.8+mode(aexc, 2900+1200*p7, 20)*.5
asig   = asig*2+butterbp(pinker(), 2200, 2600)*expon:a(.6, .014, .001)`],
['a bird',`kn     = phasor:k(5+5*p7)
kf     = 2500+1500*p7+1600*abs(jspline:k(1, 1, 3))+900*(kn < .5 ? kn*2 : 2-kn*2)
asig   poscil .6, kf
asig   = (asig+poscil:a(.12, kf*2))*limit(sin(3.14159*kn)*1.3, 0, 1)*port(jspline:k(1, 2, 5) > -.25 ? 1 : 0, .012)
asig   = asig*linsegr:a(0, .02, 1, .05, 0)*.5`]];
export const SN=B.map(b=>b[0]);
/* giPt: for every point 8 numbers: right, front, high (in meters, from the corner), loud, wide, behind a wall, -, -   giRm: the room */
export const TAB=(pts,rm)=>[`f 200 @ -256 -2 ${[...Array(16)].flatMap((_,i)=>[0,0,0,0,0,0,0,0].map((_,j)=>+(pts[i]?.[j]??0).toFixed(3))).join(' ')}`,`f 201 @ -16 -2 ${rm.map(x=>+x.toFixed(4)).join(' ')}`];
const HEADS=`gaPt[]  init 17                      ; one signal for every point in the room
        zakinit 10, 1                ; what comes back from the walls: eight directions around you, above, below
gaW     init 0
giPts   ftgen 200, 0, -256, -2, 0    ; where the points are. The score fills it
giRoom  ftgen 201, 0, -16, -2, 26, 40, 17, 13, 15.2, 1.2, .6, .45, .55, 4600, .86, 1, 6200, 24
gkLook  init 0
gkNod   init 0
gkEar   init .5
gkPhon  init 1
gkEcho  init 1

opcode Ring, 0, akkk                 ; an echo, and the direction in which it arrives
asig, kaz, kel, kg xin
kpos   = wrap(kaz, 0, 360)/45
k1     = int(kpos)
kfr    = kpos-k1
k2     = (k1+1)%8
kup    = limit(sin(kel*.0174533), -1, 1)
kar    = sqrt(1-kup*kup)*kg
       zawm asig*(sqrt(1-kfr)*kar), k1
       zawm asig*(sqrt(kfr)*kar), k2
       zawm asig*(abs(kup)*kg), (kup < 0 ? 9 : 8)
endop

opcode Wall, kkkk, kkkk              ; a mirror: where does the sound stand behind it? Out: milliseconds, two angles, how loud
kx, ky, kz, khead xin
kd     = sqrt(kx*kx+ky*ky+kz*kz)
kaz    = taninv2(kx, ky+.00001)*57.2958-khead
kel    = taninv2(kz, sqrt(kx*kx+ky*ky)+.00001)*57.2958
       xout limit(kd/343, .002, .99), kaz, kel, (2.35/(.35+kd))^.8
endop
`;
const PLACE=flat=>`instr 80                             ; a point in the room. p4: which one
kquiet init 9
asig   = gaPt[p4]
gaPt[p4] = 0
; nobody plays here, and the last echo is over? Then it sleeps
kquiet = (rms:k(asig) < .00002 ? kquiet+ksmps/sr : 0)
${flat?'':'if kquiet < 2 then\n'}kx     tablei p4*8, 200, 0, 0
ky     tablei p4*8+1, 200
kz     tablei p4*8+2, 200
kg     tablei p4*8+3, 200
kwid   tablei p4*8+4, 200
kthr   tablei p4*8+5, 200
kW     table 0, 201
kD     table 1, 201
kH     table 2, 201
klx    table 3, 201
kly    table 4, 201
klz    table 5, 201
krf    table 6, 201                   ; how much the walls send back
kfl    table 7, 201                   ; the floor
kce    table 8, 201                   ; the ceiling
kbri   table 9, 201                   ; how bright the walls are
kx     portk kx, .06, table:i(p4*8, 200)
ky     portk ky, .06, table:i(p4*8+1, 200)
kz     portk kz, .06, table:i(p4*8+2, 200)
; 1. from you to the sound
krx    = kx-klx
kry    = ky-kly
krz    = kz-klz
kflat  = sqrt(krx*krx+kry*kry)
kdis   = sqrt(kflat*kflat+krz*krz)
khead  = gkLook+gkNod*13*poscil:k(1, .17)
kazim  = taninv2(krx, kry+.00001)*57.2958-khead
kelev  = taninv2(krz, kflat+.00001)*57.2958
ksid   = sin(kazim*.0174533)*cos(kelev*.0174533)
kfro   = cos(kazim*.0174533)*cos(kelev*.0174533)
knear  = limit((1.1-kdis)/.9, 0, 1)
kloud  = (2.35/(.35+kdis))^.8
kg     portk kg, .05, table:i(p4*8+3, 200)
asig   dcblock asig*kg
; 2. behind a wall, only the low tones remain
asoft  butterlp asig, 420
asig   = asig*(1-kthr)+asoft*.8*kthr
; 3. the air swallows the high tones, and very near, the low ones grow
adir   butterlp asig, 1800+15500*exp(-kdis*.028)
adir   = adir+butterlp(adir, 190)*knear*.9
; 4. a little help: the bands in which the ear looks for in front, behind, above and below
kup    = limit(krz/(kdis+.01), 0, 1)
kdn    = limit(-krz/(kdis+.01), 0, 1)
abnd   = butterbp(adir, 8000, 2600)*kup*1.9+butterbp(adir, 3900, 2600)*limit(kfro, 0, 1)*.55+butterbp(adir, 1050, 600)*limit(-kfro, 0, 1)*.8
adir   = adir+abnd*gkEar*2
ahi    butterhp adir, 3600
adir   = adir-ahi*gkEar*limit(limit(-kfro, 0, 1)*.5+kdn*.9, 0, .8)
; 5. sound needs time
adir   vdelay3 adir, a(limit(kdis/343*1000, .1, 990)), 1000
adir   = adir*kloud*(1-.35*kthr)
kwet   = .17*(1+.8*kthr)*(2.35/(.35+kdis))^.18
${flat?`kplace = .5+.48*sin(kazim*.0174533)
aL, aR pan2 adir, kplace
gaL    = gaL+aL
gaR    = gaR+aR
gaW    = gaW+adir*kwet`:`if gkPhon > .5 then                  ; headphones: the measured ears of a head made of plastic
  aL, aR hrtfmove2 adir, kazim, limit(kelev, -40, 90), "hrtf-44100-left.dat", "hrtf-44100-right.dat"
  aL     = aL*(1-.72*knear*limit(ksid, 0, 1))*2.6
  aR     = aR*(1-.72*knear*limit(-ksid, 0, 1))*2.6
  alow   butterlp adir, 130            ; these ears were measured without the lowest tones. Here they are again
  aL     = aL+alow*.8
  aR     = aR+alow*.8
else                                 ; two loudspeakers: only left and right, near and far
  aL, aR pan2 adir, .5+.48*ksid
endif
gaL    = gaL+aL
gaR    = gaR+aR
gaW    = gaW+asig*kwet
; 6. a large body: the same sound from two more places beside it
kw2    portk kwid, .05
       Ring delay(adir, .011), kazim-10-45*kwid, kelev, kw2*.55
       Ring delay(adir, .017), kazim+10+45*kwid, kelev, kw2*.55
; 7. six walls, and each of them is a mirror
aecho  butterlp asig*((1-.6*kthr)*gkEcho), kbri
km1, kz1, ke1, kg1 Wall -kx-klx, kry, krz, khead   ; the left wall
km2, kz2, ke2, kg2 Wall 2*kW-kx-klx, kry, krz, khead   ; the right wall
km3, kz3, ke3, kg3 Wall krx, 2*kD-ky-kly, krz, khead   ; the wall in front
km4, kz4, ke4, kg4 Wall krx, -ky-kly, krz, khead   ; the wall behind
km5, kz5, ke5, kg5 Wall krx, kry, -kz-klz, khead   ; the floor
km6, kz6, ke6, kg6 Wall krx, kry, 2*kH-kz-klz, khead   ; the ceiling
abuf   delayr 1
ae1    deltap3 km1
ae2    deltap3 km2
ae3    deltap3 km3
ae4    deltap3 km4
ae5    deltap3 km5
ae6    deltap3 km6
       delayw aecho
       Ring ae1, kz1, ke1, kg1*krf
       Ring ae2, kz2, ke2, kg2*krf
       Ring ae3, kz3, ke3, kg3*krf
       Ring ae4, kz4, ke4, kg4*krf
       Ring ae5, kz5, ke5, kg5*kfl
       Ring ae6, kz6, ke6, kg6*kce
endif`}
endin`;
export const ORC=(only,flat)=>HEADS+'\n'+B.map(([n,c],i)=>only&&!only.includes(i+1)?'':`instr ${i+1}                              ; ${n}\n${c.replace(/^asig   = 0\nki     = 0\n/,'')}\ngaPt[p6] = gaPt[p6]+asig*p4\nendin`).filter(Boolean).join('\n\n')+'\n\n'+PLACE(flat);
const AZ=[0,45,90,135,180,-135,-90,-45];
export const RC=`instr 90                             ; your ears, and the room
if gkPhon > .5 then
${AZ.map((a,i)=>`  aL${i}, aR${i} hrtfstat zar(${i}), ${a}, 0, "hrtf-44100-left.dat", "hrtf-44100-right.dat"`).join('\n')}
  aL8, aR8 hrtfstat zar(8), 0, 90, "hrtf-44100-left.dat", "hrtf-44100-right.dat"
  aL9, aR9 hrtfstat zar(9), 0, -40, "hrtf-44100-left.dat", "hrtf-44100-right.dat"
  aEL    = (${[...Array(10)].map((_,i)=>'aL'+i).join('+')})*2.6
  aER    = (${[...Array(10)].map((_,i)=>'aR'+i).join('+')})*2.6
else
  aEM    = (zar(0)+zar(4)+zar(8)+zar(9))*.7
  aEL    = aEM+zar(7)+zar(6)+zar(5)
  aER    = aEM+zar(1)+zar(2)+zar(3)
endif
kfb    table 10, 201                  ; how long the room remembers
klate  table 11, 201                  ; how much
ktone  table 12, 201
kpre   table 13, 201                  ; after how many milliseconds it begins
apre   vdelay3 gaW, a(limit(kpre, .1, 190)), 200
aw1, aw2 reverbsc apre, delay(apre, .011), kfb, ktone
aL     dcblock gaL+(aEL+aw1*klate)*gkRoom*2
aR     dcblock gaR+(aER+aw2*klate)*gkRoom*2
       outs tanh(aL*gkVol)*.9, tanh(aR*gkVol)*.9
gaL    = 0
gaR    = 0
gaW    = 0
       zacl 0, 9
endin`;
