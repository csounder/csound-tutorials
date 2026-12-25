<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rcb-sine-follows-drums-modern.csd: A Sine Wave Follows a Drum Loop
// Unknown author. From The Csound Catalog: Processing Studies. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 10, 1)

instr 1
  a1:a = soundin("dl_break1.aif")
  outall a1 * 0.71
endin

// Instrument #2 - have another waveform follow the WAV file.
instr 2
  // Follow the WAV file.
  as:a = soundin("dl_break1.aif")
  af:a = follow(as, 0.01)

  // Use a sine waveform.
  as = oscil:a(4000, 440, 1)
  // Have it use the amplitude of the followed WAV file.
  a1:a = balance(as, af)

  outall a1 * 0.71
endin

// follow.orc
</CsInstruments>
<CsScore>
i 1 0 4
i 2 5 4
e
</CsScore>
</CsoundSynthesizer>
