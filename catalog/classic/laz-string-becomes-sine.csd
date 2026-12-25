<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-string-becomes-sine.csd: A String That Turns into a Sine
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
avar      init      0
avar2     =         pluck(p4, cpspch(p5), cpspch(p5), 0, 1)
krms      rms       avar2
          if krms < p4/10 then
a1        expseg    0.001, 1, 1, p3-1, 0.001
avar      =         oscili(a1*p4, cpspch(p5))
          endif
          outall    avar+avar2
          endin
</CsInstruments>
<CsScore>
i 1 0 5 .5 8.00
i 1 3 5 .3 8.07
i 1 6 6 .4 7.05
e
</CsScore>
</CsoundSynthesizer>
