<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-grain-continuum.csd: From Rhythm to Pitch with Grains
; Aman Jagwani. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

          chn_a     "mixer", 3

gife      ftgen     0, 0, 16384, 20, 6, 1
gisine    =         -1
gisaw     ftgen     0, 0, 16384, 10, 1, 0.5, 0.3, 0.25, 0.2, 0.167, 0.14, 0.125, .111 ; Sawtooth
gisquare  ftgen     0, 0, 16384, 10, 1, 0, 0.3, 0, 0.2, 0, 0.14, 0, .111 ; Square
gipulse   ftgen     0, 0, 16384, 10, 1, 1, 1, 1, 0.7, 0.5, 0.3, 0.1 ; pulse

          instr     102
gkwave    init      1                                           ; Grain: Wave, 1 to 4: sine | saw | square | pulse

WAVE:
          if gkwave == 1 then
gkfw      =         gisine
          elseif gkwave == 2 then
gkfw      =         gisaw
          elseif gkwave == 3 then
gkfw      =         gisquare
          elseif gkwave == 4 then
gkfw      =         gipulse
          endif

          endin

; instrument will be triggered by keyboard widget
          instr     100
ifn       =         i(gkfw)
aenv      oscili    p4, 1/p3, gife
asig      poscil    aenv, p5, ifn
          chnmix    asig, "mixer"
          endin

          instr     1

krandom   init      0                                           ; Random modulation
kenv      madsr     0.01, 0, 1, 0.001
kgdur     init      0.02                                        ; Grain: Duration, 0.001 to 0.2
kgrate    init      100                                         ; Grain: Rate, 0 to 5000
igfreq    =         cpsmidinn(p4)

; manually controlled amplitude of partials
          if krandom == 0 then
kgamp     init      0.5                                         ; Amplitude: 1, 0 to 1
kgamp2    init      0                                           ; Amplitude: 2, 0 to 1
kgamp3    init      0                                           ; Amplitude: 3, 0 to 1
kgamp4    init      0                                           ; Amplitude: 4, 0 to 1
kgamp5    init      0                                           ; Amplitude: 5, 0 to 1
kgamp6    init      0                                           ; Amplitude: 6, 0 to 1
kgamp7    init      0                                           ; Amplitude: 7, 0 to 1

; random modulation of amplitude of partial
          elseif krandom == 1 then
kgamp     rspline   0.01, 0.6, 0.1, 10
kgamp2    rspline   0.01, 0.6, 0.1, 10
kgamp3    rspline   0.01, 0.6, 0.1, 10
kgamp4    rspline   0.01, 0.6, 0.1, 10
kgamp5    rspline   0.01, 0.6, 0.1, 10
kgamp6    rspline   0.01, 0.6, 0.1, 10
kgamp7    rspline   0.01, 0.6, 0.1, 10
          endif

ign       =         1000

kstat, kchan, kdata1, kdata2 midiin

; metros to create grain rates at various rhythmic-harmonic ratios
ktrig     metro     kgrate
ktrig2    metro     kgrate*2
ktrig3    metro     kgrate*3/2
ktrig4    metro     kgrate*4/3
ktrig5    metro     kgrate*5/3
ktrig6    metro     kgrate*7/3
ktrig7    metro     kgrate*8/3

; trigger granular synthesis at rhythmic ratios
          schedkwhen ktrig, 0, 4, 100, 0, kgdur, kgamp*0.1, igfreq
          schedkwhen ktrig2, 0, 4, 100, 0, kgdur, kgamp2*0.1, igfreq
          schedkwhen ktrig3, 0, 4, 100, 0, kgdur, kgamp3*0.1, igfreq
          schedkwhen ktrig4, 0, 4, 100, 0, kgdur, kgamp4*0.1, igfreq
          schedkwhen ktrig5, 0, 4, 100, 0, kgdur, kgamp5*0.1, igfreq
          schedkwhen ktrig6, 0, 4, 100, 0, kgdur, kgamp6*0.1, igfreq
          schedkwhen ktrig7, 0, 4, 100, 0, kgdur, kgamp7*0.1, igfreq
          endin

          instr     101

ain       chnget    "mixer"
aout      clip      ain, 0, 0.3
          outs      ain*7.8, ain*7.8
          chnclear  "mixer"
          endin
</CsInstruments>
<CsScore>
; causes Csound to run for about 7000 years...

i 101 0 14
i 102 0 14
//i 1 0 -1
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
