<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-fib-pad.csd: Seven Breaths
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Seven Breaths
; made for this library by Dr.B & Dr.C, December 2026
; Seven voices, each on another multiple of one low tone, breathe with periods of 1, 2, 3, 5, 8, 13 and 21 units.
; All seven meet again only after 10,920 units. At one second for each, this is three hours.

          opcode    Breath, aa, kkkii
kcps, kunit, kbri, ia, ib xin
klfo      poscil    .5, 1 / (ib * kunit), -1, frac(ib * .618034)
klev      =         klfo + .5
klev      =         klev * klev
kvib      rspline   -.003, .003, .2, .7
kfr       =         kcps * ib / (ib > 8 ? 4 : (ib > 3 ? 2 : 1))
a1        vco2      .5, kfr * (1 + kvib), 0
a2        vco2      .5, kfr * (1.004 - kvib), 0
asig      butterlp  a1 + a2, 200 + kbri * klev * 3500
aL, aR    pan2      asig * a(port(klev, .05)) / sqrt(ib), .5 + .45 * cos(ib * 2.4)
          if ib < 21 then
aL2, aR2  Breath    kcps, kunit, kbri, ib, ia + ib
aL        +=        aL2
aR        +=        aR2
          endif
          xout      aL, aR
          endop

          instr     1
icps      =         p4  ; Pitch
iamp      =         p5  ; Loudness
kunit     init      .8  ; One unit in seconds, .1 to 4
kbri      init      .5  ; Brightness, 0 to 1
kroom     init      .4  ; Room, 0 to 1
aL, aR    Breath    icps, kunit, kbri, 1, 1
arL, arR  reverbsc  aL, aR, .9, 7000
aenv      linsegr   0, 1.5, 1, 3, 0
          outs      (aL + arL * kroom) * aenv * iamp * .4, (aR + arR * kroom) * aenv * iamp * .4
          endin
</CsInstruments>
<CsScore>
i 1 0 24 73.42 .8
i 1 4 20 110   .5
e
</CsScore>
</CsoundSynthesizer>
