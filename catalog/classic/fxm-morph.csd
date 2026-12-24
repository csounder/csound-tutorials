<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-morph.csd: From the Fox to a Flute
; Joachim Heintz. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

giSine    ftgen     0, 0, 4096, 10, 1

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

          instr     1

iampint1  =         p4
iampint2  =         p5
ifrqint1  =         p6
ifrqint2  =         p7
kampint   linseg    iampint1, p3, iampint2
kfrqint   linseg    ifrqint1, p3, ifrqint2
ifftsize  =         1024
ioverlap  =         ifftsize / 4
iwinsize  =         ifftsize
iwinshape =         1  ; von-Hann window
Sfile1    =         "fox.wav"
ain1      soundin   Sfile1
ain2      buzz      .2, 50, 100, giSine
fftin1    pvsanal   ain1, ifftsize, ioverlap, iwinsize, iwinshape
fftin2    pvsanal   ain2, ifftsize, ioverlap, iwinsize, iwinshape
fmorph    pvsmorph  fftin1, fftin2, kampint, kfrqint
aout      pvsynth   fmorph
          outall    aout * .5

          endin
</CsInstruments>
<CsScore>
i 1 0 3 0 0 1 1
i 1 3 3 1 0 1 0
i 1 6 3 0 1 0 1
e
</CsScore>
</CsoundSynthesizer>
