<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-beatsketch.csd: Beat Sketch
; Unknown author. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gkkpan    init      0     ; Kick: Pan, -1 to 1
gkspan    init      0     ; Snare: Pan, -1 to 1
gkhpan    init      0     ; Hat: Pan, -1 to 1
gktpan    init      0     ; Tone: Pan, -1 to 1
gkkpitch_ init      1     ; Kick: Pitch, 0.1 to 3
gkkpitch  init      1
gkkattack_ init      1    ; Kick: Attack, 0.1 to 5
gkkattack init      1
gkklength_ init      1    ; Kick: Length, 0.5 to 3
gkklength init      1
gkspitch_ init      1     ; Snare: Pitch, 0.1 to 15
gkspitch  init      1
gkslength_ init      1    ; Snare: Length, 0.1 to 3
gkslength init      1
gksfilter_ init      1    ; Snare: Filter, 0.25 to 4
gksfilter init      1
gkhpitch_ init      1     ; Hat: Pitch, 0.1 to 5
gkhpitch  init      1
gkhattack_ init      1    ; Hat: Attack, 0.5 to 5
gkhattack init      1
gkhlength init      1     ; Hat: Length, 0.1 to 25
gktpitch_ init      1     ; Tone: Pitch, 0.1 to 5
gktpitch  init      1
gktattack_ init      1    ; Tone: Attack, 0.5 to 5
gktattack init      1
gktlength_ init      1    ; Tone: Length, 0.1 to 5
gktlength init      1
gkkdist   init      0     ; Kick: Distortion
gksdist   init      0     ; Snare: Distortion
gkhdist   init      0     ; Hat: Distortion
gktdist   init      0     ; Tone: Distortion
gkklevel  init      0.75  ; Kick: Level, 0.001 to 1
gkslevel  init      0.75  ; Snare: Level, 0 to 1
gkhlevel  init      0.75  ; Hat: Level, 0 to 1
gktlevel  init      0.75  ; Tone: Level, 0 to 1

          seed      0

          turnon    10

giften    ftgen     1, 0, 4096, 10, 1
          instr     1999  ; the end
          event_i   "e", 0, 11
          endin

          instr     10

kr1amount init      0     ; Kick: Random attenuation, 0 to 1
kr2amount init      0     ; Snare: Random attenuation, 0 to 1
kr3amount init      0     ; Hat: Random attenuation, 0 to 1
kr4amount init      0     ; Tone: Random attenuation, 0 to 1

kfreq     init      0     ; Random frequency, 0 to 400

krand1    gaussi    10, 1, kfreq
krand2    gaussi    100, .5, kfreq
krand3    gaussi    500, .11, kfreq

gkkpitch  =         gkkpitch_*(1+(krand1*kr1amount))
gkkattack =         gkkattack_*(1+(krand2*kr1amount))
gkklength =         gkklength_*(1+(krand3*kr1amount))

gkspitch  =         gkspitch_*(1+(krand1*kr2amount))
gkslength =         gkslength_*(1+(krand2*kr2amount))
gksfilter =         gksfilter_*(1+(krand3*kr2amount))

gkhpitch  =         gkhpitch_*(1+(krand1*kr3amount))
gkhattack =         gkhattack_*(1+(krand2*kr3amount))
gkhattack =         gkhattack*(1+(krand3*kr3amount))

gktpitch  =         gktpitch_*(1+(krand1*kr4amount))
gktattack =         gktattack_*(1+(krand2*kr4amount))
gktlength =         gktlength_*(1+(krand3*kr4amount))

          endin

          instr     1

; Beat Sketch

imidinn   =         p4
iamp      =         1*p5/127

kkplay    =         iamp
ksplay    =         iamp
khplay    =         iamp
ktplay    =         iamp

          if(imidinn!=60)then
kkplay    =         0
          endif
          if(imidinn!=62)then
ksplay    =         0
          endif
          if(imidinn!=64)then
khplay    =         0
          endif
          if(imidinn!=65)then
ktplay    =         0
          endif

; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;; KICK

kkenv     madsr     .02*max:i(i(gkkattack), 0.0001), .2*max:i(i(gkklength), 0.0001), .001, .1
kkamp     =         12000*kkenv*kkplay
asub      oscili    kkamp, 50*gkkpitch, 1

kkenv2    madsr     .001*max:i(i(gkkattack), 0.0001), .015*max:i(i(gkklength), 0.0001), .01, 0.001
kkamp2    =         7000*kkenv*kkplay
kkcps     =         208*kkenv2*gkkpitch
ikmode    =         12
kkpw      =         .5
kkphs     =         0
iknyx     =         .32
atoned    vco2      kkamp2, kkcps, ikmode, kkpw, kkphs, iknyx

kkenv3    madsr     .1*max:i(i(gkkattack), 0.0001), .2*max:i(i(gkklength), 0.0001), 0.001, 0.1
kkamp3    =         200*kkenv3*kkplay
kkfmod    oscil     1, 82, 1
kkcps2    =         kkfmod*200*(1+(kkfmod*kkenv3))*gkkpitch
aresonate oscili    kkamp3, kkcps2, 1

kkenv4    madsr     .0001*max:i(i(gkkattack), 0.0001), .01*max:i(i(gkklength), 0.0001), 0.001, 0.001
kkrange   =         5000*kkenv4
kkampgaus =         1*kkenv4*kkplay
kkcpsgaus =         5000*kkenv4
aattack   gaussi    kkrange, kkampgaus, kkcpsgaus

akmix_    =         (asub+atoned+aattack+aresonate)

akmix     =         akmix_*gkklevel

; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;; SNARE

ksenv     madsr     .00001, .15*max:i(i(gkslength), 0.0001), 0, 0.1*max:i(i(gkslength), 0.0001)
ksamp     =         5000*ksenv*ksplay
afract    fractalnoise ksamp, 0
ksampw    =         9000*ksenv*ksplay
awhite    noise     ksampw, .012*gkspitch
anoise    =         afract+awhite

ksenv2    madsr     .0001, .02*max:i(i(gkslength), 0.0001), 0, .1*max:i(i(gkslength), 0.0001)
ksfmod    oscil     .5, 309, 1
ksamp2    =         3000*ksenv2*ksplay
kscps     =         700*(.1*ksfmod)*gkspitch
atoned    oscili    ksamp2, kscps, 1

ksenv3    madsr     .0001, .05*max:i(i(gkslength), 0.0001), 0, .02*max:i(i(gkslength), 0.0001)
ksfmod2   oscil     1, 510, 1
ksamp3    =         10000*ksenv3*ksplay
kscps2    =         1200*(.1*ksfmod2)*gkspitch
atoned2   oscili    ksamp3, kscps2, 1

asmix_    =         (anoise+atoned+atoned2)*3

asfilt    butterbp  asmix_, 1500*gksfilter, 1000

asmix     =         asfilt*gkslevel

; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;; HATS

ihamp     =         6000*i(khplay)
ihdamp    =         .4    ; damp for accents / open
acrunch   crunch    (ihamp/32768), .001, 20, ihdamp, .000001

acrunch   =         acrunch*32768

khenv     madsr     .01*max:i(i(gkhattack), 0.0001), .01*max:i(i(gkhlength), 0.0001), 0, 0.001 ; sustain for openness / attack
khamp     =         8000*khenv*khplay
ahnoise   noise     khamp, .001*gkhpitch

ahmix_    =         acrunch+ahnoise

khmenv    madsr     .01*max:i(i(gkhattack), 0.0001), 1*max:i(i(gkhlength), 0.0001), 0, 0.1

ahfilt    butterbp  ahmix_*khmenv, 6000*gkhpitch, 1000

ahmix     =         ahfilt*gkhlevel

; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;; TONES

ktenv     madsr     .001*max:i(i(gktattack), 0.0001), .2*max:i(i(gktlength), 0.0001), 0, 0.2*max:i(i(gktlength), 0.0001)
ktenv2    madsr     .01*max:i(i(gktattack), 0.0001), .8*max:i(i(gktlength), 0.0001), 0, 0.5*max:i(i(gktlength), 0.0001)

ktamp     =         8000*ktenv*ktplay
ktcps     =         200*ktenv2*gktpitch
atosc     oscili    ktamp, ktcps, 1

ktosc     downsamp  atosc

ktamp2    =         6000*ktenv*ktplay
ktcps2    =         ktcps*(1+(ktosc*.0001))
itmode    =         12
ktpw      =         .5
ktphs     =         0
itnyx     =         .35
atvco     vco2      ktamp2, ktcps2, itmode, ktpw, ktphs, itnyx

atdam     dam       atosc, .3, .3, .3, .1, .001
atdam2    dam       atvco, .3, .3, .3, .1, .001

atout     =         ((atdam+atdam2)/2)

atmix     =         atout*gktlevel

; atleft =  atdam+(atdam2*.2)
; atleft =  atleft*gktlevel
; atright =  atdam2+(atdam*.2)
; atright =  atright*gktlevel

; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;; MIXER

amixerL   =         ((akmix/(1.001+gkkpan))+(asmix/(1.001+gkspan))+(ahmix/(1.001+gkhpan))+(atmix/(1.001+gktpan)))*2
amixerR   =         ((akmix*(1.001+gkkpan))+(asmix*(1.001+gkspan))+(ahmix*(1.001+gkhpan))+(atmix*(1.001+gktpan)))*2

amixerL   clip      amixerL, 2, 30000
amixerR   clip      amixerR, 2, 30000
          outs      amixerL/32768, amixerR/32768

          endin
</CsInstruments>
<CsScore>
i 1999 0 11  ; stops after 11 seconds
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
