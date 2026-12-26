<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-scapes.csd: Scapes
; Unknown author. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gkpbrng   init      0                              ; Pitchbend, 0 to 24
gkcenttmp init      0                              ; Cents, -99 to 99
gksemi    init      -7                             ; Semitones, -7 to 7
gkport    init      0                              ; Portamento
gkscanshp init      0                              ; Scan option, 0 to 1
gkscanlvl init      0.75                           ; Scan level, 0 to 1
gkoscilwv init      0                              ; Oscillator waveform, 0 to 1
gkoscillvl init      0.75                          ; Oscillator level, 0 to 1
gkattack  init      0.001                          ; Envelope: Attack, 0.001 to 4
gkdecay   init      0.001                          ; Envelope: Decay, 0.001 to 4
gksustain init      1                              ; Envelope: Sustain, 0 to 1
gkrelease init      1.75                           ; Envelope: Release, 0.001 to 4
gkbpcf1   init      0.5                            ; Filter 1: Cutoff, 0.01 to 4
gkbpcf2   init      0.7                            ; Filter 2: Cutoff, 0.01 to 4
gkbpreso1 init      0.01                           ; Filter 1: Resonance, 0.01 to 2
gkbpreso2 init      0.01                           ; Filter 2: Resonance, 0.01 to 2
gkfiltpan1 init      0.5                           ; Filter 1: Pan, 0 to 1
gkfiltpan2 init      0.5                           ; Filter 2: Pan, 0 to 1
gkpreverb init      0.85                           ; Pre reverb, 0.001 to 0.99
gkpostverb init      0.85                          ; Post reverb, 0.001 to 0.99
gkmod1menu init      0                             ; Modulation 1: Menu, 0 to 5
gkmod1freq init      0                             ; Modulation 1: Frequency, 0 to 127
gkmod1atten init      0                            ; Modulation 1: Attenuation, 0 to 1
gkmod2menu init      0                             ; Modulation 2: Menu, 0 to 5
gkmod2freq init      0                             ; Modulation 2: Frequency, 0 to 127
gkmod2atten init      0                            ; Modulation 2: Attenuation, 0 to 1

          turnon    10
          turnon    100
          turnon    1000

giften100 ftgen     100, 0, 4096, 10, 1
gitfen1000 ftgen     1000, 0, 4096, 10, 1, .5, .33, .25, .2, .167, .142, .125, .11, .1

giften1   ftgen     1, 0, 128, 7, 0, 64, 1, 64, 0  ; initial condition
giften2   ftgen     2, 0, 128, -7, 1, 128, 1       ; masses
; giften3 ftgen  3, 0, 16384, -23, "cylinder-128,8" ;spring matrix
; giften3 ftgen  33, 0, 128, -23, "cylinder-128,8"  ;spring matrix
giften4   ftgen     4, 0, 128, -7, 0, 128, 2       ; centering force
giften5   ftgen     5, 0, 128, -7, 1, 128, 1       ; damping
giften6   ftgen     6, 0, 128, -7, -.0, 128, .0    ; initial velocity
giften7   ftgen     7, 0, 128, -5, .001, 128, 128  ; trajectory
giften77  ftgen     77, 0, 128, -5, .5, 64, 1, 64, .001 ; trajectory
          instr     1999                           ; the end
          event_i   "e", 0, 10
          endin

          instr     10

gkscanstif =         7
gkoscwvform =         100

          if(gkscanshp==0)then
gkscanstif =         7
gklimit   =         1
          elseif(gkscanshp==1)then
gkscanstif =         77
gklimit   =         2
          endif

          if(gkoscilwv==0)then
gkoscwvform =         100
          elseif(gkoscilwv==1)then
gkoscwvform =         1000
          endif

          endin

          instr     1000                           ; gk controls from max for the mod1 mod2 sections

          if(gkmod1menu==0)then
gkmod1scanlvl =         gkmod1atten
gkmod1osclvl =         0
gkmod1bpcf1 =         0
gkmod1bpcf2 =         0
gkmod1pan1 =         0
gkmod1pan2 =         0
          elseif(gkmod1menu==1)then
gkmod1scanlvl =         0
gkmod1osclvl =         gkmod1atten
gkmod1bpcf1 =         0
gkmod1bpcf2 =         0
gkmod1pan1 =         0
gkmod1pan2 =         0
          elseif(gkmod1menu==2)then
gkmod1scanlvl =         0
gkmod1osclvl =         0
gkmod1bpcf1 =         gkmod1atten
gkmod1bpcf2 =         0
gkmod1pan1 =         0
gkmod1pan2 =         0
          elseif(gkmod1menu==3)then
gkmod1scanlvl =         0
gkmod1osclvl =         0
gkmod1bpcf1 =         0
gkmod1bpcf2 =         gkmod1atten
gkmod1pan1 =         0
gkmod1pan2 =         0
          elseif(gkmod1menu==4)then
gkmod1scanlvl =         0
gkmod1osclvl =         0
gkmod1bpcf1 =         0
gkmod1bpcf2 =         0
gkmod1pan1 =         gkmod1atten
gkmod1pan2 =         0
          elseif(gkmod1menu==5)then
gkmod1scanlvl =         0
gkmod1osclvl =         0
gkmod1bpcf1 =         0
gkmod1bpcf2 =         0
gkmod1pan1 =         0
gkmod1pan2 =         gkmod1atten
          endif

          if(gkmod2menu==0)then
gkmod2scanlvl =         gkmod2atten
gkmod2osclvl =         0
gkmod2bpcf1 =         0
gkmod2bpcf2 =         0
gkmod2pan1 =         0
gkmod2pan2 =         0
          elseif(gkmod2menu==1)then
gkmod2scanlvl =         0
gkmod2osclvl =         gkmod2atten
gkmod2bpcf1 =         0
gkmod2bpcf2 =         0
gkmod2pan1 =         0
gkmod2pan2 =         0
          elseif(gkmod2menu==2)then
gkmod2scanlvl =         0
gkmod2osclvl =         0
gkmod2bpcf1 =         gkmod2atten
gkmod2bpcf2 =         0
gkmod2pan1 =         0
gkmod2pan2 =         0
          elseif(gkmod2menu==3)then
gkmod2scanlvl =         0
gkmod2osclvl =         0
gkmod2bpcf1 =         0
gkmod2bpcf2 =         gkmod2atten
gkmod2pan1 =         0
gkmod2pan2 =         0
          elseif(gkmod2menu==4)then
gkmod2scanlvl =         0
gkmod2osclvl =         0
gkmod2bpcf1 =         0
gkmod2bpcf2 =         0
gkmod2pan1 =         gkmod2atten
gkmod2pan2 =         0
          elseif(gkmod2menu==5)then
gkmod2scanlvl =         0
gkmod2osclvl =         0
gkmod2bpcf1 =         0
gkmod2bpcf2 =         0
gkmod2pan1 =         0
gkmod2pan2 =         gkmod2atten
          endif

          endin

gkoscwvform init      1000
gkscanstif init      7

          instr     1                              ; SCAPE

kmod1     lfo       1, gkmod1freq
kmod2     gaussi    1, 1, gkmod2freq
kmod2     port      kmod2, .1

; Master

kbend     init      0
kcenttmp  =         gkcenttmp
kcent     =         kcenttmp * 0.01
ksemi     =         gksemi
imidinn   =         p4
kmidinn   port      imidinn, i(gkport)
kfrq1     =         cpsmidinn(imidinn + ksemi + kcent + kbend)
; kfrq1  port  kfrq1, i(gkport)
iamp      =         .16*p5/127

; Generators

aosc      oscili    iamp*gkoscillvl*(1+(gkmod1osclvl*kmod1))*(1+(gkmod2osclvl*kmod2)), kfrq1, i(gkoscwvform)

kamp      =         iamp*gkscanlvl*(1+(gkmod1scanlvl*kmod1))*(1+(gkmod2scanlvl*kmod2))
kpch      =         kfrq1
ipos      =         1
imass     =         2
istiff    =         i(gkscanstif)
idamp     =         5
ivel      =         6

ascan     scantable kamp, kpch, ipos, imass, istiff, idamp, ivel
ascan     dcblock   ascan
ascan     =         (ascan/max(gklimit, .001))

kadsr1    madsr     i(gkattack), i(gkdecay), i(gksustain), i(gkrelease)
amix      =         (aosc+ascan)*kadsr1

; Filterings

kfreq     =         600*gkbpcf1*(1+gkmod1bpcf1*kmod1)*(1+gkmod2bpcf1*kmod2)
kband     =         400*(1-gkbpreso1)
afilt     butterbp  amix, limit(kfreq, 1, sr*.45), max(kband, .1)

afL, afR  pan2      afilt, gkfiltpan1*(1+gkmod1pan1*kmod1)*(1+gkmod2pan1*kmod2)

kfreq2    =         2500*gkbpcf2*(1+gkmod1bpcf2*kmod1)*(1+gkmod2bpcf2*kmod2)
kband2    =         400*(1-gkbpreso2)
afilt2    butterbp  amix, limit(kfreq2, 1, sr*.45), max(kband2, .1)

af2L, af2R pan2      afilt2, gkfiltpan2*(1+gkmod1pan2*kmod1)*(1+gkmod2pan2*kmod2)

kgain     =         1

aL        =         (afL+af2L)*kgain
aR        =         (afR+af2R)*kgain

; Reverberation / Control

aoutL, aoutR reverbsc  aL, aR, gkpreverb, 10000    ; Pre adsr Verb

aoutL     butterhp  aoutL, 70
aoutR     butterhp  aoutR, 70

kadsr2    madsr     i(gkattack)*.6, i(gkdecay)*1.1, i(gksustain), i(gkrelease)*1.5

aoutL     =         aoutL*kadsr2
aoutR     =         aoutR*kadsr2

aleft, aright reverbsc  aoutL, aoutR, gkpostverb, 16000 ; Post adsr Verb

; aleft  balance  aleft, aL
; aright balance aright, aR
          outs      aleft*3, aright*3

          endin

          instr     100                            ; Voice Stealer

kinstr    init      1
kactive   active    kinstr
          if kactive > 32 then
          turnoff2  kinstr, 1, 0
          endif
          endin
</CsInstruments>
<CsScore>
i 1999 0 10  ; stops after 10 seconds
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
