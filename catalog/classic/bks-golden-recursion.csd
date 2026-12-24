<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bks-golden-recursion.csd: Golden Partials
; Victor Lazzarini. From The Csound Catalog: Books: Zucco and Lazzarini. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0
          instr     1999  ; the end
          event_i   "e", 0, 30
          endin

          instr     1
idur      =         20
iamp      =         ampdbfs(p4)/p6
ifreq     =         cpsmidinn(p5)*p6
          if ifreq<=sr/4 then
iatt      =         p6*0.005
ka        =         expseg:k(0.001, iatt, iamp, p3-iatt, 0.001)
kf        =         expseg:k(ifreq*(1+birnd(.3)), p3, ifreq*(1+birnd(.5)))
asig      =         oscili(ka, kf)
          outall    asig
          schedule(1,rnd(.05),rnd(idur),p4,p5,p6+(1+sqrt(5))/2)
          endif
          endin

          schedule(1,0,20,-6,60,1)
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
