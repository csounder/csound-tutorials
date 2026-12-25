<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-nine-tone.csd: Nine Tones to the Octave
; Kseniia Vasileva. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giEqTmp9  ftgen     1, 0, 64, -2, 9, 2, 450, 69, 1.00, 1.08, 1.166, 1.259, 1.360, 1.469, 1.587, 1.714, 1.851, 2.000

          instr     1
          seed      0

icps      cpstuni   p4, 1

kf2       init      3179.92                          ; controller 9, 50 to 8000
koct      init      3.75591                          ; controller 10, 1 to 8
klfo      init      0                                ; controller 11, 0 to 10

kf        init      50                               ; controller 12, 50 to 8000
kres      init      0.19685                          ; controller 13, 0 to .5

iatt      =         0.793465                         ; controller 14, .01 to 2
irel      =         0.793465                         ; controller 15, .01 to 2
kamp      init      0.0551181                        ; controller 16, 0 to .1

kgate     madsr     iatt, .6, .8, irel

krand     randh     .3, klfo
kvib      lfo       .05, 2

ain1      vco2      kgate+(kvib*1), icps+1
ain2      poscil    kgate, icps
ain3      vco2      kgate+kvib, icps*koct, 2, krand  ; PW osc

; kf linseg 600, 2, 1000
; kf  expseg 500, 5, 1800, 5, 1000

kfiltlfo  lfo       200, 1, 5
kfiltlfo2 lfo       300, .5
asig1     moogladder2 ain1, kgate+kf+kfiltlfo+200, kres
asig3     moogladder2 ain3, kgate+kf2+kfiltlfo2+300, .1

ain       =         (asig1+asig3+ain2)*kamp

          outs      ain*2.5, ain*2.5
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
