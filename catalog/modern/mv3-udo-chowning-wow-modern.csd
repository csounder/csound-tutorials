<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-udo-chowning-wow-modern.csd: Chowning's Swelling Spectrum
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// chowning.o

// this instrument implements simple frequency modulation to produce

// time-varying spectra.

// the specific values and instrument design come from john m. chowning's article

// "the synthesis of complex audio spectra by means of frequency modulation"

opcode CHOWNwown(amp:k, note:k, func:i):a

  gtemp1@global:i = ftgen(0, 0, 513, 7, 0, 100, 1, 392, 0.9, 20, 0)
  gtemp2@global:i = ftgen(0, 0, 513, 7, 0, 100, 1, 412, 1)

  gate:k = linenr:k(amp, 0, 2, 0.01)

  k1:k = randi:k(5, 10)                    // 5,100 =buzzy
  k2:k = linseg:k(1, 5, 10)
  i1:i = 1 / 5                             // one cycle per duration of note
  i2:i = 1 * 440                           // calculates deviation for index 1
  i3:i = (10 - 1) * (440 * 0.5) + 11       // calculates deviation for index 2

  mpcar:a = poscil:a(1, i1, gtemp1)        // amplitude envelope for the carrier
  mpmod:a = poscil:a(i3 + k2, i1, gtemp2)  // amplitude envelope for the modulator
  mod:a = poscil:a(mpmod + i2 + k1, note, func) // modulating oscillator also K1+p6
  k3:k = linseg:k(440, 5, 440 * 0.9)
  sig:a = poscil:a(mpcar, k3 + mod, func)  // carrier oscillator
  k1 = linseg:k(1, 5 * 0.9, 1, 5 * 0.1, 1 * 0.1)
  xout sig * k1 * gate

endop

instr 1
  amp:i = 12000 * p5 / 127

  freq:i = cpsmidinn(p4)

  a1:a = CHOWNwown(amp, freq, 1)

  outs a1 / 36818, a1 / 36818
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
