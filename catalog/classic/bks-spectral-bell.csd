<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bks-spectral-bell.csd: A Bell from Ten Partials
; Victor Lazzarini. From The Csound Catalog: Books: Zucco and Lazzarini. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; by Victor Lazzarini

          instr     1999  ; the end
          event_i   "e", 0, 30
          endin

          instr     1
at        =         line:a(0, p3, 1)
          outall    (oscili(p4*table:a(at, p6, 1), p5))*2.4
          endin

imin      =         .001
ifa       =         ftgen(0, 0, 16384, 5, 1, 16384, imin)
idur[]    fillarray 1, .9, .7, .6, .2, .1, .07, .05, .03, .01
ifr[]     fillarray 120, 95, 97, 176, 250, 300, 610, 755, 933, 1020
iamp[]    fillarray 1, 0.5, 0.9, 0.3, 0.4, 0.6, 0.2, 0.1, 0.15, 0.05
itot      =         20
icnt      =         0
insts     =         lenarray(idur)
          while icnt < insts do
          schedule(1,0,idur[icnt]*itot,iamp[icnt]*0dbfs/insts,ifr[icnt],ifa)
          icnt+=1
          od
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
