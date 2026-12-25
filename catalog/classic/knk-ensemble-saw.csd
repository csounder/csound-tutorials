<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; knk-ensemble-saw.csd: String Ensemble Chorus
; Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvL     init      0
garvR     init      0

          opcode    ensemble, a, ak
; ensemble from Sean Costello's string ensemble
asource, kvib0 xin
kvib      =         kvib0
kvib      *=        3 * .00025  ; Determines amount of pitch change/vibrato/
; chorusing. A value of 1 gives moderately thick
ktimea    oscili    4, 0.33
ktimeb    oscili    4, 0.33, -1, .333
ktimec    oscili    4, 0.33, -1, .667
ktimed    oscili    1, 5.5
ktimee    oscili    1, 5.5, -1, .333
ktimef    oscili    1, 5.5, -1, .667

ktime1    =         (ktimea + ktimed) * kvib
ktime2    =         (ktimeb + ktimee) * kvib
ktime3    =         (ktimec + ktimef) * kvib
adummy    delayr    .030
asig1     deltapi   ktime1 + .012
asig2     deltapi   ktime2 + .012
asig3     deltapi   ktime3 + .012
          delayw    asource
aout      =         (asig1 + asig2 + asig3) * .33
          xout      aout
          endop

          instr     1
icps      =         cpsmidinn(p4)
iamp      =         p5 / 127 * 0.4
kdepth    init      1           ; Depth, 0 to 3
ksend     init      0.15        ; Reverb, 0 to 1
kenv      linen     iamp, .25, p3, .4
kcps      init      icps
asaw      vco2      kenv*.6, kcps
asig      ensemble  asaw, kdepth
aL        =         asig
aR        =         asig
          outs      aL, aR
garvL     =         garvL + aL * ksend
garvR     =         garvR + aR * ksend
          endin

          instr     99          ; a hall for all the notes
aL, aR    reverbsc  garvL, garvR, 0.8, 9000
          outs      aL, aR
          clear     garvL, garvR
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0 4    48 90
i 1  0 4    60 75
i 1  0 2    64 85
i 1  0 4    67 80
i 1  2 2    65 100
i 1  4 4    43 90
i 1  4 2    59 75
i 1  4 4    62 85
i 1  4 4    67 80
i 1  6 2    60 100
i 1  8 5    48 90
i 1  8 5    60 75
i 1  8 5    64 85
i 1  8 5    72 80
i 99 0 15.5
e
</CsScore>
</CsoundSynthesizer>
