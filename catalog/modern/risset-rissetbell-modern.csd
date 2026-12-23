<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// risset-rissetbell-modern.csd: Bell-like Sound
// after Jean-Claude Risset. From The Csound Catalog: Risset Catalog. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 513, 5, 1024, 512, 1)
Tab2@global:i = ftgen(2, 0, 512, 9, 1, 1, 0)

// risset's instrument design fo a bell-like sound

instr 1, 2, 3, 4

  // p3      =         duration
  // p4      =         freq in Hz
  // p5      =         amplitude

  // peak amps of the partials are a function of the amp of the lowest partial

  i1:i = p5
  i2:i = p5 * 0.67
  i3:i = p5 * 1.35
  i4:i = p5 * 1.80
  i5:i = p5 * 2.67
  i6:i = p5 * 1.67
  i7:i = p5 * 1.46
  i8:i = p5 * 1.33
  i9:i = p5 * 1.33
  i10:i = p5 * 0.75
  i11:i = p5 * 1.33

  // durations of the partials are a function of the duration of the lowest partial

  i12:i = p3
  i13:i = p3 * 0.9
  i14:i = p3 * 0.65
  i15:i = p3 * 0.55
  i16:i = p3 * 0.325
  i17:i = p3 * 0.35
  i18:i = p3 * 0.25
  i19:i = p3 * 0.2
  i20:i = p3 * 0.15
  i21:i = p3 * 0.1
  i22:i = p3 * 0.075

  // frequencies of the partials are a function of the frequency of the fundamental

  i23:i = p4 * 0.56
  i24:i = (p4 * 0.56) + 1
  i25:i = p4 * 0.92
  i26:i = (p4 * 0.92) + 1.7
  i27:i = p4 * 1.19
  i28:i = p4 * 1.7
  i29:i = p4 * 2
  i30:i = p4 * 2.74
  i31:i = p4 * 3
  i32:i = p4 * 3.75
  i33:i = p4 * 4.07

  // THE INSTRUMENT CONSISTS OF PAIRS Of oscil1/oscili
  // where OSCIL1 provides the envelope of the partial
  // and oscili the partial itself

  k1:k = oscil1(0, i1, i12, 1)
  a1:a = oscili:a(k1, i23, 2)

  k2:k = oscil1(0, i2, i13, 1)
  a2:a = oscili:a(k1, i24, 2)

  k3:k = oscil1(0, i3, i14, 1)
  a3:a = oscili:a(k1, i25, 2)

  k4:k = oscil1(0, i4, i15, 1)
  a4:a = oscili:a(k1, i26, 2)

  k5:k = oscil1(0, i5, i16, 1)
  a5:a = oscili:a(k1, i27, 2)

  k6:k = oscil1(0, i6, i17, 1)
  a6:a = oscili:a(k1, i28, 2)

  k7:k = oscil1(0, i7, i18, 1)
  a7:a = oscili:a(k1, i29, 2)

  k8:k = oscil1(0, i8, i19, 1)
  a8:a = oscili:a(k1, i30, 2)

  k9:k = oscil1(0, i9, i20, 1)
  a9:a = oscili:a(k1, i31, 2)

  k10:k = oscil1(0, i10, i21, 1)
  a10:a = oscili:a(k1, i32, 2)

  k11:k = oscil1(0, i11, i22, 1)
  a11:a = oscili:a(k1, i33, 2)

  outall (a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9 + a10 + a11) / 32768

endin
</CsInstruments>
<CsScore>
// Risset's score for a bell-like sound

// Amplitude envelope with extended guard point

// Waveform for fundamental and partials

//  start dur freq amp
i 1 1     4   633  2500
i . +     .   211
i . +     .   999
s
i 1 1 4 633 1500
i 2 1 4 211 1500
i 3 1 4 999 1500
i 4 1 4 80  1500
e
</CsScore>
</CsoundSynthesizer>
