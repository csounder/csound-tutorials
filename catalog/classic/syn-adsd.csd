<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-adsd.csd: An Envelope with a Gate
; Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    ADSD, k, iiiik
imax, iatt, idec, isus, ktrig xin

ktime     init      0
kv        init      0
iper      =         1/kr

          if (ktrig == 1) then
ktime     =         ktime + iper
          if ktime < iatt then
kt        =         iatt
kv        =         imax
          else
kt        =         idec
kv        =         isus
          endif
          else
kv        =         0
ktime     =         0
          endif

kenv      portk     kv, kt
          xout      kenv

          endop

          instr     1

ktrig     init      1
kti       timeinsts

          if kti < 2 then
ktrig     =         1
          elseif kti < 4 then
ktrig     =         0
          elseif kti < 6 then
ktrig     =         1
          else
ktrig     =         0
          endif

k1        ADSD      1, 0.01, 0.1, 0.8, ktrig
a1        vco2      k1, 440

          outall    a1
          endin
</CsInstruments>
<CsScore>
i 1 0 7
</CsScore>
</CsoundSynthesizer>
