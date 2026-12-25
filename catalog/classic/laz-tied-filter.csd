<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-tied-filter.csd: Tied Notes Through One Filter
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
itie      tival
          tigoto    dur
env:
ist       =         p2
idur      =         abs(p3)
k1        linen     1, 0.2, idur, 2
dur:
          if itie == 0 igoto osc
iend      =         idur + ist - p2
p3        =         iend > 0 ? iend : 0
osc:
a1        vco2      p4*k1, cpspch(p5), 0, itie
a2        moogladder a1, 1000+k1*3000, .7, itie
          outall    (a2*linenr(1, .01, .1, .01))*4.1
          endin
</CsInstruments>
<CsScore>
i 1 0 -6 .4 8.00
i 1 2 -1 .4 8.07
i 1 3 -1 .4 8.06
i 1 4 1  .4 8.05
i 1 6 -6 .4 7.00
i 1 7 -1 .4 7.10
i 1 8 -1 .4 7.03
i 1 9 3  .4 7.07
e
</CsScore>
</CsoundSynthesizer>
