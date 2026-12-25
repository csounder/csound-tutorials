<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-grain-six-knobs.csd: Grains with Six Knobs
; Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; turn default MIDI routing off

; route note events on channel 1 to instr 1

; Define MIDI controllers

          instr     1
icps      =         cpsmidinn(p4)
iamp      =         1*p5/127
kvol      init      0.5      ; controller 21, 0 to 1
kcps      init      50.5     ; controller 22, 1 to 100
kdens     init      500.005  ; controller 23, .01 to 1000
kampoff   init      0.205    ; controller 24, .01 to .4
kptchoff  init      5000.01  ; controller 25, .01 to 10000
kgdur     init      0.5005   ; controller 26, .001 to 1

a1        grain     iamp, icps+kcps, kdens, kampoff, kptchoff, kgdur, 1, 3, .1

a2        linenr    a1*kvol, .01, 2, .01
          outs      a2*.078, a2*.078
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
