<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-draw-a-filter.csd: Draw a Filter, Hear It
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    IR, i, i
ifn       xin
iflen2    =         ftlen(ifn)
iflen     =         2*iflen2
iSpec[]   init      iflen2
icnt      init      0
          copyf2array iSpec, ifn
iIR[]     rifft     r2c(iSpec)
irn       ftgen     0, 0, iflen, 7, 0, iflen, 0
          while icnt < iflen2 do
itmp      =         iIR[icnt]
iIR[icnt] =         iIR[icnt + iflen2]
iIR[icnt + iflen2] =         itmp
          icnt      +=1
          od
          copya2ftab iIR, irn
          xout      irn
          endop

          opcode    FIR, a, ai
asig, ifn xin
irn       IR        ifn
aflt      dconv     asig, ftlen(irn), irn
          xout      aflt
          endop

; the curve of the filter: loudness from 0 Hz to half the sampling rate
giLow     ftgen     1, 0, 256, 7, 1, 8, 1, 8, 0, 240, 0
giHoles   ftgen     2, 0, 256, 7, 0, 10, 0, 1, 1, 8, 1, 1, 0, 20, 0, 1, 1, 16, 1, 1, 0, 198, 0
giHigh    ftgen     3, 0, 256, 7, 0, 50, 0, 40, 1, 166, 1
          instr     1
asig      =         diskin2:a("fox.wav", 1, 0, 1)
aflt      FIR       asig, p4
          outall    linenr:a(aflt, .02, .1, .01)*p5
          endin
</CsInstruments>
<CsScore>
i 1 0   5.5 1 .8
i 1 5.5 5.5 2 1.2
i 1 11  5.5 3 1.5
e
</CsScore>
</CsoundSynthesizer>
