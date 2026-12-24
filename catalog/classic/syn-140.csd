<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-140.csd: 140 Characters: Notes That Call Each Other
; Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
a2        expon     1, p3, .0001
a1        oscils    8000, 88*(p4%9+5), 1
          outall    (a1*a2)/32768
          if p2<60 then
          event_i   "i", 1, rnd(.6)+.1, 4, p4+rnd(2)
          endif
          endin
</CsInstruments>
<CsScore>
i 1 0 1 8
</CsScore>
</CsoundSynthesizer>
