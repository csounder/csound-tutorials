<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-risset-flute-keys-modern.csd: Risset's Flute, No. 100
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 9, 1, 1, 0)  // FUNDAMENTAL
Tab2@global:i = ftgen(2, 0, 512, 10, 1, .2, .08, .07)  // FOUR HARMONICS
Tab3@global:i = ftgen(3, 0, 512, 10, 1, .4, .2, .1, .1, .05)  // SIX HARMONICS
Tab4@global:i = ftgen(4, 0, 512, 7, 0, 1, 0, 49, .2, 90, .6, 40, .99, 25, .9, 45, .5, 50, .25, 50, .12, 50, .06, 50, .02, 62, 0)
Tab5@global:i = ftgen(5, 0, 512, 7, 0, 1, 0, 49, .2, 100, .6, 50, .99, 150, .2, 162, 0)
Tab6@global:i = ftgen(6, 0, 512, 7, 0, 1, 0, 49, .2, 200, .5, 100, .2, 162, 0)
Tab7@global:i = ftgen(7, 0, 512, 7, 0, 1, 0, 79, .5, 60, .5, 20, .99, 120, .4, 140, .6, 92, 0)
Tab8@global:i = ftgen(8, 0, 512, 7, 0, 1, 0, 149, .4, 200, .99, 50, .5, 50, .24, 62, 0)
Tab9@global:i = ftgen(9, 0, 512, 7, 0, 1, .895, 511, .99)
Tab10@global:i = ftgen(10, 0, 512, 7, 0, 1, .99, 511, .99)
Tab12@global:i = ftgen(12, 0, 512, 9, 1, .26, 0)
Tab13@global:i = ftgen(13, 0, 512, 9, 1, .3, 0)

ga1@global:a init 0

// flute-like #100

instr 1

  note:k = cpsmidinn(p4)
  iveloc:i = 1 * p5 / 127
  gate:k = linenr:k(iveloc / 2, 0, 0.2, 0.01)

  i1:i = 0.74

  k1:k = randi:k((800 * 0.01), 5)
  k1 = k1 + 800
  k2:k = oscil:k(k1, 1 / 0.24, 12)
  k2 = k2 + i1
  k3:k = oscil:k(k2, 1 / 0.12, 5)
  a1:a = oscili:a(k3, note, 2)
  a2:a = a1 * 10
  ga1 = ga1 + (0.5 * a2)   // p13 = rvb send level
  outall (a2 * gate) / 32768
endin

instr 2
  note:k = cpsmidinn(p4)
  iveloc:i = 1 * p5 / 127
  gate:k = linenr:k(iveloc / 2, 0, 0.2, 0.01)

  k1:k = oscil:k(1200, 1 / 0.15, 6)
  a1:a = oscili:a(k1, note, 1)
  a2:a = a1 * 10
  ga1 = ga1 + (0.5 * a2)   // p9 = rvb send level
  outall (a2 * gate) / 32768
endin

// global reverb instrument

instr 6
  ga1 init 0
  a1:a = reverb(ga1, 1.3)  // p4=reverb time in seconds
  a2:a = a1 * 0.5          // p5=reverb return level
  outall a2 / 32768
  ga1 = 0
endin
</CsInstruments>
<CsScore>
// Score for risset's "flute-like" instrument(s)

// WAVEFORMS: INSTRUMENT 1

// Amplitude envelope functions: instrument 1

// Amplitude envelope fynctions: instrument 2

// PITCH ENVELOPE FUNCTIONS: INSTRUMENT 2

// DC BIAS FUNCTIONS

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 6 0   19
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

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 8.8  0.66 48 100
i 2 9.4  0.66 55 80
i 2 10   0.66 60 90
i 2 10.6 0.66 63 85
i 2 11.2 0.66 67 95
i 2 11.8 0.66 72 110
i 2 12.4 0.66 70 90
i 2 13   1.32 67 80
i 2 14.2 3    48 85
i 2 14.2 3    60 85
i 2 14.2 3    63 85
i 2 14.2 3    67 85
</CsScore>
</CsoundSynthesizer>
