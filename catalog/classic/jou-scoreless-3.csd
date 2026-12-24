<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jou-scoreless-3.csd: Scoreless Csound: Five Pitches, Four Accents
; Victor Lazzarini. From The Csound Catalog: The Csound Journal. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          schedule  2.1, 0, -1, 1
gkpch[]   fillarray 8.01, 8.03, 8.06, 8.08, 8.10
gkamp[]   fillarray 0.5, 0.05, 0.6, 0.9
          instr     1999  ; the end
          event_i   "e", 0, 30
          endin

          instr     2
idur      =         0.1
kcnt      init      0
i1        lenarray  gkpch
i2        lenarray  gkamp
          if metro(1/idur) == 1 then
          event     "i", 1, 0, idur, gkamp[kcnt%i2], gkpch[kcnt%i1]*p4
kcnt      =         (kcnt == i1*i2-1 ? 0 : kcnt+1)
          endif
          endin

          instr     1
kctrl     linen     p4*0dbfs, 0.01, p3, 0.1
asig      oscili    kctrl, cpspch(p5)
          outall    asig
          endin
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
