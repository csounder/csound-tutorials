<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-flanger-by-hand.csd: Flanger
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    Flanger, a, akkkk
          setksmps  2
asig, kf, kmin, kmax, kg xin
idel      =         0.01
im        =         1/kr
km        =         kmin < kmax ? kmin : kmax
kmx       =         kmax > kmin ? kmax : kmin
kmx       =         (kmx < idel ? kmx : idel)
km        =         (km >  im ? km : im)
kwdth     =         kmx - km
amod      oscili    kwdth, kf
amod      =         (amod + kwdth)/2
admp      delayr    idel
afln      deltap3   amod+km
          delayw    asig + afln*kg
          xout      afln
          endop

          instr     1
kcps      =         cpsmidinn(p4)
asig      =         vco2:a(.25, kcps)+vco2:a(.2, kcps*1.5)
asig      =         linenr:a(asig, .05, .3, .01)
afl       Flanger   asig, p5, .0005, .007, p6
          outall    (asig*.6+afl*.6)*.67
          endin
</CsInstruments>
<CsScore>
i 1 0 7 45 .3  .3
i 1 7 7 45 .12 .85
e
</CsScore>
</CsoundSynthesizer>
