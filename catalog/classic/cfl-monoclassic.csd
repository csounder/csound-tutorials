<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-monoclassic.csd: Mono Classic
; Unknown author. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gkmod1freq_ init      5                   ; Modulator: Modulation 1 frequency, 0 to 400
gkmod1freq init      5
gkmod1wf  init      0                     ; Modulator: Modulation 1 waveform, 0 to 1
gkmod1menu1 init      0                   ; Modulator: Modulation 1 menu 1, 0 to 3
gkmod1menu1atten_ init      0             ; Modulator: Modulation 1 menu 1 attenuation, 0 to 1
gkmod1menu1atten init      0
gkmod1menu2 init      0                   ; Modulator: Modulation 1 menu 2, 0 to 2
gkmod1menu2atten_ init      0             ; Modulator: Modulation 1 menu 2 attenuation, 0 to 1
gkmod1menu2atten init      0
gkmod1menu3 init      0                   ; Modulator: Modulation 1 menu 3, 0 to 4
gkmod1menu3atten_ init      0             ; Modulator: Modulation 1 menu 3 attenuation, 0 to 1
gkmod1menu3atten init      0
gkmod2freq_ init      0.4                 ; Modulator: Modulation 2 frequency, 0 to 400
gkmod2freq init      0.4
gkmod2wf  init      0                     ; Modulator: Modulation 2 waveform, 0 to 1
gkmod2menu1 init      0                   ; Modulator: Modulation 2 menu 1, 0 to 2
gkmod2menu1atten_ init      0             ; Modulator: Modulation 2 menu 1 attenuation, 0 to 1
gkmod2menu1atten init      0
gkmod2menu2 init      0                   ; Modulator: Modulation 2 menu 2, 0 to 2
gkmod2menu2atten_ init      0             ; Modulator: Modulation 2 menu 2 attenuation, 0 to 1
gkmod2menu2atten init      0
gkmod2menu3 init      0                   ; Modulator: Modulation 2 menu 3, 0 to 4
gkmod2menu3atten_ init      0             ; Modulator: Modulation 2 menu 3 attenuation, 0 to 1
gkmod2menu3atten init      0
gkpbrng   init      0                     ; Pitchbend, 0 to 24
gkcenttmp init      0                     ; Cents, -99 to 99
gksemi    init      0                     ; Semitones, -7 to 7
gkwvsl1   init      0                     ; Oscillator 1: Waveform, 0 to 1
gkcrs1    init      1                     ; Oscillator 1: Coarse, 1 to 4
gkpwm_    init      0.5                   ; Oscillator 1: PWM, 0.05 to 0.95
gkpwm     init      0.5
gkwvsl2   init      0                     ; Oscillator 2: Waveform, 0 to 2
gkcrs2    init      1                     ; Oscillator 2: Coarse, 1 to 4
gkfine_   init      0                     ; Oscillator 2: Fine, -0.99 to 0.99
gkfine    init      0
gkosc1lvl_ init      0.75                 ; Oscillator 1: Level, 0 to 1
gkosc1lvl init      0.75
gkosc2lv1_ init      0.75                 ; Oscillator 2: Level, 0 to 1
gkosc2lv1 init      0.75
gknoiselvl_ init      0                   ; Noise level, 0 to 1
gknoiselvl init      0
gkatt     init      0.005                 ; Amplitude: Attack, 0.001 to 5
gkdec     init      0.001                 ; Amplitude: Decay, 0.001 to 5
gksus     init      1                     ; Amplitude: Sustain, 0.001 to 1
gkrel     init      0.2                   ; Amplitude: Release, 0.001 to 5
gkfatt    init      0.05                  ; Filter: Attack, 0.001 to 5
gkfdec    init      0.3                   ; Filter: Decay, 0.001 to 5
gkfsus    init      0.5                   ; Filter: Sustain, 0.001 to 1
gkfrel    init      0.2                   ; Filter: Release, 0.001 to 5
gkbp1cf_  init      500                   ; Filter: Filter 1 cutoff, 25 to 200
gkbp1cf   init      500
gkbp2cf_  init      1500                  ; Filter: Filter 2 cutoff, 400 to 1200
gkbp2cf   init      1500
gkbp1res_ init      4                     ; Filter: Filter 1 resonance, 1 to 50
gkbp1res  init      4
gkbp2res_ init      4                     ; Filter: Filter 2 resonance, 1 to 20
gkbp2res  init      4
gkmcf_    init      1                     ; Master filter cutoff, 0.001 to 15
gkmcf     init      1

          turnon    10
          turnon    100
          turnon    1000

gisine    ftgen     1, 0, 4096, 10, 1
          instr     1999                  ; the end
          event_i   "e", 0, 8
          endin

          instr     1000                  ; Modulation gks

; mod 1 ******************************************************************************* CONTROL

gkmod1freq port      gkmod1freq_, .01

          if(gkmod1wf==0) then
gkmod1sine =         1                    ; chooses sine waveform mod 1
gkmod1noise =         0
          elseif(gkmod1wf==1) then
gkmod1sine =         0
gkmod1noise =         1                   ; chooses noise generator mod 1
          endif

; 1menu 1  FREQUENCY MOD CONTROL
gkmod1menu1atten port      gkmod1menu1atten_, .01

          if(gkmod1menu1==0) then
gkmod2mod1 =         gkmod1menu1atten     ; modulates freq of mod2
gkosc1mod1 =         0
gkosc2mod1 =         0
gkosc1pwmmod1 =         0
          elseif(gkmod1menu1==1) then
gkosc1mod1 =         gkmod1menu1atten     ; modulates freq of osc1
gkmod2mod1 =         0
gkosc2mod1 =         0
gkosc1pwmmod1 =         0
          elseif(gkmod1menu1==2) then
gkosc2mod1 =         gkmod1menu1atten     ; modulates freq of osc2
gkmod2mod1 =         0
gkosc1mod1 =         0
gkosc1pwmmod1 =         0
          elseif(gkmod1menu1==3) then
gkosc1pwmmod1 =         gkmod1menu1atten  ; modulates pwm of osc1
gkmod2mod1 =         0
gkosc1mod1 =         0
gkosc2mod1 =         0
          endif

; 1menu 2  AMPLITUDE MOD CONTROL
gkmod1menu2atten port      gkmod1menu2atten_, .01

          if(gkmod1menu2==0) then
gkosc1ampmod1 =         gkmod1menu2atten  ; modulates amp of osc1
gkosc2ampmod1 =         0
gknoiseampmod1 =         0
          elseif(gkmod1menu2==1) then
gkosc2ampmod1 =         gkmod1menu2atten  ; modulates amp of osc2
gknoiseampmod1 =         0
gkosc1ampmod1 =         0
          elseif(gkmod1menu2==2) then
gknoiseampmod1 =         gkmod1menu2atten ; modulates amp of noise
gkosc1ampmod1 =         0
gkosc2ampmod1 =         0
          endif

; 1menu 3 FILTER MOD  CONTROL
gkmod1menu3atten port      gkmod1menu3atten_, .01

          if(gkmod1menu3==0) then
gkbpcf1mod1 =         gkmod1menu3atten    ; modulates cf of bp1
gkbpcf2mod1 =         0
gkbpreso1mod1 =         0
gkbpreso2mod1 =         0
gkmcfmod1 =         0
          elseif(gkmod1menu3==1) then
gkbpcf2mod1 =         gkmod1menu3atten    ; modulates cf of bp2
gkbpcf1mod1 =         0
gkbpreso1mod1 =         0
gkbpreso2mod1 =         0
gkmcfmod1 =         0
          elseif(gkmod1menu3==2) then
gkbpreso1mod1 =         gkmod1menu3atten  ; modulates reso of bp1
gkbpcf1mod1 =         0
gkbpcf2mod1 =         0
gkbpreso2mod1 =         0
gkmcfmod1 =         0
          elseif(gkmod1menu3==3) then
gkbpreso2mod1 =         gkmod1menu3atten  ; modulates reso of bp2
gkbpcf1mod1 =         0
gkbpcf2mod1 =         0
gkbpreso1mod1 =         0
gkmcfmod1 =         0
          elseif(gkmod1menu3==4) then
gkmcfmod1 =         gkmod1menu3atten      ; modulates master cf
gkbpcf1mod1 =         0
gkbpcf2mod1 =         0
gkbpreso1mod1 =         0
gkbpreso2mod1 =         0
          endif

; mod 2 ******************************************************************************** CONTROL

gkmod2freq port      gkmod2freq_, .01

          if(gkmod2wf==0) then
gkmod2wfsel =         1                   ; Chooses triangle
          elseif(gkmod2wf==1) then
gkmod2wfsel =         2                   ; chooses square
          endif

; 2menu 1   FREQUENCY MOD CONTROL
gkmod2menu1atten port      gkmod2menu1atten_, .01

          if(gkmod2menu1==0) then
gkosc1mod2 =         gkmod2menu1atten     ; modulates freq of osc1
gkosc2mod2 =         0
gkosc1pwmmod2 =         0
          elseif(gkmod2menu1==1) then
gkosc2mod2 =         gkmod2menu1atten     ; modulates freq of osc2
gkosc1mod2 =         0
gkosc1pwmmod2 =         0
          elseif(gkmod2menu1==2) then
gkosc1pwmmod2 =         gkmod2menu1atten  ; modulates pwm of osc1
gkosc1mod2 =         0
gkosc2mod2 =         0
          endif

; 2menu 2   AMPLITUDE MOD CONTROL
gkmod2menu2atten port      gkmod2menu2atten_, .01

          if(gkmod2menu2==0) then
gkosc1ampmod2 =         gkmod2menu2atten  ; modulates amp of osc1
gkosc2ampmod2 =         0
gknoiseampmod2 =         0
          elseif(gkmod2menu2==1) then
gkosc2ampmod2 =         gkmod2menu2atten  ; modulates amp of osc2
gknoiseampmod2 =         0
gkosc1ampmod2 =         0
          elseif(gkmod2menu2==2) then
gknoiseampmod2 =         gkmod2menu2atten ; modulates amp of noise
gkosc1ampmod2 =         0
gkosc2ampmod2 =         0
          endif

; 2menu 3   FILTER MOD
gkmod2menu3atten port      gkmod2menu3atten_, .01

          if(gkmod2menu3==0) then
gkbpcf1mod2 =         gkmod2menu3atten    ; modulates cf of bp1
gkbpcf2mod2 =         0
gkbpreso1mod2 =         0
gkbpreso2mod2 =         0
gkmcfmod2 =         0
          elseif(gkmod2menu3==1) then
gkbpcf2mod2 =         gkmod2menu3atten    ; modulates cf of bp2
gkbpcf1mod2 =         0
gkbpreso1mod2 =         0
gkbpreso2mod2 =         0
gkmcfmod2 =         0
          elseif(gkmod2menu3==2) then
gkbpreso1mod2 =         gkmod2menu3atten  ; modulates reso of bp1
gkbpcf1mod2 =         0
gkbpcf2mod2 =         0
gkbpreso2mod2 =         0
gkmcfmod2 =         0
          elseif(gkmod2menu3==3) then
gkbpreso2mod2 =         gkmod2menu3atten  ; modulates reso of bp2
gkbpcf1mod2 =         0
gkbpcf2mod2 =         0
gkbpreso1mod2 =         0
gkmcfmod2 =         0
          elseif(gkmod2menu3==4) then
gkmcfmod2 =         gkmod2menu3atten      ; modulates master cf
gkbpcf1mod2 =         0
gkbpcf2mod2 =         0
gkbpreso1mod2 =         0
gkbpreso2mod2 =         0
          endif

          endin

          instr     100

; master      CONTROL

; osc 1 params  CONTROL
          if(gkwvsl1==0) then
gkosc1wfsel =         12                  ; chooses triangle
          elseif(gkwvsl1==1) then
gkosc1wfsel =         2                   ; chooses pwm
          endif
gkpwm     port      gkpwm_, .01

; osc 2 params  CONTROL
          if(gkwvsl2==0) then
gkosc2wfsel =         12                  ; chooses triangle
          elseif(gkwvsl2==1) then
gkosc2wfsel =         2                   ; chooses pwm
          elseif(gkwvsl2==2) then
gkosc2wfsel =         0                   ; Chooses saw
          endif
gkfine    port      gkfine_, .01

; mixer   CONTROL
gkosc1lvl port      gkosc1lvl_, .01
gkosc2lv1 port      gkosc2lv1_, .01
gknoiselvl port      gknoiselvl_, .01

; env 1 params  CONTROL

; env 2 params  CONTROL

; filter params  CONTROL
gkbp1cf   port      gkbp1cf_, .01
gkbp2cf   port      gkbp2cf_, .01
gkbp1res  port      gkbp1res_, .01
gkbp2res  port      gkbp2res_, .01
gkmcf     port      gkmcf_, .01

          endin

          instr     1                     ; Mh Bass

; Master CONTROLLED

kbend     init      0
kcenttmp  =         gkcenttmp
kcent     =         kcenttmp * 0.01
ksemi     =         gksemi
kfine     =         gkfine
imidinn   =         p4
kfrq1     =         cpsmidinn(imidinn + ksemi + kcent + kbend)
kfrq2     =         cpsmidinn(imidinn + ksemi + kcent + kbend + kfine)
iamp      =         10000*p5/127

; mod 1 (sine / gaussian noise)  CONTROLLED
kflfo     =         gkmod1freq
klfo1     lfo       1, kflfo
kgaus     gaussi    1000, .01, kflfo
kmod1     =         ((klfo1*gkmod1sine)+(kgaus*gkmod1noise))

; mod 2 (triangle / square)  CONTROLLED
kflfo2    =         gkmod2freq*(1+(gkmod2mod1*kmod1))
klfo2     lfo       1, kflfo2, i(gkmod2wfsel)
kmod2     =         klfo2

; amplitude envelope  CONTROLLED
iatt      =         i(gkatt)
idec      =         i(gkdec)
islev     =         i(gksus)
irel      =         i(gkrel)
kenv      madsr     iatt, idec, islev, irel

; filter envelope   CONTROLLED
iatt2     =         i(gkfatt)
idec2     =         i(gkfdec)
islev2    =         i(gkfsus)
irel2     =         i(gkfrel)
kenv2     madsr     iatt2, idec2, islev2, irel2

; oscillator 1 (square/triangle)
kamp      =         iamp*kenv*(1+(gkosc1ampmod1*kmod1))*(1+(gkosc1ampmod2*kmod2))
kcps      =         (kfrq1*gkcrs1)*(1+(gkosc1mod1*kmod1))*(1+(gkosc1mod2*kmod2))
imode     =         i(gkosc1wfsel)
kpw       =         gkpwm*(1+(gkosc1pwmmod1*kmod1))*(1+(gkosc1pwmmod2*kmod2))
kphs      =         0
inyx      =         0.45                  ; .5 full bandwidth(from samplerate)
avco      vco2      kamp, kcps, imode, kpw, kphs, inyx
avco      dam       avco, 4000, .8, .2, .05, .1

; oscillator 2 (Saw/Square/Triangle)
kamp2     =         iamp*kenv*(1+(gkosc2ampmod1*kmod1))*(1+(gkosc2ampmod2*kmod2))
kcps2     =         ((2*kfrq2*gkcrs2))*(1+(gkosc2mod1*kmod1))*(1+(gkosc2mod2*kmod2))
imode2    =         i(gkosc2wfsel)
kpw2      =         .46
kphs2     =         0
inyx2     =         0.38                  ; .5 full bandwidth(from samplerate)
avco2     vco2      kamp2, kcps2, imode2, kpw2, kphs2, inyx2
avco2     dam       avco2, 4000, .8, .2, .05, .1

; noise generator
kamp3     =         (iamp/10)*kenv*(1+(gknoiseampmod1*kmod1))*(1+(gknoiseampmod2*kmod2))
anoise    fractalnoise kamp3, 2

; mixer
aosc      =         ((avco*gkosc1lvl)+(avco2*gkosc2lv1)+(anoise*gknoiselvl))/3

; filter (double bandpass)

kmcf      =         gkmcf*(1+(gkmcfmod1*kmod1))*(1+(gkmcfmod2*kmod2))

kfilt     =         kmcf*gkbp1cf*kenv2*(1+(gkbpcf1mod1*kmod1))*(1+(gkbpcf1mod2*kmod2))
kres      =         gkbp1res*(1+(gkbpreso1mod1*kmod1))*(1+(gkbpreso1mod2*kmod2))
imodef    =         2
afilt     bqrez     aosc, limit(kfilt, 1, sr*.45), max(.001, kres), imodef ; mode 0 lowpass, 1 highpass, 2 bandpass, 3 bandreject, 4 allpass
aout      balance   afilt, aosc

kfilt2    =         kmcf*gkbp2cf*kenv2*(1+(gkbpcf2mod1*kmod1))*(1+(gkbpcf2mod2*kmod2))
kres2     =         gkbp2res*(1+(gkbpreso2mod1*kmod1))*(1+(gkbpreso2mod2*kmod2))
imodef2   =         2
afilt2    bqrez     aosc, limit(kfilt2, 1, sr*.45), max(.001, kres2), imodef2 ; mode 0 lowpass, 1 highpass, 2 bandpass, 3 bandreject, 4 allpass
aout2     balance   afilt2, aosc

; output
aout      =         (aout+aout2)          ; master level

aout      limit     aout, 0, 30000
          outs      (aout/32768)*1.5, (aout/32768)*1.5
          endin

          instr     10                    ; Voice Stealer

kinstr    init      1
kactive   active    kinstr
; polling retained, no console writes
          if kactive > 1 then
          turnoff2  kinstr, 1, 0
          endif
          endin
</CsInstruments>
<CsScore>
i 1999 0 8  ; stops after 8 seconds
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
