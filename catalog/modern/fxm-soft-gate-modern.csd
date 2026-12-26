<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-soft-gate-modern.csd: Noise Gate
// Iain McCurdy. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gExp1@global:i = ftgen(0, 0, 129, -25, 0, 0.0001, 128, 1.0) // table for exp slider

instr 1
  kgain:k init 0.65                    // Input gain control, 0 to 5
  att:k init 0.004                     // Attack time, 0.0001 to 2
  rel:k init 0.036                     // Release time, 0.0001 to 2
  thresh:k = 0.75                      // Gate threshold, 0 to 1
  thresh = tablei:k(thresh, gExp1, 1)

  aL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  aR:a = aL
  aL = aL * kgain                      // audio signals are scaled by the fltk gain control
  aR = aR * kgain                      // audio signals are scaled by the fltk gain control
  afollow:a = follow2(aL, att, rel)    // create a amplitude following unipolar signal
  kfollow:k = downsamp(afollow)        // downsample to create a k-rate version of the amplitude following signal
  meter:k = portk(kfollow, 0.05)       // smooth the movement of the amplitude following signal - this will make the meters easier to view
  trig:k = changed(meter)              // if the ampliude following signal changes generate a trigger signal (a momentary '1' value)
  if trig == 1 then

  endif

  gate:k = (kfollow < thresh ? 0 : 1)  // create a gate signal (either 1 or zero depending upon comparison with the threshold value
  gate = port(gate, 0.01)              // smooth the opening and closing of the gate to prevent clicks
  outs aL * gate, aR * gate            // send audio to the outputs and apply the gating signal
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 1 0 30  // INSTRUMENT 1 PLAYS FOR 1 HOUR (AND KEEPS PERFORMANCE GOING)
</CsScore>
</CsoundSynthesizer>
