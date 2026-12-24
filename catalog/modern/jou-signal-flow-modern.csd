<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-signal-flow-modern.csd: Signal Flow Graph
// Michael Gogins. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Initialize the global variables.

// Connect up instruments and effects to create the signal flow graph.

connect "SimpleSine", "leftout", "Reverberator", "leftin"
connect "SimpleSine", "rightout", "Reverberator", "rightin"

connect "Moogy", "leftout", "Reverberator", "leftin"
connect "Moogy", "rightout", "Reverberator", "rightin"

connect "Reverberator", "leftout", "Compressor", "leftin"
connect "Reverberator", "rightout", "Compressor", "rightin"

connect "Compressor", "leftout", "Soundfile", "leftin"
connect "Compressor", "rightout", "Soundfile", "rightin"

// Turn on the "effect" units in the signal flow graph.

alwayson "Reverberator", 0.91, 12000
alwayson "Compressor"
alwayson "Soundfile"

// Define instruments and effects in order of signal flow.
instr 1999  // the end
  event_i "e", 0, 12
endin

instr SimpleSine
  // Default values:   p1  p2  p3  p4  p5  p6  p7  p8  p9  p10
  pset 0, 0, 10, 0, 0, 0, 0.5
  attack:i = 0.015
  decay:i = 0.07
  sustain:i = p3
  irelease:i = 0.3
  p3 = attack + decay + sustain + irelease
  damping:a = linsegr:a(0.0, attack, 1.0, decay + sustain, 1.0, irelease, 0.0)
  iHz:i = cpsmidinn(p4)
  // Rescale MIDI velocity range to a musically usable range of dB.
  amplitude:i = ampdb(p5 / 127 * 15.0 + 60.0)
  // Use ftgenonce instead of ftgen, ftgentmp, or f statement.
  cosine:i = ftgenonce(0, 0, 65537, 11, 1)
  aoscili:a = oscili:a(amplitude, iHz, cosine)
  aadsr:a = madsr:a(attack, decay, 0.6, irelease)
  signal:a = aoscili * aadsr
  left:a, right:a pan2 signal, p7
  // Stereo audio output to be routed in the orchestra header.
  outleta "leftout", left
  outleta "rightout", right
endin

instr Moogy
  // Default values:   p1  p2  p3  p4  p5  p6  p7  p8  p9  p10
  pset 0, 0, 10, 0, 0, 0, 0.5
  attack:i = 0.003
  sustain:i = p3
  irelease:i = 0.05
  p3 = attack + sustain + irelease
  damping:a = linsegr:a(0.0, attack, 1.0, sustain, 1.0, irelease, 0.0)
  iHz:i = cpsmidinn(p4)
  // Rescale MIDI velocity range to a musically usable range of dB.
  amplitude:i = ampdb(p5 / 127 * 20.0 + 60.0)
  // Use ftgenonce instead of ftgen, ftgentmp, or f statement.
  sine:i = ftgenonce(0, 0, 65537, 10, 1)
  signal:a = vco(amplitude, iHz, 1, 0.5, sine)
  fco:k = line:k(2000, p3, 200)
  rez:k = 0.8
  signal = moogvcf(signal, fco, rez, 100000)
  signal = signal * damping
  left:a, right:a pan2 signal, p7
  // Stereo audio output to be routed in the orchestra header.
  outleta "leftout", left
  outleta "rightout", right
endin

instr Reverberator
  // Stereo input.
  leftin:a = inleta("leftin")
  rightin:a = inleta("rightin")
  idelay:i = p4
  cutoff:i = p5
  left:a, right:a reverbsc leftin, rightin, idelay, cutoff
  // Stereo output.
  outleta "leftout", left
  outleta "rightout", right
endin

instr Compressor
  // Stereo input.
  leftin:a = inleta("leftin")
  rightin:a = inleta("rightin")
  threshold:k = 25000
  comp1:i = 0.5
  comp2:i = 0.763
  rtime:i = 0.1
  ftime:i = 0.1
  leftout:a = dam(leftin, threshold, comp1, comp2, rtime, ftime)
  rightout:a = dam(rightin, threshold, comp1, comp2, rtime, ftime)
  // Stereo output.
  outleta "leftout", leftout
  outleta "rightout", rightout
endin

instr Soundfile
  // Stereo input.
  leftin:a = inleta("leftin")
  rightin:a = inleta("rightin")
  outs leftin / 4369, rightin / 4369
endin
</CsInstruments>
<CsScore>
i 1999 0 12  // stops after 12 seconds

// It is not necessary to activate "effects" or create f-tables in the score!
// Overlapping notes create new instances of instruments with proper connections.

i "SimpleSine" 1 5 60 85
i "SimpleSine" 2 5 64 80
i "Moogy"      3 5 67 75
i "Moogy"      4 5 71 70
</CsScore>
</CsoundSynthesizer>
