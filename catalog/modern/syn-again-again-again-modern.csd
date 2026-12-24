<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-again-again-again-modern.csd: Again and Again, Each with Its Own Echo
// Joachim Heintz and Rory Walsh. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// by joachim heintz and rory walsh

gWave@global:i = ftgen(0, 0, 1024, 10, 1, 0.5, 0.25)

instr again
  instance:i = p4
  // reset the duration of this instance
  Dur:i = rnd31:i(5, 3)                   // shorter values are more probable
  Dur = abs(Dur) + 0.2
  p3 = Dur
  // trigger the effect instrument of this instance
  event_i "i", "fx_processor", 0, Dur, instance
  // print the status quo
  Time:k = times:k()
  // make sound
  amp:i = active:i(1)                     // scale amplitudes
  Oct:i = random:i(5, 10)                 // find pitch
  Env:a = transeg:a(0, 0.02, 0, 1 / amp, p3 - 0.02, -6, 0) // output envelope
  Send:a = poscil:a(Env, cpsoct(Oct), gWave) // audio signal
  // send signal to effect instrument
  Sbus:S = sprintf("audio_%d", instance)  // create unique software bus
  chnset Send / 2, Sbus                   // send audio on this bus
  // get the last k-cycle of this instance and trigger the successor in it
  Last:k = release()
  schedkwhen (Time < 38 ? Last : 0), 0, 0, "again", 0, 1, instance + 1
endin

instr fx_processor
  // apply feedback delay to the above instrument
  which:i = p4                            // receive instance number ...
  Sbus:S = sprintf("audio_%d", which)     // ... and related software bus
  udio:a = chnget:a(Sbus)                 // receive audio on this bus
  rvbtim:i = random:i(1, 5)               // find reverb time
  p3 = p3 + rvbtim                        // adjust instrument duration
  ltptmL:i = random:i(0.1, 0.5)           // find looptime left ...
  ltptmR:i = random:i(0.1, 0.5)           // ...and right
  ipan:i = random:i(0, 1)                 // pan and ...
  mix:i = random:i(0, 1)                  // ... mix audio
  aL:a, aR:a pan2 udio, ipan              // create stereo
  wetL:a = comb(aL, rvbtim, ltptmL)       // comb filter
  wetR:a = comb(aR, rvbtim, ltptmR)
  outL:a = ntrpol:a(aL, wetL, mix)        // wet-dry mix
  outR:a = ntrpol:a(aR, wetR, mix)
  outs (outL / 2) * 2.8, (outR / 2) * 2.8
endin
</CsInstruments>
<CsScore>
i "again" 0 1 1
</CsScore>
</CsoundSynthesizer>
