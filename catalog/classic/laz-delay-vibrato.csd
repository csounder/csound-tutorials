<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-delay-vibrato.csd: Vibrato from a Moving Delay
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    Vibrato, a, akkkj
asig, kf, kmin, kmax, ifn xin
idel      =         0.1
im        =         2/sr
km        =         kmin < kmax ? kmin : kmax
kmx       =         kmax > kmin ? kmax : kmin
kmx       =         (kmx < idel ? kmx : idel)
km        =         (km >  im ? km : im)
kwdth     =         kmx - km
amod      oscili    kwdth, kf, ifn
amod      =         (amod + kwdth)/2
admp      delayr    idel
adel      deltap3   amod+km
          delayw    asig
          xout      adel
          endop

giSine    ftgen     1, 0, 16385, 10, 1
giSaw     ftgen     2, 0, 16385, 7, -1, 16384, 1
          instr     1
asig      diskin2   "mu_oboeScale.aif", 1, p4, 1
avib      Vibrato   asig, p5, .002, p6, p7
          outall    linenr:a(avib, .02, .2, .01)*.8
          endin
</CsInstruments>
<CsScore>
i 1 0 5 0 6  .0035 1
i 1 5 5 0 .7 .03   2
e
</CsScore>
</CsoundSynthesizer>
