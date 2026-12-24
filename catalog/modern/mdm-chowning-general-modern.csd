<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-chowning-general-modern.csd: Chowning's Brass on the Keys
// John Chowning. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 9, 1, 1, 0)
Tab2@global:i = ftgen(2, 0, 513, 7, 0, 85.33, 1, 85.33, .75, 85.33, .65, 170.66, .50, 85.33, 0)
Tab3@global:i = ftgen(3, 0, 513, 7, 0, 100, 1, 392, .9, 20, 0)
Tab4@global:i = ftgen(4, 0, 513, 7, 0, 100, 1, 412, 1)
Tab5@global:i = ftgen(5, 0, 513, 5, 1, 512, .001)
Tab6@global:i = ftgen(6, 0, 513, 5, .7, 16, .8, 48, 1, 64, .8, 128, .2, 256, .001)
Tab7@global:i = ftgen(7, 0, 513, 7, 0, 12, 1, 52, 0, 460, 0)

instr 1

  // p4  = amplitude of output wave
  // p5  = carrier frequency specified in HZ
  // p6  = modulating frequency specified in HZ
  // p7  = modulation index 1
  // p8  = modulation index 2
  // p9  = carrier envelope function
  // p10 = modulator envelope function

  note:k = cpsmidinn(p4)
  iveloc:i = 1 * p5 / 127
  gate:k = linenr:k(iveloc / 2, 0, 0.2, 0.01)

  i1:i = 1 / 0.6                          // one cycle per duration of note
  i2:i = 0 * 440                          // calculates deviation for index 1
  i3:i = (5 - 0) * 440                    // calculates deviation for index 2

  mpcar:a = oscil:a(0.305, i1, 2)         // amplitude envelope for the carrier
  mpmod:a = oscil:a(i3, i1, 2)            // amplitude envelope for the modulator

  mod:a = oscili:a(mpmod + i2, note, 1)   // modulating oscillator
  sig:a = oscili:a(mpcar, note + mod, 1)  // carrier oscillator
  outall sig * gate

endin

// this is a double carrier FM instrument used to place a formant peak in the spectrum
// the specific values and instrument design come from john m. chowning's article
// "the synthesis of complex audio spectra by means of frequency modulation"

instr 2

  // p4  = amplitude of output wave
  // p5  = carrier frequency specified in HZ
  // p6  = modulating frequency specified in HZ
  // p7  = modulation index 1
  // p8  = modulation index 2
  // p9  = carrier envelope function
  // p10 = modulator envelope function
  // p11 = amplitude scaler for second carrier
  // p12 = modulation index scaler for second carrier
  // p13 = frequency of second carrier specified in HZ

  note:k = cpsmidinn(p4)
  iveloc:i = 1 * p5 / 127
  gate:k = linenr:k(iveloc / 2, 0, 0.2, 0.01)

  i1:i = 1 / 0.6                          // one cycle per duration of note
  i2:i = 0 * 440                          // calculates deviation for index 1
  i3:i = (5 - 0) * 440                    // calculates deviation for index 2

  mpcar:a = oscil:a(0.305, i1, 2)         // amplitude envelope for the carrier
  mpmod:a = oscil:a(i3, i1, 2)            // amplitude envelope for the modulator

  mod:a = oscili:a(mpmod + i2, note, 1)   // modulating oscillator
  sig1:a = oscili:a(mpcar, note + mod, 1) // carrier oscillator
  sig2:a = oscili:a(mpcar * 0.2, 2100 + (mod * 0.5), 1) // second carrier oscillator
  outall (sig1 + sig2) * gate

endin
</CsInstruments>
<CsScore>
// SINE WAVE

// ADSR TRUMPET ENVELOPE - FIG 1.11

// Ar woodwind envelope for carrier - fig 1.12

// Gated woodwind envelope for modulator - fig 1.13

// Exponential decaying envelope for bell-like timbres.

// Modification of exponential envelope for drumlike sounds

// MODULATOR ENVELOPE FOR WOOD-DRUM SOUNDS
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
