<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-leaky-noise.csd: A Leaky Integrator
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    Leaky, a, ak
          setksmps  1
asum      init      0
asig, kfac xin
asum      =         asig + asum*kfac
          xout      asum
          endop

          instr     1
a1        rand      p4
kfac      =         limit(line:k(.2, p3, .998), 0, .998)
          outall    (Leaky(a1, kfac)*linenr:a(1, .05, .3, .01)*(1-kfac+.03)*6)*.56
          endin
</CsInstruments>
<CsScore>
i 1 0 12 .25
e
</CsScore>
</CsoundSynthesizer>
