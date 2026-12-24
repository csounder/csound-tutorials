<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-gate-metro-modern.csd: A Gate with a Clock
// Peter Burgess. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gTempo@global:i = 150

instr 1
  amp:i = 0.5
  cps:i = cpsmidinn(p5)
  // Calculate hold times of gate
  GateTime:i = 60 / gTempo
  GateTimeDclk:i = GateTime - 0.1
  GateOn:i = GateTimeDclk * 0.6
  GateOff:i = GateTimeDclk - GateOn
  GateFreq:i = 1 / GateTime
  // Trigger Gate
  trig:k = metro(GateFreq)
  gate:k = loopxseg(GateFreq, trig, 0, 0, 0.05, amp, GateOn, amp, 0.05, 0, GateOff, 0)
  sampl:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  sampr:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  outs sampl * gate, sampr * gate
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
