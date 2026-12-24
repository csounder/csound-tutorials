<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-chowning-bell-keys-modern.csd: Changing Spectra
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
Tab8@global:i = ftgen(8, 0, 1024, 9, 1, 1, 180)

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

// chowning.o
// this instrument implements simple frequency modulation to produce
// time-varying spectra.
// the specific values and instrument design come from john m. chowning's article
// "the synthesis of complex audio spectra by means of frequency modulation"

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

instr 1

  note:k = cpsmidinn(p4)
  iveloc:i = 1 * p5 / 127
  gate:k = linenr:k(iveloc, 0, 2, 0.01)

  // p4  = amplitude of output wave
  // p5  = carrier frequency specified in HZ
  // p6  = modulating frequency specified in HZ
  // p7  = modulation index 1
  // p8  = modulation index 2
  // p9  = carrier envelope function
  // p10 = modulator envelope function

  k1:k = randi:k(10, 2)                 // 5,100 =buzzy
  k2:k = linseg:k(1, 5, 10)
  i1:i = 1 / 5                          // one cycle per duration of note
  i2:i = 1 * 440                        // calculates deviation for index 1
  i3:i = (10 - 1) * (440 * 0.5) + 11    // calculates deviation for index 2

  mpcar:a = oscil:a(100, i1, 1)         // amplitude envelope for the carrier
  mpmod:a = oscil:a(i3 + k2, i1, 7)     // amplitude envelope for the modulator

  mod:a = oscili:a(mpmod + i2 + k1, note, 1) // modulating oscillator also K1+p6
  k3:k = linseg:k(440, 5, 440 * 0.9)
  sig:a = oscili:a(mpcar, k3 + mod, 1)  // carrier oscillator
  k1 = linseg:k(100, 5 * 0.9, 100, 5 * 0.1, 100 * 0.1)
  res:a = reson(sig, 440, 440 * 3, 1)
  outs (res * k1) * gate, (res * k1) * gate
  ga1@global:a = (res * k1) * gate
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
i 1 0   0.66 48 .00305
i 1 0.6 0.66 55 .00244
i 1 1.2 0.66 60 .00275
i 1 1.8 0.66 63 .00259
i 1 2.4 0.66 67 .0029
i 1 3   0.66 72 .00336
i 1 3.6 0.66 70 .00275
i 1 4.2 1.32 67 .00244
i 1 5.4 3    48 .00259
i 1 5.4 3    60 .00259
i 1 5.4 3    63 .00259
i 1 5.4 3    67 .00259
e
</CsScore>
</CsoundSynthesizer>
