<CsoundSynthesizer>
; Between the world and the dream
; Made with The Soundwalk, Dr.B's Csound Instrument Library
; The Harbor at Dawn, 96 x 64 meters. You walk, and the sounds stay where they are.
; 0: The sea, 48 meters from the left, 56 from the top
; 1: The sea, 10 meters from the left, 58 from the top
; 2: Seagulls, 70 meters from the left, 40 from the top
; 3: A ship with its engine running, 80 meters from the left, 52 from the top
; 4: Ropes that beat against the masts, 35 meters from the left, 55 from the top
; 5: A foghorn, 94 meters from the left, 60 from the top
; 6: The church bell, 18 meters from the left, 7 from the top
; 7: A piano behind a window, 45 meters from the left, 25 from the top
; 8: Pigeons, 55 meters from the left, 24 from the top
; 9: A workshop, and a hammer, 84 meters from the left, 20 from the top
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 64
nchnls = 2
0dbfs  = 1

gkRoom init 0.5
gkVol  init 1
gaL    init 0
gaR    init 0

gkRain init 0
gkWind init 0.2
gkFeet init 0.3
gkLx init 48
gkLy init 32
gkLh init 0
gkDream init 0
gaPt[]  init 13                      ; one signal for every sound on the map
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

instr 11                             ; The sea
seed   p4*17+3
k1     = .5+.5*poscil:k(1, 1/8.3, -1, .7)
k2     = .5+.5*poscil:k(1, 1/11.1, -1, .2)
an     pinker
asig   = butterlp(an, 350+3400*k1^3)*(.1+.9*k1^3)+butterbp(an, 1100+1500*k2, 1600)*k2^4*.9
asig   = asig*1.5
gaPt[p4] = gaPt[p4]+asig*0.5
endin

instr 12                             ; Seagulls
seed   p4*17+3
kage, kch Age 1.4, 5.5, .3
kph    = frac(kage*(2.6+1.5*kch))
kon    = (kage < .5+1.5*kch ? 1 : 0)
kf     = (760+500*kch)*(1+.75*sin(3.14159*sqrt(kph)))
as     vco2 .5, portk(kf, .008, 900)
asig   = butterbp(as, 2100, 1400)*1.6+butterbp(as, 3600, 900)*.7
asig   = asig*portk(kon*sin(3.14159*kph)*(kph > .82 ? 0 : 1), .012)*.9
gaPt[p4] = gaPt[p4]+asig*0.5
endin

instr 13                             ; A ship with its engine running
seed   p4*17+3
ae     mpulse 1, 1/6.4
asig   = mode(ae, 74, 7)*1.1+mode(ae, 131, 9)*.6+mode(ae, 410, 9)*.22
asig   = asig+butterlp(pinker(), 260)*(.5+.3*poscil:k(1, 6.4))*.8+poscil:a(.05, 312)*(.6+.4*poscil:k(1, .7))
gaPt[p4] = gaPt[p4]+asig*0.5
endin

instr 14                             ; Ropes that beat against the masts
seed   p4*17+3
kage, kch Age .22, 1.5, .1
ae     diff a(kage == 0 ? .5+.5*kch : 0)
asig   = mode(ae, 1830+340*int(kch*3), 90)+mode(ae, 3210, 110)*.5+mode(ae, 5270, 100)*.3
asig   = asig*2.2
gaPt[p4] = gaPt[p4]+asig*2.75
endin

instr 15                             ; A foghorn
seed   p4*17+3
kage, kch Age 13, 19, 1.5
as     vco2 .5, 92
a2     vco2 .4, 116.5
asig   butterlp as+a2, 620
asig   = asig*portk((kage < 3.2 ? 1 : 0), .16)*.9
gaPt[p4] = gaPt[p4]+asig*0.5
endin

instr 16                             ; The church bell
seed   p4*17+3
kage, kch Age 3.1, 3.3, .2
ae     diff a(kage == 0 ? .9+.1*kch : 0)
asig   = mode(ae, 110, 700)*.5+mode(ae, 220, 800)*.8+mode(ae, 262, 700)*.7+mode(ae, 331, 500)*.4+mode(ae, 441, 700)*.6+mode(ae, 663, 500)*.3+mode(ae, 1180, 500)*.16
asig   = asig*1.1
gaPt[p4] = gaPt[p4]+asig*0.4
endin

instr 20                             ; Pigeons
seed   p4*17+3
kage, kch Age 1.6, 4.6, .4
kon    = (kage < .9+.7*kch ? 1 : 0)
kf     = 330+60*kch+45*sin(kage*5.5)
asig   poscil .7, kf
asig   = (asig+poscil:a(.15, kf*2))*portk(kon*(.35+.65*abs(sin(kage*38))), .008)*.9
gaPt[p4] = gaPt[p4]+asig*0.5
endin

instr 30                             ; A workshop, and a hammer
seed   p4*17+3
kph    = phasor:k(1/4.8)*8
kn     = int(kph)
kon    = (kn == 0 || kn == 1 || kn == 2 || kn == 4 || kn == 5 ? 1 : 0)
ae     diff a(changed2:k(kn)*kon*(kn == 0 || kn == 4 ? 1 : .6))
asig   = mode(ae, 1270, 130)+mode(ae, 2740, 190)*.7+mode(ae, 4130, 170)*.4+mode(ae, 330, 12)*.8
asig   = asig*1.7
gaPt[p4] = gaPt[p4]+asig*1
endin

instr 33                             ; A piano behind a window
seed   p4*17+3
kn     = int(phasor:k(1/14.4)*32)
kt     changed2 kn
kk     table kn, 211
ae     diff a(kt*(kk > 0 ? 1 : 0))
kf     = cpsmidinn(samphold:k(kk, kt*kk))
a1     = reson(ae, kf, 1.1, 0)*.0018+reson(ae, kf*2.003, 2, 0)*.0014+reson(ae, kf*3.01, 3, 0)*.0008
asig   butterlp a1*7, 1500
asig   = asig+butterbp(pinker(), 1500, 900)*.012
gaPt[p4] = gaPt[p4]+asig*0.8
endin

instr 1                              ; you. p4: where on the way, in seconds, p5: how long the way is, p6: 1 = led by hand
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

instr 80                             ; what you hear of it, from where you stand. p4: which one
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
; 3. two ears: the sound comes to the far one a little later and darker
al     vdelay3 asig, a(.34+.33*ksid), 5
ar     vdelay3 asig, a(.34-.33*ksid), 5
al     tone al, 15000*(1-limit(ksid, 0, 1)*.84)+400
ar     tone ar, 15000*(1-limit(-ksid, 0, 1)*.84)+400
gaL    = gaL+al*sqrt(.5-.4*ksid)*1.25
gaR    = gaR+ar*sqrt(.5+.4*ksid)*1.25
gaW    = gaW+asig*kwet*1.3
endin

instr 90                             ; the air around it all. In the dream, it does not forget
kfb    = .72+.245*gkD
aw1, aw2 reverbsc gaW, delay(gaW, .013), kfb, 5200-1200*gkD
aL     dcblock gaL+aw1*gkRoom*1.5
aR     dcblock gaR+aw2*gkRoom*1.5
       outs tanh(aL*gkVol*1.5)*.9, tanh(aR*gkVol*1.5)*.9
gaL    = 0
gaR    = 0
gaW    = 0
endin
</CsInstruments>
<CsScore>
; ---- the way: x, y, and where you look, 256 times
f 200 0 -768 -2 40 36 69.44 40.1 35.96 69.44 40.2 35.92 69.44 40.3 35.89 69.44 40.4 35.85 69.44 40.5 35.81 69.44 40.6 35.77 69.44 40.71 35.74 69.44 40.81 35.7 69.44 40.91 35.66 69.44 41.01 35.62 69.44 41.11 35.58 69.44 41.21 35.55 69.44 41.31 35.51 69.44 41.41 35.47 69.44 41.51 35.43 69.44 41.61 35.4 69.44 41.71 35.36 69.44 41.81 35.32 69.44 41.92 35.28 69.44 42.02 35.24 69.44 42.12 35.21 69.44 42.22 35.17 69.44 42.32 35.13 69.44 42.42 35.09 69.44 42.52 35.05 69.44 42.62 35.02 69.44 42.72 34.98 69.44 42.82 34.94 69.44 42.92 34.9 69.44 43.02 34.87 69.44 43.12 34.83 69.44 43.23 34.79 69.44 43.33 34.75 69.44 43.43 34.71 69.44 43.53 34.68 69.44 43.63 34.64 69.44 43.73 34.6 69.44 43.83 34.56 69.44 43.93 34.53 69.44 44.03 34.49 69.44 44.13 34.45 69.44 44.23 34.41 69.44 44.33 34.37 69.44 44.44 34.34 69.44 44.54 34.3 69.75 44.64 34.26 70.53 44.74 34.22 71.57 44.84 34.19 72.75 44.94 34.15 74.02 45.04 34.12 75.33 45.15 34.1 76.66 45.25 34.08 78 45.36 34.06 79.14 45.47 34.05 79.77 45.57 34.03 80.12 45.68 34.01 80.31 45.79 33.99 80.41 45.89 33.98 80.47 46 33.96 80.5 46.1 33.94 80.52 46.21 33.92 80.53 46.32 33.91 80.53 46.42 33.89 80.53 46.53 33.87 80.54 46.64 33.85 80.54 46.74 33.83 80.7 46.85 33.82 81.31 46.95 33.8 82.17 47.06 33.78 83.16 47.17 33.76 84.23 47.27 33.75 85.34 47.38 33.75 86.48 47.49 33.75 87.62 47.6 33.75 88.69 47.7 33.75 89.28 47.81 33.75 89.6 47.92 33.75 89.78 48.03 33.75 89.88 48.13 33.75 89.93 48.24 33.75 89.96 48.35 33.75 89.98 48.46 33.75 89.99 48.56 33.75 89.99 48.67 33.75 90 48.78 33.75 90 48.89 33.75 90 49 33.75 90 49.1 33.75 90 49.21 33.75 90.04 49.32 33.75 90.49 49.43 33.75 91.16 49.53 33.75 91.96 49.64 33.75 92.83 49.75 33.75 93.74 49.86 33.76 94.67 49.96 33.78 95.6 50.07 33.79 96.55 50.18 33.81 97.1 50.28 33.82 97.4 50.39 33.84 97.56 50.5 33.85 97.65 50.6 33.87 97.7 50.71 33.88 97.73 50.82 33.9 97.75 50.92 33.91 97.75 51.03 33.92 97.76 51.14 33.94 97.76 51.24 33.95 97.76 51.35 33.97 97.76 51.46 33.98 97.76 51.56 34 97.76 51.67 34.01 97.77 51.78 34.03 97.77 51.88 34.04 97.77 51.99 34.06 97.87 52.1 34.07 98.28 52.2 34.08 98.85 52.31 34.1 99.51 52.42 34.11 100.21 52.52 34.13 100.95 52.63 34.16 101.7 52.73 34.18 102.46 52.84 34.21 103.17 52.94 34.23 103.56 53.04 34.26 103.77 53.15 34.29 103.89 53.25 34.31 103.96 53.36 34.34 103.99 53.46 34.37 104.01 53.57 34.39 104.02 53.67 34.42 104.03 53.78 34.44 104.03 53.88 34.47 104.03 53.98 34.5 104.04 54.09 34.52 104.04 54.19 34.55 104.04 54.3 34.57 104.04 54.4 34.6 104.04 54.51 34.63 104.04 54.61 34.65 104.04 54.72 34.68 104.04 54.82 34.71 104.04 54.92 34.73 104.04 55.03 34.76 104.25 55.13 34.78 104.72 55.24 34.81 105.34 55.34 34.84 106.05 55.45 34.86 106.79 55.55 34.89 107.56 55.65 34.93 108.35 55.75 34.97 109.14 55.85 35.01 109.77 55.95 35.04 110.13 56.05 35.08 110.32 56.15 35.12 110.43 56.25 35.16 110.48 56.36 35.2 110.52 56.46 35.23 110.53 56.56 35.27 110.54 56.66 35.31 110.55 56.76 35.35 110.55 56.86 35.38 110.55 56.96 35.42 110.55 57.06 35.46 110.56 57.16 35.5 110.56 57.26 35.54 110.56 57.36 35.57 110.56 57.46 35.61 110.56 57.57 35.65 110.94 57.67 35.69 111.63 57.77 35.73 112.5 57.87 35.76 113.47 57.97 35.8 114.48 58.06 35.85 115.53 58.16 35.9 116.59 58.25 35.95 117.65 58.35 36.01 118.42 58.44 36.06 118.84 58.53 36.11 119.07 58.63 36.17 119.2 58.72 36.22 119.27 58.82 36.27 119.31 58.91 36.32 119.33 59 36.38 119.34 59.1 36.43 119.35 59.19 36.48 119.35 59.28 36.54 119.36 59.38 36.59 119.36 59.47 36.64 119.36 59.57 36.69 119.67 59.66 36.75 120.49 59.75 36.8 121.59 59.85 36.85 122.85 59.94 36.9 124.2 60.03 36.96 125.59 60.11 37.04 127.02 60.19 37.11 128.45 60.27 37.18 129.68 60.35 37.25 130.36 60.44 37.32 130.73 60.52 37.39 130.94 60.6 37.46 131.05 60.68 37.53 131.11 60.76 37.6 131.14 60.84 37.67 131.16 60.92 37.74 131.17 61 37.81 131.18 61.08 37.89 131.18 61.16 37.96 131.98 61.25 38.03 133.25 61.33 38.1 134.79 61.41 38.17 136.47 61.49 38.24 138.24 61.55 38.33 140.04 61.61 38.42 141.87 61.67 38.51 143.71 61.73 38.6 144.88 61.79 38.69 145.52 61.85 38.78 145.88 61.91 38.86 146.07 61.97 38.95 146.18 62.03 39.04 146.24 62.09 39.13 146.27 62.15 39.22 146.29 62.21 39.31 146.3 62.27 39.4 146.3 62.33 39.49 146.31 62.39 39.58 146.31 62.45 39.67 146.31 62.51 39.76 146.31 62.57 39.85 146.31 62.63 39.94 146.31 62.69 40.03 146.31 62.75 40.12 146.31 62.81 40.21 146.31 62.87 40.3 146.31 62.93 40.39 146.31 62.98 40.48 146.31 63.04 40.57 146.31 63.1 40.66 146.31 63.16 40.75 146.31 63.22 40.84 146.31 63.28 40.93 146.31 63.34 41.01 146.31 63.4 41.1 146.31 63.46 41.19 146.31 63.52 41.28 146.31 63.58 41.37 146.31 63.64 41.46 146.31 63.7 41.55 146.31 63.76 41.64 146.31 63.82 41.73 146.31 63.88 41.82 146.31 63.94 41.91 146.31 64 42 146.31
; ---- from the world (0) to the dream (1)
f 201 0 -65 -2 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72 0.72
; ---- the sounds: x, y, how loud, how far they carry
f 202 0 -64 -2 48 56 1 16 10 58 1 16 70 40 1 22 80 52 1 14 35 55 1 10 94 60 1 60 18 7 1 48 45 25 1 11 55 24 1 7 84 20 1 20 0 0 0 10 0 0 0 10 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
; ---- the ground: 0 stone, 1 wood, 2 gravel, 3 leaves, 4 water
f 203 0 -384 -2 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 4 4 4 4 4 4 4 1 4 4 4 4 4 4 4 1 1 4 4 4 4 4 4 4 4 4 4 4 4 4 4 1 4 4 4 4 4 4 4 1 1 4 4 4 4 4 4 4 4 4 4 4 4 4 4 1 4 4 4 4 4 4 4 1 1 4 4 4 4 4 4 4 4 4 4 4 4 4 4 1 4 4 4 4 4 4 4 1 1 4 4 4 4 4 4 4 4 4 4 4 4 4 4 1 4 4 4 4 4 4 4 1 1 4 4 4 4 4 4 4

i 1 0 13 0 12 0
i 2 0 13
i 3 0 13

; ---- 1: The sea
i 11 0 13 0
i 80 0 13 0
; ---- 2: The sea
i 11 0 13 1
i 80 0 13 1
; ---- 3: Seagulls
i 12 0 13 2
i 80 0 13 2
; ---- 4: A ship with its engine running
i 13 0 13 3
i 80 0 13 3
; ---- 5: Ropes that beat against the masts
i 14 0 13 4
i 80 0 13 4
; ---- 6: A foghorn
i 15 0 13 5
i 80 0 13 5
; ---- 7: The church bell
i 16 0 13 6
i 80 0 13 6
; ---- 8: A piano behind a window
i 33 0 13 7
i 80 0 13 7
; ---- 9: Pigeons
i 20 0 13 8
i 80 0 13 8
; ---- 10: A workshop, and a hammer
i 30 0 13 9
i 80 0 13 9

i 90 0 18
e
</CsScore>
</CsoundSynthesizer>
