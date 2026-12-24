<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bks-adsr-with-ktrig.csd: An ADSR Written as an Opcode
; Victor Lazzarini and others. From The Csound Catalog: Books: Zucco and Lazzarini. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    ADSR, k, kiikik
kmax, iatt, idec, ksus, irel, ktrig xin
          xtratim   irel
ktime     init      0
kv        init      0
iper      =         1/kr
          if (ktrig == 1) then
ktime     =         ktime + iper
          if ktime < iatt then
kt        =         iatt
kv        =         kmax
          else
kt        =         idec
kv        =         ksus
          endif
          else
kt        =         irel/8
kv        =         0
ktime     =         0
          endif
kenv      portk     kv, kt
          xout      kenv
          endop
          instr     1999  ; the end
          event_i   "e", 0, 30
          endin

          instr     1
ktrig     =         (release() == 1 ? 0 : 1)
iatt1     =         0.01
idec1     =         0.1
isus1     =         0.8
irel1     =         0.1
kenv1     ADSR      p4, iatt1, idec1, isus1, irel1, ktrig
iatt2     =         0.1
idec2     =         0.2
isus2     =         0.4
irel2     =         0.05
kenv2     ADSR      1, iatt2, idec2, isus2, irel2, ktrig
a1        vco2      0dbfs/3, p5
a2        vco2      0dbfs/3, p5*1.005
a3        vco2      0dbfs/3, p5*.995
a4        moogladder a1+a2+a3, p5*6*(1+kenv2), 0.7
          outall    (a4*kenv1)*2.4
          endin

i1        =         0
          while i1 < 12 do
          schedule(1,i1,1,i1/12,cpspch(8+i1/100))
i1        +=        1
          od
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
