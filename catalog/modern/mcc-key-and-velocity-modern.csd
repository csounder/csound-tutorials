<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-key-and-velocity-modern.csd: Read the Key, Read the Touch
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)  // SINE WAVE

instr 1                      // simple beep instrument - can be activated via a connected MIDI keyboard
  cps:i = cpsmidinn(p4)      // with a MIDI keyboard: icps cpsmidi
  // in this example i have called the output variable 'icps'.
  // 'cpsmidi' takes no input arguments.
  // e.g. if A4 is struck icps will equal 440

  iscale:i = 0.2
  amp:i = iscale * p5 / 127  // with a MIDI keyboard: iamp ampmidi iscale
  // the opcode 'ampmidi' outputs a value (in this case called iamp) corresponding to the
  // key velocity of a received note on message.
  // the first ,and only obligatory argument rescales the received velocity value (which would
  // normally be in the range 0-127 to the range 0-iscale, which in this case means that the
  // variable iamp will be within the range 0-10000 depending on how hard
  // i hit the note on the keyboard

  // output opcode amplitude | frequency | function_table
  sig:a = oscili:a(amp, cps, 1)
  outs sig, sig              // send audio output of oscillator to the speakers
endin
</CsInstruments>
<CsScore>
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
