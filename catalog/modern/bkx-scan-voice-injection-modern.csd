<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-scan-voice-injection-modern.csd: FM with a Waveform that Hears a Voice
// Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, 7, 0, 64, 0, 64, 0)
Tab2@global:i = ftgen(2, 0, 128, -7, 1, 128, 1)
Tab3@global:i = ftgen(3, 0, 16384, -23, "circularstring-128")
Tab4@global:i = ftgen(4, 0, 128, -7, 0, 64, 2, 64, 0)
Tab5@global:i = ftgen(5, 0, 128, -7, 1, 128, 1)
Tab6@global:i = ftgen(6, 0, 128, -7, -.0, 128, .0)
Tab7@global:i = ftgen(7, 0, 128, -7, 0, 128, 128)
Tab8@global:i = ftgen(8, 0, 128, 10, 1)

// FM instrument with scanned wavetable as source f8
instr 1
  i1:i = cpsmidinn(p4)
  a1:a = foscili(5000, i1, 1, 1, 0.01, 8)
  // a2 foscili 2000, i1/2, 1, .5, .01, 8
  // a1 oscil3 2000, i1, 8

  outall a1 / 148945
endin

// Vibrating structure with audio injection
instr 2
  a0:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  a0 = a0 * 32768
  a00:a = a0
  // a0 soundin "sp_hamlet.aif"
  a0 = a0 / 32000
  scanu 1, 0.01, 6, 2, 3, 4, 5, 2, 0.01, 0.1, -0.05, 0.1, 0.5, 0, 0, a0, 0, -8
endin
</CsInstruments>
<CsScore>
// Initial condition
// Masses
// Spring matrix
// Centering force
// Damping
// Initial velocity
// Trajectory
// sine

i 2 0 14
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
</CsScore>
</CsoundSynthesizer>
