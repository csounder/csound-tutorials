<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bks-mass-spring-opcode.csd: One Mass, One Spring
; Victor Lazzarini and others. From The Csound Catalog: Books: Zucco and Lazzarini. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    Masspring, a, aiii
          setksmps  1
ad, ik, idp, ims xin
av        init      0
ax        init      0
ih        =         1/sr
ac        =         -(ik*ax+ad)/ims
av        =         idp*av+ac*ih
ax        =         ax+av*ih
          xout      ax
          endop
          instr     1999  ; the end
          event_i   "e", 0, 30
          endin

          instr     1
asig      =         p4
ifr       =         p5
idp       =         p6
ik        =         1.9
im        =         ik*(1/(2*3.1415927*ifr))^2
ams       Masspring asig, ik, idp, im
          outall    dcblock(ams)
asig      =         0
          endin

          schedule(1,0,5,0dbfs/2,440,0.9999)
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
