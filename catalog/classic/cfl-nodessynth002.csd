<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-nodessynth002.csd: Nodes Synth
; Unknown author. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

; f-tables

gisin     ftgen     1, 0, 4096, 10, 1
gitri     ftgen     2, 0, 4096, 7, 0, 4096/4, 1, 4096/2, -1, 4096/4, 0
gibsq     ftgen     3, 0, 4096, 7, 1, 4096/2, 1, 0, -1, 4096/2, -1
gisaw     ftgen     4, 0, 4096, 7, 1, 4096, -1
gihrm     ftgen     5, 0, 4096, 11, 12

; global variables
gibpm     =         120
gibtfrq   =         (gibpm / 60)

; instruments
          instr     1

iamp      =         2
asigL     =         0
asigR     =         0

iampAtk   =         1    ; Envelope: Amplitude attack, 0.001 to 10
iampDcy   =         0    ; Envelope: Amplitude decay, 0.001 to 10
iampSus   =         1    ; Envelope: Amplitude sustain, 0 to 1
iampRel   =         1    ; Envelope: Amplitude release, 0.001 to 10

aampenv   madsr     iampAtk, iampDcy, iampSus, iampRel

ifrq      =         cpsmidinn(p4)
kamp1_    init      0.4  ; Set 1: Level, 0 to 1
kamp1     =         kamp1_
kamp1     port      kamp1, .02, -1
kpch1     init      0    ; Set 1: Pitch, -24 to 24
kfrq1     =         ifrq * powoftwo(kpch1 / 12)

kwf       init      1    ; Waveform, 1 to 5

asigA1    oscilikt  iamp * kamp1, kfrq1, kwf
asigB1    oscil     iamp * kamp1 * .1, kfrq1 * .5, 1
asigC1    oscil     iamp * kamp1 * .03, kfrq1 * .25, 1
asig1     =         (asigA1 + asigB1 + asigC1) / 2
kfratio1_ init      1    ; Set 1: Ratio, 0.5 to 16
kfratio1  =         kfratio1_
kfratio1  port      kfratio1, .1, -1
kfrq1     =         ifrq * kfratio1
kfscale1  =         .95 + kfratio1 * .05
asig1     butbp     asig1 * kfscale1, kfrq1, 300

asig1     butlp     asig1, kfrq1
kpan1_    init      0.2  ; Set 1: Pan, 0 to 1
kpan1     =         kpan1_
kpan1     port      kpan1, .1, -1

asigL     =         asigL + (asig1 * (1 - kpan1) * aampenv)
asigR     =         asigR + (asig1 * kpan1 * aampenv)
kamp2_    init      0.3  ; Set 2: Level, 0 to 1
kamp2     =         kamp2_
kamp2     port      kamp2, .02, -1
kpch2     init      0    ; Set 2: Pitch, -24 to 24
kfrq2     =         ifrq * powoftwo(kpch2 / 12)

kwf       init      1    ; Waveform, 1 to 5

asigA2    oscilikt  iamp * kamp2, kfrq2, kwf
asigB2    oscil     iamp * kamp2 * .1, kfrq2 * .5, 1
asigC2    oscil     iamp * kamp2 * .03, kfrq2 * .25, 1
asig2     =         (asigA2 + asigB2 + asigC2) / 2
kfratio2_ init      2    ; Set 2: Ratio, 0.5 to 16
kfratio2  =         kfratio2_
kfratio2  port      kfratio2, .1, -1
kfrq2     =         ifrq * kfratio2
kfscale2  =         .95 + kfratio2 * .05
asig2     butbp     asig2 * kfscale2, kfrq2, 300

asig2     butlp     asig2, kfrq2
kpan2_    init      0.4  ; Set 2: Pan, 0 to 1
kpan2     =         kpan2_
kpan2     port      kpan2, .1, -1

asigL     =         asigL + (asig2 * (1 - kpan2) * aampenv)
asigR     =         asigR + (asig2 * kpan2 * aampenv)
kamp3_    init      0.25 ; Set 3: Level, 0 to 1
kamp3     =         kamp3_
kamp3     port      kamp3, .02, -1
kpch3     init      0    ; Set 3: Pitch, -24 to 24
kfrq3     =         ifrq * powoftwo(kpch3 / 12)

kwf       init      1    ; Waveform, 1 to 5

asigA3    oscilikt  iamp * kamp3, kfrq3, kwf
asigB3    oscil     iamp * kamp3 * .1, kfrq3 * .5, 1
asigC3    oscil     iamp * kamp3 * .03, kfrq3 * .25, 1
asig3     =         (asigA3 + asigB3 + asigC3) / 2
kfratio3_ init      3    ; Set 3: Ratio, 0.5 to 16
kfratio3  =         kfratio3_
kfratio3  port      kfratio3, .1, -1
kfrq3     =         ifrq * kfratio3
kfscale3  =         .95 + kfratio3 * .05
asig3     butbp     asig3 * kfscale3, kfrq3, 300

asig3     butlp     asig3, kfrq3
kpan3_    init      0.6  ; Set 3: Pan, 0 to 1
kpan3     =         kpan3_
kpan3     port      kpan3, .1, -1

asigL     =         asigL + (asig3 * (1 - kpan3) * aampenv)
asigR     =         asigR + (asig3 * kpan3 * aampenv)
kamp4_    init      0.2  ; Set 4: Level, 0 to 1
kamp4     =         kamp4_
kamp4     port      kamp4, .02, -1
kpch4     init      12   ; Set 4: Pitch, -24 to 24
kfrq4     =         ifrq * powoftwo(kpch4 / 12)

kwf       init      1    ; Waveform, 1 to 5

asigA4    oscilikt  iamp * kamp4, kfrq4, kwf
asigB4    oscil     iamp * kamp4 * .1, kfrq4 * .5, 1
asigC4    oscil     iamp * kamp4 * .03, kfrq4 * .25, 1
asig4     =         (asigA4 + asigB4 + asigC4) / 2
kfratio4_ init      5    ; Set 4: Ratio, 0.5 to 16
kfratio4  =         kfratio4_
kfratio4  port      kfratio4, .1, -1
kfrq4     =         ifrq * kfratio4
kfscale4  =         .95 + kfratio4 * .05
asig4     butbp     asig4 * kfscale4, kfrq4, 300

asig4     butlp     asig4, kfrq4
kpan4_    init      0.8  ; Set 4: Pan, 0 to 1
kpan4     =         kpan4_
kpan4     port      kpan4, .1, -1

asigL     =         asigL + (asig4 * (1 - kpan4) * aampenv)
asigR     =         asigR + (asig4 * kpan4 * aampenv)

asigL     clip      asigL, 0, 1
asigR     clip      asigR, 0, 1
          outs      asigL, asigR

          endin
</CsInstruments>
<CsScore>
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
e
</CsScore>
</CsoundSynthesizer>
