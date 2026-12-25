<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-discrete-summation.csd: Discrete Summation Formula
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giSine    ftgen     1, 0, 16385, 10, 1

          opcode    Blsum, a, kkkk
kamp, kw, kt, ka xin
kn        =         int(((sr/2) - kw)/kt)
aphw      phasor    kw
apht      phasor    kt
a1        tablei    aphw, -1, 1
a2        tablei    aphw - apht, -1, 1, 0, 1
a3        tablei    aphw + (kn+1)*apht, -1, 1, 0, 1
a4        tablei    aphw + kn*apht, -1, 1, 0, 1
acos      tablei    apht, -1, 1, 0.25, 1
kpw       pow       ka, kn+1
ksq       =         ka*ka
aden      =         (1 - 2*ka*acos + ksq)
asig      =         (a1 - ka*a2 - kpw*(a3 - ka*a4))/aden
knorm     =         sqrt((1-ksq)/(1 - kpw*kpw))
          xout      asig*kamp*knorm
          endop

          instr     1
ka        linseg    .05, p3*.5, p7, p3*.5, .1  ; how many partials we hear
asig      Blsum     p4, p5, p5*p6, ka          ; p6: ratio of the two frequencies
          outall    (linenr:a(asig, .02, .3, .01))*.48
          endin
</CsInstruments>
<CsScore>
i 1 0  4 .3 110 1     .9
i 1 4  4 .3 110 2     .9
i 1 8  4 .3 200 1.414 .8
i 1 12 5 .3 55  1.005 .95
e
</CsScore>
</CsoundSynthesizer>
