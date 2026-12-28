<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-fib-strings.csd: Golden Strings
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Golden Strings
; made for this library by Dr.B & Dr.C, December 2026
; You pluck one string, and five others answer. They are tuned to the fractions of the Fibonacci numbers:
; 1, 2/1, 3/2, 5/3, 8/5 and 13/8.

          seed      0

          opcode    Answer, aa, akkii  ; one string that rings when it hears the others
ain, kcps, kring, ia, ib xin
kfr       =         kcps * ib / ia
kfb       =         pow(.001, 1 / (kfr * kring))
aback     delayr    .06
astr      deltap3   1 / kfr
astr      tone      astr, 7000
          delayw    ain + astr * kfb
aL, aR    pan2      astr, .5 + .4 * sin(ib * 3.3)
          if ib < 13 then
aL2, aR2  Answer    ain, kcps, kring, ib, ia + ib
aL        +=        aL2
aR        +=        aR2
          endif
          xout      aL, aR
          endop

          instr     1
icps      =         p4                 ; Pitch
iamp      =         p5                 ; Loudness
kring     init      6                  ; How long the others ring, .5 to 20
ksym      init      .5                 ; How loud they are, 0 to 1.5
itouch    =         3000 + iamp * 7000
anoi      rand      linseg(1, .006, 0, 1, 0), 2
anoi      butterlp  anoi, itouch
apl       pluck     1, icps, icps, 0, 1
apl       butterlp  apl * linseg(1, 6, 0, 1, 0), itouch
abr       buthp     apl * .06 + anoi * .4, 60
aL, aR    Answer    abr, icps, kring, 1, 1
aL        dcblock2  aL
aR        dcblock2  aR
aenv      linsegr   1, 1, 1, 1.2, 0
          outs      (apl * .7 + aL * ksym) * aenv * iamp * .5, (apl * .7 + aR * ksym) * aenv * iamp * .5
          endin
</CsInstruments>
<CsScore>
i 1 0   3 146.83 .8
i 1 .8  3 220    .6
i 1 1.3 3 293.66 .6
i 1 2.6 4 110    .9
i 1 4.7 4 329.63 .5
i 1 5.5 4 261.63 .6
i 1 8.1 6 73.42  .9
e
</CsScore>
</CsoundSynthesizer>
