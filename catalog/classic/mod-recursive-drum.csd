<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-recursive-drum.csd: A Drum That Calls Itself
; Victor Lazzarini. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
k1        expon     p4, p3/p6, p4*0.001
a1        oscil3    k1, p5*(1+log(p6)), 1
          outall    a1
          if p6 < p7 then
iharm     =         p6+1
          event_i   "i", p1, 0, p3, (0dbfs*0.2)/iharm, p5, iharm, p7
          endif
          endin
</CsInstruments>
<CsScore>
f 1 0 32768 10 1
i 1 0 2 .305 200 1 100
i 1 1 2 .305 250 1 100
i 1 2 2 .305 310 1 100
i 1 3 2 .305 80  1 100
</CsScore>
</CsoundSynthesizer>
