<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-tap-tempo-modern.csd: Tap the Tempo
// Iain McCurdy. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gTime@global:k init 1                    // initialise variable for time gap between key presses
gDlyTim@global:k init 1                  // initialise delay time variable used in the delay effect in instr 4

instr 1                                  // MIDI triggered instrument - receives 'taps'
  event_i "i", p1 + 2, 0, 0.001, i(gTime) // trigger tempo calculating instrument
  event_i "i", p1 + 1, 0, -1             // start 'timer' instrument (-1 duration indicates a monphonic held note)

  turnoff                                // turnoff this instrument immediately
endin

instr 2                                  // timer to measure time gap between key presses
  gTime = timeinsts()                    // timeinsts OUTPUTS THE TIME SINCE THE START OF THE THIS NOTE BEING TRIGGERED
endin

instr 3                                  // calculate current tempo based on time gap between the last two key presses
  gDlyTim init p4                        // set delay time (for delay effect in instr 4) to current time gap value
  iTempo:i = 60 / p4                     // derive tempo from time gap

endin

instr 4                                  // delay instrument - takes live audio in as its input
  MaxDlyTim:i = 10                       // initialise variable for maximum delay time
  DlyTim:k = limit:k(gDlyTim, 0.001, MaxDlyTim) // limit delay time to prevent crashes

  in1:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  Feedback:a init 0                      // initialise feedback signal for first k pass
  Buffer:a delayr MaxDlyTim              // define audio buffer for delay
  Tap:a = deltap3(DlyTim)                // read audio from a delay tap from within this buffer
  delayw in1 + (Feedback)                // write audio into the delay buffer (mixture of live in and feedback loop)
  Feedback = Tap * 0.5                   // define the audio feedback signal for the next k pass
  outs (Tap + in1) * 0.5, (Tap + in1) * 0.5 // send audio to outputs (and attenuate)
endin
</CsInstruments>
<CsScore>
i 1 0 0.001  // INSTR 1 (SHORT NOTE)
i 4 0 36  // INSTR 4 (DELAY) PLAYS FOR 1 HOUR
</CsScore>
</CsoundSynthesizer>
