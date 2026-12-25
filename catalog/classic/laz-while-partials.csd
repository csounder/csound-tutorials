<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-while-partials.csd: Three Partials in a Loop
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
apha      init      0
kph[]     fillarray 0, 0, 0
kamp[]    fillarray 1, 0.1, 0.5
kfr[]     fillarray p5, p5*2.7, p5*3.1
kcnt      =         0
asig      =         0
          while kcnt < lenarray(kph) && kcnt < lenarray(kamp) && kcnt < lenarray(kfr) do
ksmp      =         0
kpha      =         kph[kcnt]
kf        =         kfr[kcnt]
          while ksmp < ksmps do
kpha      +=        (2*3.1415927*kf/sr)%(2*3.1415927)
          vaset(kpha,ksmp,apha)
ksmp      +=        1
          od
asig      +=        kamp[kcnt]*sin(apha)
kph[kcnt] =         kpha
kcnt      +=        1
          od
k1        expseg    p4, p3, 0.001*p4
          outall    asig*k1
          endin
</CsInstruments>
<CsScore>
i 1 0   1   .5 300
i 1 1   1.5 .5 225
i 1 2.5 1   .4 400
i 1 3.5 3   .5 150
e
</CsScore>
</CsoundSynthesizer>
