<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-string-or-sine.csd: A String or a Sine, by Chance
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0
          instr     1
          if linrand:i(1) < 0.5 then

avar      =         oscili(p4, cpspch(p5))
          else

avar      =         pluck(p4, cpspch(p5), cpspch(p5), 0, 1)
          endif
          outall    (linenr:a(avar, .005, .1, .01))*.71
          endin
</CsInstruments>
<CsScore>
i 1 0.0 1 .3 8.0
i 1 0.3 1 .3 8.04
i 1 0.6 1 .3 8.07
i 1 0.9 1 .3 8.11
i 1 1.2 1 .3 9.02
i 1 1.5 1 .3 8.11
i 1 1.8 1 .3 8.07
i 1 2.1 1 .3 8.04
i 1 2.4 1 .3 7.09
i 1 2.7 1 .3 8.0
i 1 3.0 1 .3 8.04
i 1 3.3 1 .3 8.07
i 1 3.6 1 .3 8.09
i 1 3.9 1 .3 8.07
i 1 4.2 1 .3 8.04
i 1 4.5 1 .3 8.0
i 1 4.8 1 .3 7.05
i 1 5.1 1 .3 7.09
i 1 5.4 1 .3 8.0
i 1 5.7 1 .3 8.04
i 1 6.0 1 .3 8.05
i 1 6.3 1 .3 8.04
i 1 6.6 1 .3 8.0
i 1 6.9 1 .3 7.09
i 1 7.2 1 .3 7.07
i 1 7.5 1 .3 7.11
i 1 7.8 1 .3 8.02
i 1 8.1 1 .3 8.05
i 1 8.4 1 .3 8.07
i 1 8.7 1 .3 8.05
i 1 9.0 1 .3 8.02
i 1 9.3 1 .3 7.11
i 1 9.6 1 .3 7.0
e
</CsScore>
</CsoundSynthesizer>
