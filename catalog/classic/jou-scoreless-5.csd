<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jou-scoreless-5.csd: Scoreless Csound: the Same with Chance
; Victor Lazzarini. From The Csound Catalog: The Csound Journal. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          seed      0
          schedule  1, 0, 0.5, 0, 0
; schedule 1,0.075,0.5,1,0
; schedule 1,0.05,0.5,-1,0

gipch[]   fillarray 8.01, 8.03, 8.06, 8.08, 8.10
giamp[]   fillarray 0.1, 0.02, 0.2, 0.3
          instr     1999  ; the end
          event_i   "e", 0, 30
          endin

          instr     1
indx      =         p5
i1        lenarray  gipch
i2        lenarray  giamp
kctrl     linen     giamp[indx%i2]*0dbfs, 0.01, p3, 0.1
asig      oscili    kctrl, cpspch(gipch[indx%i1]+p4)
          outall    asig
idur      =         gauss(0.05)+0.25
          schedule  1, idur, idur*2, p4, int(linrand:i(100))
          endin
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
