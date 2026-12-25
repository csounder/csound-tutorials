<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-convolution-by-hand.csd: Convolution, One Tap at a Time
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    Convolution, a, ai
          setksmps  1
ain, irt  xin
ilen      =         ftlen(irt)
acnv      =         0
kk        =         ksmps
a1        delayr    (ilen-1)/sr
          while kk < ilen do
acnv      +=        deltapn(kk)*table(kk, irt)
kk        +=        1
          od
          delayw    ain
          xout      acnv + ain*table(0, irt)
          endop

giIR      ftgen     1, 0, 256, 7, 1, 20, 0, 30, .6, 2, 0, 70, .4, 2, 0, 60, -.3, 2, 0, 70, 0 ; a very short room
          instr     1
asig      =         diskin2:a("fox.wav", 1, 0, 1)
acnv      Convolution asig, giIR
          outall    (acnv*.12*linenr:k(1, .02, .2, .01))*.47
          endin
</CsInstruments>
<CsScore>
i 1 0 5.5
e
</CsScore>
</CsoundSynthesizer>
