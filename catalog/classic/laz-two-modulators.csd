<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-two-modulators.csd: FM with Two Modulators
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    EnvOsc, a, aaiiij
amp, afr, iri, idur, idec, ifn xin
a1        oscili    amp, afr, ifn
a2        linen     a1, iri, idur, idec
          xout      a2
          endop

          instr     1
amod1     EnvOsc    a(p6*p5), a(p5), 0.1, p3, 0.1
amod2     EnvOsc    a(p7*p5), a(p5*3), 0.2, p3, 0.4
asig      EnvOsc    a(p4), amod1+amod2+p5, 0.01, p3, 0.1
          outall    asig
          endin
</CsInstruments>
<CsScore>
i 1 0   1   .4 440 2.5 1.5
i 1 1   1   .4 330 2.5 1.5
i 1 2   1   .4 392 2.5 1.5
i 1 3   3   .4 220 2.5 1.5
i 1 6   0.5 .4 440 2.5 1.5
i 1 6.5 0.5 .4 494 2.5 1.5
i 1 7   4   .4 165 2.5 1.5
e
</CsScore>
</CsoundSynthesizer>
