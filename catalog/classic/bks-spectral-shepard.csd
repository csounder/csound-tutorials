<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bks-spectral-shepard.csd: Risset's Endless Glissando, in Ten Lines
; Victor Lazzarini. From The Csound Catalog: Books: Zucco and Lazzarini. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; by Victor Lazzarini

ioct      =         -10
ifa       =         ftgen(0, 0, 16384, 20, 6, 1, 0.8)
iff       =         ftgen(0, 0, 16384, -5, 1, 16384, 2^(-ioct))
          instr     1999  ; the end
          event_i   "e", 0, 30
          endin

          instr     1
at        =         line:a(0, p3, 1)+p8
          outall    oscili(p4*tablei:a(at, p6, 1, 0, 1), p5*tablei:a(at, p7, 1, 0, 1))
          endin

          instr     2
a1        =         oscili(p4, 1/p3, p6, p8)
a2        =         oscili(p5, 1/p3, p7, p8)
          outall    oscili(a1, a2)
          endin

idur      =         120
ifmx      =         10
icnt      =         0
insts     =         abs(ioct)
          while icnt < insts do
          schedule(1,0,idur,0dbfs/2,ifmx,ifa,iff,icnt/insts)
          icnt+=1
          od
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
