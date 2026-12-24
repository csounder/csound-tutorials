<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-gate-metro.csd: A Gate with a Clock
; Peter Burgess. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giTempo   init      150

          instr     1
iamp      init      0.5
icps      init      cpsmidinn(p5)
; Calculate hold times of gate
iGateTime init      60 / giTempo
iGateTimeDclk init      iGateTime - 0.1
iGateOn   init      iGateTimeDclk * 0.6
iGateOff  init      iGateTimeDclk - iGateOn
iGateFreq init      1 / iGateTime
; Trigger Gate
ktrig     metro     iGateFreq
kgate     loopxseg  iGateFreq, ktrig, 0, 0, 0.05, iamp, iGateOn, iamp, 0.05, 0, iGateOff, 0
asampl    diskin2   "fox.wav", 1, 0, 1  ; the live input
asampr    diskin2   "fox.wav", 1, 0, 1  ; the live input
          outs      asampl*kgate, asampr*kgate
          endin
</CsInstruments>
<CsScore>
t 0 150
i 1 0 4 0 20
i . + . 0 21
i . + . 0 22
i . + . 0 23
i . + . 0 24
i . + . 0 25
i . + . 0 26
i . + . 0 27
i . + . 0 28
i . + . 0 29
i . + . 0 30
i . + . 0 31
i . + . 0 32
i . + . 0 33
i . + . 0 34
i . + . 0 35
i . + . 0 36
i . + . 0 37
i . + . 0 38
i . + . 0 39
i . + . 0 40
i . + . 0 41
i . + . 0 42
i . + . 0 43
i . + . 0 44
i . + . 0 45
i . + . 0 46
i . + . 0 47
</CsScore>
</CsoundSynthesizer>
