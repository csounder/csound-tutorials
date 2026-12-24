<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-trigger-gate-k-modern.csd: A Gate That Changes Its Length
// Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode TriggerToGatek(trig:k, dur:k, imax:i):k
  dlytrig:k = vdelayk(trig, dur, imax)
  gate:k = samphold:k(trig, trig + dlytrig)
  xout gate
endop

instr 1
  trig:k = metro(5)                          // simple trigger
  imax:i = 1                                 // maximum gate duration
  dur:k = randomi:k(0.005, 0.15, 1)          // gate durations (random changing)
  kgate:k = TriggerToGatek(trig, dur, imax)  // call UDO
  agate:a = interp(kgate)                    // interpolate
  sig:a = poscil:a(0.1 * agate, 300, -1)     // pulse a sine wave
  outs sig * 8.5, sig * 8.5
endin
</CsInstruments>
<CsScore>
i 1 0 36
e
</CsScore>
</CsoundSynthesizer>
