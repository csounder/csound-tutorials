<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-voice-modern.csd: Singing Voice Model
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 256, 1, "impuls20.aiff", 0, 0, 0)  // audio file for the carrier waveform
Tab2@global:i = ftgen(2, 0, 256, 10, 1)  // sine wave for the vibrato waveform

instr 1

  amp:k = p4
  phon:k = p5
  sig:a = voice(amp, 200, phon, 0.488, 0, 1, 1, 2)
  outs sig * 2.2, sig * 2.2

endin
</CsInstruments>
<CsScore>
// ampl phoneme
i 1 0 2 0.8    1
i 1 + . 0.6    2
i 1 + . 1.8    3
i 1 + . 15.0   4
i 1 + . 0.05   5
i 1 + . 0.06   6
i 1 + . 0.03   7
i 1 + . 0.0002 8
i 1 + . 0.1    9
i 1 + . 0.5    10
i 1 + . 100    11
i 1 + . 0.03   12
i 1 + . 0.04   13
i 1 + . 0.04   14
i 1 + . 0.04   15

e
</CsScore>
</CsoundSynthesizer>
