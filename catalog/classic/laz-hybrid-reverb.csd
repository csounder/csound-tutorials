<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-hybrid-reverb.csd: Early Reflections and a Tail
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    HybridVerb, a, akkkki
asig, krvt, kf, kearl, kdiff, irf xin
kscal     =         1/(kearl+kdiff)
ilen      =         ftlen(irf)
iert      =         ilen/sr
arev      nreverb   asig, krvt, kf
acnv      dconv     asig, ilen, irf
afad      expseg    0.001, iert, 1, 1, 1
          xout      acnv*kearl + arev*afad*kdiff*kscal
          endop

giNoise   ftgen     1, 0, 2048, 21, 3, 1
giFade    ftgen     2, 0, 2048, 5, 1, 2048, .05
giIR      ftgen     3, 0, 2048, 2, 0
          instr     1  ; early reflections: noise that dies away
kn        =         0
          while kn < 2048 do
          tablew    table:k(kn, giNoise)*table:k(kn, giFade)*.12, kn, giIR
kn        +=        1
          od
          turnoff
          endin

          instr     2
asig      =         diskin2:a("fox.wav", 1, 0, 1)*linseg:k(1, p3-4, 1, .05, 0, 1, 0)
arev      HybridVerb asig, p4, .4, p5, p6, giIR
          outall    (asig*.5+arev*.6)*.83
          endin
</CsInstruments>
<CsScore>
i 1 0   .1
i 2 .1  8  3 1  0  ; early reflections only
i 2 8.1 9  3 .2 .5  ; and the diffuse part
e
</CsScore>
</CsoundSynthesizer>
