<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-riff-mutator.csd: A Riff that Mutates
; John ffitch. From The Csound Catalog: Books, Concerts and Workshops. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

ib        =         0.2

gir[]     fillarray 0, 1, 2, 3, 4, 5, 6, 7, 8

gil[]     fillarray 0, ib, 1.5*ib, 0.5*ib, 0.5*ib, 0.5*ib, 0.5*ib, 1.5*ib, ib

          schedule  1, 1, 0

gic       =         0
          instr     1999  ; the end
          event_i   "e", 0, 30
          endin

          instr     1
it        =         0
ic        =         1
top:
          if ic>8 goto ending
          schedule  10+gir[ic], it, gil[gir[ic]]
it        +=        gil[gir[ic]]
ic        +=        1
          goto top
ending:

gic       +=        1

; ;;Mutator
          if (gic%5==0) then
ir1       =         rnd(7)
ir1       =         int(ir1)+1
ir2       =         rnd(7)
ir2       =         int(ir2)+1
          if (ir1 != ir2) then
itmp      =         gir[ir1]
gir[ir1]  =         gir[ir2]
gir[ir2]  =         itmp
          endif
          endif
          schedule  1, it, 0
          endin

          instr     11, 12, 13, 14, 15, 16, 17, 18
; ; print p1
; ; print p2
; ; print p3
kl        linseg    0, 0.01, p3-0.11, 0.1, 0
a1        oscil     0.8, 440+p1
          outs      (a1*kl)*5.6, (a1*kl)*5.6
          endin
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
