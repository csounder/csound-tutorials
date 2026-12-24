<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-05e02-modern.csd: A Room from reverbsc
// Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Example by Iain McCurdy

zakinit 1, 1                // initialize zak space (one a-rate and one k-rate variable. We will only be using the a-rate variable)

instr 1                     // sound generating instrument (sparse noise bursts)
  Env:k = loopseg(0.5, 0, 0, 1, 0.003, 1, 0.0001, 0, 0.9969, 0) // amplitude envelope: a repeating pulse
  Sig:a = pinkish(Env)      // pink noise. pulse envelope applied
  outs Sig, Sig             // send audio to outputs
  RvbSendAmt:i = 0.4        // reverb send amount (try range 0 - 1)
  zawm Sig * RvbSendAmt, 1  // write to zak audio channel 1 with mixing
endin

instr 5                     // reverb - always on
  InSig:a = zar(1)          // read first zak audio channel
  Fblvl:k init 0.85         // feedback level - i.e. reverb time
  Fco:k init 7000           // cutoff frequency of a filter within the feedback loop
  RvbL:a, RvbR:a reverbsc InSig, InSig, Fblvl, Fco // create reverberated version of input signal (note stereo input and output)
  outs RvbL, RvbR           // send audio to outputs
  zacl 0, 1                 // clear zak audio channels
endin
</CsInstruments>
<CsScore>
i 1 0 10  // noise pulses (input sound)
i 5 0 12  // start reverb
e
</CsScore>
</CsoundSynthesizer>
