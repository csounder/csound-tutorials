<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-harreson2.csd: A Recording through Two Resonators
; Harris. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
k1        envlpx    p5, p6, p3, p7, 1, .8, .01
k1        =         k1 * p5
asig      soundin   "speech1.aiff", p8
asig      =         k1 * asig
asig2     reson     asig, p9, p10, 1
asig3     reson     asig, p11, p12, 1
          outall    asig2 + asig3
          endin
</CsInstruments>
<CsScore>
f 1 0 1025 5 .01 1024 1
f 2 0 1025 5 .01 512 1 512 .01
i 1 0.000 3.000 5 1.000 0.010 2 0 50 1500 2 2092.990
</CsScore>
</CsoundSynthesizer>
