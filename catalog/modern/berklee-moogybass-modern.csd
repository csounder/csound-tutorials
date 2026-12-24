<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-moogybass-modern.csd: Techno Moog Bass
// Olivier Karfis. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 8193, 13, 1, 1, 0, 5, -2, -3, 0, 8, -9, 0, 2, 0, -3, 0, 2)

// TECHNO MOOG BASS SOUND    using Waveshaping Technique
// coded by Olivier Karfis
// p2        p3        p4        p5
// strt dur       pitch     amp

instr 1

  note:i = cpspch(p4)
  amp:i = p5 * 0.00702                  // MIDI amplitude rough converter

  k1:k = linen:k(1, 0.01, p3, 0.01)     // amplitude envelope
  a1:a = oscili:a(k1, note, 1)
  a2:a = tablei:a(a1, 2, 1, 0.5)        // transfer function lookup
  click:k = linen:k(1, 0.01, p3, 0.01)  // declicker

  a3:a = a2 * amp * click               // amplitude scaling

  outall a3

endin
</CsInstruments>
<CsScore>
//     TECHNO MOOG BASS SOUND    using Waveshaping Technique
// coded by Olivier Karfis
//     p2        p3        p4        p5
//     strt dur       pitch     amp

t 0 108
i 1 0.000  1.285 5.00 52
i 1 1.277  0.958 6.00 72
i 1 2.240  0.338 5.00 43
i 1 2.500  0.392 5.03 54
i 1 2.912  0.275 5.05 45
i 1 3.106  0.585 5.03 54
i 1 3.710  0.310 5.00 50
i 1 4.056  0.608 4.10 58
i 1 4.654  0.283 4.11 49
i 1 4.958  1.225 5.00 52
i 1 6.192  1.008 6.00 62
i 1 7.165  0.242 5.00 44
i 1 7.406  0.248 5.07 58
i 1 8.000  0.252 5.05 49
i 1 8.663  0.292 5.03 59
i 1 9.302  0.392 5.02 52
i 1 9.958  1.256 5.00 47
i 1 11.254 0.954 6.00 67
i 1 12.267 0.221 5.00 50
i 1 12.546 0.252 5.05 62
i 1 13.150 0.450 5.03 59
i 1 13.837 0.333 4.10 84
i 1 14.206 0.504 4.11 59
i 1 14.842 0.385 5.00 79

e
</CsScore>
</CsoundSynthesizer>
