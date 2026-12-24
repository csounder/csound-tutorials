<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-gate-basic-modern.csd: A Simple Gate
// Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// this is a necessary definition,
// otherwise amplitude will be -32768 to 32767

instr 1
  Sig:a = diskin:a("fox.wav", 1)  // read sound file
  kRms:k = rms(Sig)               // scan rms
  Threshold:i = 0.1               // rms threshold
  kGate:k = kRms > Threshold ? 1 : 0 // gate either 1 or zero
  aGate:a = interp(kGate)         // interpolate to create smoother on->off->on switching
  Sig = Sig * aGate               // multiply signal by gate
  outs Sig * 0.85, Sig * 0.85     // send to output
endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
