<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-grain-dense.csd: Dense Grain
; Unknown author. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ctrlinit  1, 21,80, 22,11, 23,5, 24,28, 25,24, 26,53  ; preset 2
          instr     1

icps      =         cpsmidinn(p4)
iamp      =         .6*p5/127

kvol      init      0.866142    ; controller 21, 0 to 1
kcps      init      433.071     ; controller 22, 0 to 5000
kdens     init      291.346     ; controller 23, .01 to 1000
kampoff   init      0.503937    ; controller 24, 0 to 1
kptchoff  init      196.86      ; controller 25, .01 to 5000
kgdur     init      0.00489764  ; controller 26, .001 to .1

a1        grain     iamp, icps+kcps, kdens, kampoff, kptchoff, kgdur, 1, 3, .1

a2        linenr    a1, .01, .4, .5
          outall    (a2*kvol)*.33

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1
f 3 0 4097 20 2 1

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
