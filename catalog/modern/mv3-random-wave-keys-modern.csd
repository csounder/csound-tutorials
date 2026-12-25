<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-random-wave-keys-modern.csd: A Random Waveform for Every Key
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 4096, 10, 0, 1)
Tab3@global:i = ftgen(3, 0, 4096, 10, 0, 1, 1)
Tab4@global:i = ftgen(4, 0, 4096, 10, 1, 0, 0, 1)
Tab5@global:i = ftgen(5, 0, 4096, 10, 0, 0, 1, 0, 1)
Tab6@global:i = ftgen(6, 0, 4096, 10, 0, 1, 0, 0, 0, 1)
Tab7@global:i = ftgen(7, 0, 4096, 10, 1, 0, 0, 1, 0, 0, 1)
Tab8@global:i = ftgen(8, 0, 4096, 10, 1, 0, 1, 0, 1, 0, 1, 0, 1)
Tab9@global:i = ftgen(9, 0, 4096, 10, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1)

// Esempio Cap.4.2_oscilmidi_A

instr 1

  amp:i = 0.6 * p5 / 127
  freq:i = cpsmidinn(p4)
  func:i = rnd(8)
  a1:a = poscil:a(amp, freq, func + 1)
  declick:k = linsegr:k(0, 0.1, 1, 0.3, 0.5, 0.2, 0)
  outall (a1 * declick) * 0.61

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
