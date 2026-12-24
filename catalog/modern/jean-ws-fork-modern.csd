<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jean-ws-fork-modern.csd: Split a Sound into Four Bands
// Jeanette C. From The Csound Catalog: Jeanette C. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode m_ws_fork(Input:a, Cross1:k, kCross2:k, Cross3:k):(a, a, a, a)

  // Initialisation and setup
  // Set up the output audio
  Band1:a init 0
  Band2:a init 0
  Band3:a init 0
  Band4:a init 0

  // Save guard the crossover points
  Cross1 = limit:k(Cross1, 80, 200)
  kCross2 = limit:k(kCross2, 400, 800)
  Cross3 = limit:k(Cross3, 1200, 6000)

  // Calculate the centre frequencies and bandwidths for band 3 and 4
  Centre2:k = (Cross1 + kCross2) / 2
  Centre3:k = (kCross2 + Cross3) / 2
  Width2:k = (kCross2 - Cross1)
  Width3:k = (Cross3 - kCross2)

  // Process the input through the filters
  Band1 = butterlp(Input, Cross1)
  Band2 = butterbp(Input, Centre2, Width2)
  Band3 = butterbp(Input, Centre3, Width3)
  Band4 = butterhp(Input, Cross3)

  // Output the audio bands
  xout Band1, Band2, Band3, Band4
endop

// LOOK In this instrument we use the m_ws_fork. We slowly blend from the
// original oscillator to the processed version
// This instrument has the following parameters:
// p4 = iPitch (pitch of the played note)
instr Play
  // Copy the parameters to meaningful variable names
  iPitch:i = p4          // Pitch of the oscillator

  // Create a constant sawtooth with just a bit of an attack/decay to avoid
  // clicking
  AmpEnv:k = linseg:k(0, 0.01, 1, (p3 - 0.11), 1, 0.1, 0) * 0.5
  Oscillator:a = vco2(AmpEnv, iPitch)

  // LOOK Set up the parameters for m_ws_fork
  Crossover1:k init 200  // first crossover at 200Hz
  Crossover2:k init 500  // second crossover at 500Hz
  Crossover3:k init 1500 // Third crossover at 1500Hz

  // Now we process the audio
  Band1:a, Band2:a, Band3:a, Band4:a m_ws_fork Oscillator, Crossover1, Crossover2, Crossover3

  // Now we mix the four  bands together
  Merge:a = Band1 + Band2 + Band3 + Band4

  // Now we use ntrpol to change the mix balance between the raw oscillator
  // and the merged output of m_ws_fork. We use linseg to achieve the following
  // automation: 1/3 of running time oscillator only, 1/3 blend over, 1/3
  // aMerge only
  Mix:k = linseg:k(0, p3 / 3, 0, p3 / 3, 1, p3 / 3, 1)
  aOut:a = ntrpol:a(Oscillator, Merge, Mix)

  // Output the audio
  outs aOut, aOut
endin

// LOOK In this instrument we use the outputs of m_ws_fork creatively
// No parameters
instr Rhythm
  // Create a minimal envelope to avoid clicking and leave a bit of
  // silence, so the reverb can ring out
  Env:a = linseg:a(0, 0.01, 1, (p3 - 4.11), 1, 0.1, 0, 4, 0)

  // Now create a simple sawtooth oscillator at 55Hz (low A) and  apply the
  // envelope
  Oscillator:a = vco2(0.3, 55)
  Oscillator *= Env

  // LOOK Now we set up m_ws_fork
  Cross1:k init 150      // Lowest crossover at 150Hz

  // The next one moves around with a simple LFO, don't worry, if you don't
  // understand it
  // It goes from 300 to 500 at a rate of 1/2Hz
  kCross2:k = oscil:k(100, 0.5, -1) + 400
  Cross3:k init 1800     // The highest crossover is fixed at 1800Hz

  // Now split the oscillator into the bands
  Band1:a, Band2:a, Band3:a, Band4:a m_ws_fork Oscillator, Cross1, kCross2, Cross3

  // Now we get creative and do something different to every band
  // The bass we rhythmically gate with a sawtooth
  BassLFO:a = vco2(0.5, 1) + 0.5
  Bass:a = Band1 * BassLFO

  // Bands 2 and 3 are panned and their volume is slowly modulated by more
  // LFOs, don't worry, if you don't understand it here
  Band2VolLFO:k = oscil:k(0.5, 1 / 3, -1, 0) + 0.5
  Band3VolLFO:k = oscil:k(0.5, 1 / 3, -1, 0.5) + 0.5
  Band2PanLFO:k = oscil:k(0.5, 0.75, -1, 0) + 0.5
  Band3PanLFO:k = oscil:k(0.5, 0.7, -1, 0.25) + 0.5
  Band2L:a, Band2R:a pan2 (Band2 * Band2VolLFO), Band2PanLFO
  Band3L:a, Band3R:a pan2 (Band3 * Band3VolLFO), Band3PanLFO

  // Apply another volume LFO to the highest band and put it through a reverb.
  // We will use Csound's reverbsc
  HiVolLFO:a = vco2(0.5, 3) + 0.5
  // Apply the LFO to the highest band
  Band4 *= HiVolLFO
  // Set up the reverb
  Feedback:k init 0.95   // a long reverb
  Highcut:k init 5000    // lowpass filter the reverb at 5000Hz
  ReverbL:a, ReverbR:a reverbsc Band4, Band4, Feedback, Highcut

  // Mix all processed outputs together
  OutL:a = Bass + Band2L + Band3L + ReverbL + Band4
  OutR:a = Bass + Band2R + Band3R + ReverbR + Band4

  // Output the audio
  outs OutL, OutR
endin
</CsInstruments>
<CsScore>
// LOOK Here we play sustained notes
// The instrument has the following parameters:
// i"InstrumentName" StartTime NoteLength PitchInHz
i "Play"   0    10 110
i "Rhythm" 10.2 16
e
</CsScore>
</CsoundSynthesizer>
