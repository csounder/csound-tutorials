<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-grain-many-modern.csd: Toot 4 for MIDI: Grain
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab3@global:i = ftgen(3, 0, 4097, 20, 2, 1)

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

instr 200

  icps:i = cpsmidinn(p4)
  amp:i = 10000 * p5 / 127

  vol:k init 0.866142     // controller 7, 0 to 1
  kcps:k init 0           // controller 10, 0 to 10000
  dens:k init 7.88394     // controller 11, .01 to 1000
  ampoff:k init 992.126   // controller 12, .01 to 1000
  ptchoff:k init 9921.26  // controller 13, .01 to 10000
  gdur:k init 0.491357    // controller 14, .0001 to .6

  a1:a = grain(amp, icps + kcps, dens, ampoff, ptchoff, gdur, 1, 3, 0.1)
  a2:a = linenr:a(a1 * vol, 0.01, 2, 0.5)
  outall a2 / 32768

endin
</CsInstruments>
<CsScore>
// GENS
// GEN10-- Generate composite waveforms made up of weighted sums of simple sinusoids.
//  f# time size  10  str1  str2  str3  str4  ...
// GEN20-- Generates functions of different windows.
// f# time size 20 window max [opt]
// 1 = Hamming, 2 = Hanning, 3 = Bartlett ( triangle), 4 = Blackman ( 3-term), 5 = Blackman - Harris ( 4-term)
// 6 = Gaussian, 7 = Kaiser, 8 = Rectangle, 9 = Sync

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 200 0   0.66 48 100
i 200 0.6 0.66 55 80
i 200 1.2 0.66 60 90
i 200 1.8 0.66 63 85
i 200 2.4 0.66 67 95
i 200 3   0.66 72 110
i 200 3.6 0.66 70 90
i 200 4.2 1.32 67 80
i 200 5.4 3    48 85
i 200 5.4 3    60 85
i 200 5.4 3    63 85
i 200 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
