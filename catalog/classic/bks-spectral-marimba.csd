<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bks-spectral-marimba.csd: Chord for a Bar
; Victor Lazzarini. From The Csound Catalog: Books: Zucco and Lazzarini. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; by Victor Lazzarini

imin      =         .001
gifa      =         ftgen(0, 0, 16384, 5, 1, 16384, imin)
          instr     1999  ; the end
          event_i   "e", 0, 30
          endin

          instr     1
idur[]    fillarray 1, .2, .15, .05
ifr[]     fillarray 1, 5.1, 6.95, 13.3
iamp[]    fillarray 1, 0.1, 0.05, 0.01
itot      =         800/p5
icnt      =         0
insts     =         lenarray(idur)
          while icnt < insts do
          schedule(2,0,idur[icnt]*itot,iamp[icnt]*p4,ifr[icnt]*p5,gifa)
          icnt+=1
          od
          endin

          instr     2
at        =         line:a(0, p3, 1)
          outall    oscili(p4*table:a(at, p6, 1), p5)
          endin

          schedule(1,0,5,.25,cpsmidinn(60))
          schedule(1,0,5,.25,cpsmidinn(63))
          schedule(1,0,5,.25,cpsmidinn(67))
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
