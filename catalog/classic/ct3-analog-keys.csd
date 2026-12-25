<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-analog-keys.csd: Pulse Wave through a Filter
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gisin     ftgen     1, 0, 4096, 10, 1

          instr     1
iamp      =         .47*p5/127
icps      =         cpsmidinn(p4)
kfiltfrq  init      5039.37   ; controller 72, 0 to 10000
kfiltres  init      0.50315   ; controller 71, .1 to .9
kpwm      =         0.508898  ; controller 70, .01 to 1
kpwm      port      kpwm, .1
kampenv   madsr     .01, .2, .6, .5
aosc      vco       kampenv, icps, 2, kpwm, 1, .1
afilt     moogvcf   aosc, 100+kfiltfrq, kfiltres
          outall    afilt*iamp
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
