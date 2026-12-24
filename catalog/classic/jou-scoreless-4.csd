<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jou-scoreless-4.csd: Scoreless Csound: Each Note Calls the Next
; Victor Lazzarini. From The Csound Catalog: The Csound Journal. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          schedule  1, 0, 0.5, 1, 0
gipch[]   fillarray 8.01, 8.03, 8.06, 8.08, 8.10
giamp[]   fillarray 0.5, 0.05, 0.6, 0.9
          instr     1999  ; the end
          event_i   "e", 0, 30
          endin

          instr     1
icnt      =         p5
i1        lenarray  gipch
i2        lenarray  giamp
kctrl     linen     giamp[icnt%i2]*0dbfs, 0.01, p3, 0.1
asig      oscili    kctrl, cpspch(gipch[icnt%i1]+p4)
          outall    asig
icnt      =         (icnt == i1*i2-1 ? 0 : icnt+1)
          schedule  1, p3, p3, p4, icnt
          endin
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
