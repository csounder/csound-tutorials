<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jou-scoreless-2.csd: Scoreless Csound: Two Canons
; Victor Lazzarini. From The Csound Catalog: The Csound Journal. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          schedule  2.1, 0, -1, 8.01
          schedule  2.2, 0.05, -1, 8.07
          instr     1999  ; the end
          event_i   "e", 0, 30
          endin

          instr     2
idur      =         0.1
kcnt      init      0
kpch      init      p4

          if metro(1/idur) == 1 then
          event     "i", 1, 0, idur, 0, kpch
          if kcnt > 5 then
kpch      =         p4
kcnt      =         0
          else
kpch      =         (kcnt == 1 ? kpch+0.03 : kpch+0.02)
kcnt      +=        1
          endif
          endif
          endin

          instr     1
kctrl     linseg    0, p3*0.5, .824, p3*0.5, 0
asig      oscili    kctrl, cpspch(p5)
          outall    asig
          endin
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
