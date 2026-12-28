<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-phasor-air.csd: rst-phasor-air
; From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Phasor Air: noise that becomes a choir of filters
; made for this library by Dr.B & Dr.C, December 2026
; with the phasor filters of Max Mathews and Julius O. Smith III (2003), in Csound: mvmfilter

          seed      0
          opcode    Air, aa, kkkkkii  ; noise through one harmonic, and then the next
kcps, kdec, kgust, kodd, kbri, imax, ik xin
anoi      pinkish   .5
kwind     jspline   1, .15 * kgust, .6 * kgust
kwind     =         limit(kwind, 0, 1)
kwind     port      kwind * kwind, .05
klev      =         pow(ik, -kbri) * ((ik % 2) == 0 ? 1 - kodd : 1)
aout      mvmfilter anoi * kwind * klev, kcps * ik, kdec
aout      *=        1 / sqrt(1 + kdec * 3000)
aL, aR    pan2      aout, rnd31(.45, 0) + .5
          if ik < imax then
aL2, aR2  Air       kcps, kdec, kgust, kodd, kbri, imax, ik + 1
aL        +=        aL2
aR        +=        aR2
          endif
          xout      aL, aR
          endop

          instr     1
icps      =         p4                ; Pitch
iamp      =         p5                ; Loudness
kdec      init      .25               ; How long each filter rings, .004 to 4
kgust     init      1                 ; Speed of the wind, .1 to 8
kodd      init      0                 ; Without the even harmonics, 0 to 1
kbri      init      .6                ; Dark, 0 to 2
aL, aR    Air       icps, port(kdec, .1, i(kdec)), kgust, kodd, kbri, 14, 1
aenv      linsegr   0, .6, 1, 1.2, 0
          outs      aL * aenv * iamp * .7, aR * aenv * iamp * .7
          endin
</CsInstruments>
<CsScore>
i 1 0 14 110    .8
i 1 2 12 164.81 .7
i 1 5 9  246.94 .6
i 1 8 6  369.99 .5
e
</CsScore>
</CsoundSynthesizer>
