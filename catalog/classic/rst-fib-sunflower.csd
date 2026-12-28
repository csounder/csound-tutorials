<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-fib-sunflower.csd: Grains on the Golden Angle
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Sunflower: Grains on the Golden Angle
; made for this library by Dr.B & Dr.C, December 2026
; A sunflower puts each seed 137.5 degrees further than the last one, so that no two of them stand in line.
; Here the seeds are grains of sound: the angle gives the pitch and the place, and the distance gives the time.

          instr     1
icps      =         p4                                          ; Pitch
iamp      =         p5                                          ; Loudness
krate     init      21                                          ; Grains in a second, 1 to 89
kangle    init      137.508                                     ; The angle in degrees, 90 to 180
kdur      init      .21                                         ; Length of a grain, .01 to 1
kspread   init      2                                           ; How many octaves, .2 to 4
kn        init      0
ktick     metro     krate
          if ktick == 1 then
kturn     =         frac(kn * kangle / 360)
kpart     =         int(1 + kturn * (pow(2, kspread + 1) - 1))  ; on the harmonics of the key
kplace    =         .5 + .5 * sin(kn * kangle / 57.29578)
          event     "i", 11, 0, kdur, iamp / sqrt(1 + kdur * krate), icps * kpart, kplace
kn        =         kn + 1
          endif
          endin

          instr     11                                          ; one seed
aenv      linseg    0, p3 * .382, 1, p3 * .618, 0               ; even the envelope is cut at the golden section
asig      poscil    p4 * aenv * aenv, p5
a2        poscil    p4 * aenv * aenv * .3, p5 * 2.618
aL, aR    pan2      asig + a2, p6
          outs      aL * .8, aR * .8
          endin
</CsInstruments>
<CsScore>
i 1 0  7 110    .8
i 1 7  7 146.83 .8
i 1 14 6 82.41  .8
e
</CsScore>
</CsoundSynthesizer>
