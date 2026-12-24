<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-synth-with-gain-modern.csd: A Synth with One Knob
// Unknown author. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // function table one.

// sr is set by the host

instr 1
  kGain:k init 0.5                                       // gain, 0 to 1
  Env:a = linenr:a((p5 / 127 * 0dbfs), 0.1, 0.25, 0.01)  // envelope
  a1:a = oscili:a(Env, cpsmidinn(p4), 1)                 // oscillator, reading funtion table 1
  outs (a1 * kGain) * 0.68, (a1 * kGain) * 0.68          // outputs, multiplied by gain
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
