<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bks-golden-swarm.csd: A Swarm on a Golden Scale
; Victor Lazzarini. From The Csound Catalog: Books: Zucco and Lazzarini. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; by Victor Lazzarini

          seed      0
gir       =         (1+sqrt(5))/2  ; golden ratio
icf       =         4000           ; scale centre
          instr     1999           ; the end
          event_i   "e", 0, 30
          endin

          instr     1
idur      =         5              ; max dur
ist       =         .01            ; min start time
istep     =         floor(birnd(28))
iff       =         gir^(istep/9)
iamp      =         p4
ifreq     =         p5*iff
iatt      =         rnd(0.05)
ka        =         expseg:k(0.001, iatt, iamp, p3-iatt, 0.001)
kf        =         expseg:k(ifreq, iatt, ifreq, p3-iatt, ifreq*(1+birnd(.2)))
asig      =         oscili(ka, kf)
          outall    asig
          schedule(1,ist+rnd(ist),rnd(idur),rnd(0.1),p5)
          endin

          schedule(1,0,5,0.1,icf)
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
