<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-wood-drum-modern.csd: FM Wood Drum
// Garth Molyneux. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab2@global:i = ftgen(2, 0, 513, 7, 0, 513, 1)
Tab3@global:i = ftgen(3, 0, 513, 7, 1, 513, 0)
Tab4@global:i = ftgen(4, 0, 513, 5, .001, 513, 1)
Tab5@global:i = ftgen(5, 0, 513, 5, 1, 513, .001)

// FM wood drum orchestra file
// p3 = duration        p4 = amplitude
// p5 = pitch in PCH

instr 1
  dur:i = 0.18
  if p3 < 0.18 igoto reset
  igoto index
reset:
  dur = p3
index:
  ndx:k = envlpx:k(1, 0.001, 0.002, 0.001, 2, 1, 0.001)
  amp:k = envlpx:k(p4, 0.001, dur, (dur * 0.92), 2, 1, 0.001)
  sig:a = foscili(amp, cpspch(p5), 1, 4.5, ndx, 1)
  outall sig
endin
</CsInstruments>
<CsScore>
// FM WOOD DRUM SCORE FILE
// SINE WAVE
// LINEAR RISE
// LINEAR FALL
// EXPONENTIAL RISE
// EXPONENTIAL RISE
// INSTRUMENT CARDS
i 1 0.00 0.12 .854 8.11
i 1 0.50 0.12 .854 8.10
i 1 1.50 0.12 .854 9.05
e
</CsScore>
</CsoundSynthesizer>
