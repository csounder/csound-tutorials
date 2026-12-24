<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-trigger-gate-modern.csd: From a Trigger to a Gate
// Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode TriggerToGatei(trig:k, dur:i):k
  dlytrig:k = delayk(trig, dur)
  gate:k = samphold:k(trig, trig + dlytrig)
  xout gate
endop

instr 1
  trig:k = metro(5)                       // simple trigger
  imax:i = 1                              // maximum gate duration
  dur:i = p4                              // gate durations (from score)
  kgate:k = TriggerToGatei(trig, dur)     // call UDO
  agate:a = interp(kgate)                 // interpolate
  sig:a = poscil:a(0.1 * agate, 300, -1)  // pulse a sine wave
  outs sig * 8.5, sig * 8.5
endin
</CsInstruments>
<CsScore>
i 1 0 3 0.1
i 1 4 3 0.01
i 1 8 3 0.19
e
</CsScore>
</CsoundSynthesizer>
