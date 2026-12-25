<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-noise-chorus.csd: Chorus with a Random Walk
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    Chorus, a, akkk
asig, kf, kmin, kmax xin
idel      =         0.1
im        =         2/sr
km        =         kmin < kmax ? kmin : kmax
kmx       =         kmax > kmin ? kmax : kmin
kmx       =         (kmx < idel ? kmx : idel)
km        =         (km >  im ? km : im)
kwdth     =         kmx - km
amod      randi     kwdth, kf, 2, 1
amod      =         (amod + kwdth)/2
admp      delayr    idel
adel      deltap3   amod+km
          delayw    asig
          xout      adel + asig
          endop

          instr     1
kcps      =         cpsmidinn(p4)
asig      =         vco2:a(.25, kcps)+vco2:a(.2, kcps*1.5)
asig      =         linenr:a(asig, .05, .3, .01)
aL        Chorus    asig, p5, .01, p6
aR        Chorus    asig, p5*1.13, .012, p6*1.1
          outs      aL*.5, aR*.5
          endin
</CsInstruments>
<CsScore>
i 1 0 5 57 .001 .0101  ; hardly any chorus
i 1 5 7 57 5    .02
i 1 5 7 64 5    .02
e
</CsScore>
</CsoundSynthesizer>
