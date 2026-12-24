<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bks-phase-operators.csd: Phase Modulation with Your Own Operator
; Victor Lazzarini and others. From The Csound Catalog: Books: Zucco and Lazzarini. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    PmOp, a, kkaiiiij
kmp, kfr, apm, iatt, idec, isus, irel, ifn xin
aph       phasor    kfr
a1        tablei    aph+apm/(2*3.1415927), ifn, 1, 0, 1
a2        madsr     iatt, idec, isus, irel
          xout      a2*a1*kmp
          endop
          instr     1999  ; the end
          event_i   "e", 0, 30
          endin

          instr     1
amod      PmOp      p6, p5, a(0), 0.1, 0.1, 0.5, 0.1
acar      PmOp      p4, p5, amod, 0.01, 0.1, 0.9, 0.1
          outall    acar
          endin

          schedule(1,0,1,0dbfs/2,440,7)
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
