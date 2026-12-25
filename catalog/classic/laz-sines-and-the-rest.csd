<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-sines-and-the-rest.csd: The Sines, and What They Leave Over
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giCos     ftgen     1, 0, 16384, 11, 1

          opcode    Residual, aa, akiii
ain, kthr, isiz, ihsiz, ifcos xin
idel      =         isiz-ihsiz*(isiz/(2*ihsiz)-1)
ffr, fphs pvsifd    ain, isiz, ihsiz, 1
ftrk      partials  ffr, fphs, kthr, 1, 1, 500
aout      sinsyn    ftrk, 2, 500, ifcos
asd       delayr    idel/sr
asig      deltapn   idel
          delayw    ain
aenv      linsegr   0, idel/sr, 0, 1/sr, 1, 1, 1
          xout      aout*aenv-asig, aout
          endop

          instr     1
asig      =         diskin2:a("fox.wav", 1, 0, 1)
ares, asin Residual  asig, .003, 1024, 256, giCos
kn        =         floor(timeinsts:k()/5.5)
aout      =         kn == 0 ? asin : ares*2  ; first the sines, then what they leave over
          outall    aout*.8*linenr:k(1, .05, .2, .01)
          endin
</CsInstruments>
<CsScore>
i 1 0 11
e
</CsScore>
</CsoundSynthesizer>
