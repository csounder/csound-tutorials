<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-three-byte-tune-modern.csd: Even Finer: Three Controllers
// Unknown author. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  // This example expects MIDI controller input on channel 1
  // run, play a note and move your midi controllera 1, 7, and 10 to see results
  ctlno1:i = 21  // = midi mod wheel (course tuning)
  ctlno2:i = 22  // = midi volume (fine tuning)
  ctlno3:i = 23  // = midi pan (extremely fine tuning)

  // this defines the range of detune multiplier
  imin:i = 1
  imax:i = 4

  // read all 3 controllers, ranged with the min/max
  Tune:k = midic21:k(ctlno1, ctlno2, ctlno3, imin, imax)

  // generate tones
  sig:a = oscili:a((p5 / 127 * 0dbfs), cpsmidinn(p4) * Tune)
  ref:a = oscili:a((p5 / 127 * 0dbfs), cpsmidinn(p4))

  // combine detuned tone and reference tone
  // creates a beat effect from the detune
  sig = (sig + ref) * 0.5

  outs sig * 0.68, sig * 0.68
endin
</CsInstruments>
<CsScore>
// run for 20 seconds

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
