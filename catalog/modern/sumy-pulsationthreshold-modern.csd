<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// sumy-pulsationthreshold-modern.csd: The Tone Behind the Noise
// Sumy. From The Csound Catalog: Psychoacoustics: Rossing. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)

// pulsation threshold

// perception is an interpretive process. ocacasionally, such interpretive processes can be fooled.
// this can be demonstrated auditorily by alternating a sinusoidal signal with bursts of noise. whe
// ther the signal is perceived as pulsating or continuos depends upon the relative intensities of
// the signal and noise.
// in this demonstration, 125ms bursts of a 2000HZ tone alternate with 125ms bursts of noise. the
// noise level remains constant, while the tone level decreases in 15 steps of -1db after each 4
// tones.

// header

instr 1

  amp:i = ampdb(p4)

  k1:k = linen:k(amp, 0.02, p3, 0.02)
  a1:a = oscili:a(k1, 2000, 1)
  outall a1 / 7620
endin

instr 2

  amp:i = ampdb(p4)
  ifc:i = p5

  k1:k = linen:k(amp, 0.02, p3, 0.02)
  anoise:a = randi:a(k1, 0.25 * ifc)  // noise with a bandwidth from 1500HZ - 2500HZ
  a1:a = oscil:a(anoise, ifc, 1)
  outall a1 / 7620
endin
</CsInstruments>
<CsScore>
// PULSATION THRESHOLD SC

//    p1      p2      p3      p4       p5
//inst strt  dur  iamp ifc
i 2    0.250 .125 76   2000
i 1    0.375 .125 76
i 2    0.500 .125 76   2000
i 1    0.625 .125 76
i 2    0.750 .125 76   2000
i 1    0.875 .125 76
i 2    1.000 .125 76   2000
i 1    1.125 .125 76
s
i 2 0.250 .125 76 2000
i 1 0.375 .125 75
i 2 0.500 .125 76 2000
i 1 0.625 .125 75
i 2 0.750 .125 76 2000
i 1 0.875 .125 75
i 2 1.000 .125 76 2000
i 1 1.125 .125 75
s
i 2 0.250 .125 76 2000
i 1 0.375 .125 74
i 2 0.500 .125 76 2000
i 1 0.625 .125 74
i 2 0.750 .125 76 2000
i 1 0.875 .125 74
i 2 1.000 .125 76 2000
i 1 1.125 .125 74
s
i 2 0.250 .125 76 2000
i 1 0.375 .125 73
i 2 0.500 .125 76 2000
i 1 0.625 .125 73
i 2 0.750 .125 76 2000
i 1 0.875 .125 73
i 2 1.000 .125 76 2000
i 1 1.125 .125 73
s
i 2 0.250 .125 76 2000
i 1 0.375 .125 72
i 2 0.500 .125 76 2000
i 1 0.625 .125 72
i 2 0.750 .125 76 2000
i 1 0.875 .125 72
i 2 1.000 .125 76 2000
i 1 1.125 .125 72
s
i 2 0.250 .125 76 2000
i 1 0.375 .125 71
i 2 0.500 .125 76 2000
i 1 0.625 .125 71
i 2 0.750 .125 76 2000
i 1 0.875 .125 71
i 2 1.000 .125 76 2000
i 1 1.125 .125 71
s
i 2 0.250 .125 76 2000
i 1 0.375 .125 70
i 2 0.500 .125 76 2000
i 1 0.625 .125 70
i 2 0.750 .125 76 2000
i 1 0.875 .125 70
i 2 1.000 .125 76 2000
i 1 1.125 .125 70
s
i 2 0.250 .125 76 2000
i 1 0.375 .125 69
i 2 0.500 .125 76 2000
i 1 0.625 .125 69
i 2 0.750 .125 76 2000
i 1 0.875 .125 69
i 2 1.000 .125 76 2000
i 1 1.125 .125 69
s
i 2 0.250 .125 76 2000
i 1 0.375 .125 68
i 2 0.500 .125 76 2000
i 1 0.625 .125 68
i 2 0.750 .125 76 2000
i 1 0.875 .125 68
i 2 1.000 .125 76 2000
i 1 1.125 .125 68
s
i 2 0.250 .125 76 2000
i 1 0.375 .125 67
i 2 0.500 .125 76 2000
i 1 0.625 .125 67
i 2 0.750 .125 76 2000
i 1 0.875 .125 67
i 2 1.000 .125 76 2000
i 1 1.125 .125 67
s
i 2 0.250 .125 76 2000
i 1 0.375 .125 66
i 2 0.500 .125 76 2000
i 1 0.625 .125 66
i 2 0.750 .125 76 2000
i 1 0.875 .125 66
i 2 1.000 .125 76 2000
i 1 1.125 .125 66
s
i 2 0.250 .125 76 2000
i 1 0.375 .125 65
i 2 0.500 .125 76 2000
i 1 0.625 .125 65
i 2 0.750 .125 76 2000
i 1 0.875 .125 65
i 2 1.000 .125 76 2000
i 1 1.125 .125 65
s
i 2 0.250 .125 76 2000
i 1 0.375 .125 64
i 2 0.500 .125 76 2000
i 1 0.625 .125 64
i 2 0.750 .125 76 2000
i 1 0.875 .125 64
i 2 1.000 .125 76 2000
i 1 1.125 .125 64
s
i 2 0.250 .125 76 2000
i 1 0.375 .125 63
i 2 0.500 .125 76 2000
i 1 0.625 .125 63
i 2 0.750 .125 76 2000
i 1 0.875 .125 63
i 2 1.000 .125 76 2000
i 1 1.125 .125 63
s
i 2 0.250 .125 76 2000
i 1 0.375 .125 62
i 2 0.500 .125 76 2000
i 1 0.625 .125 62
i 2 0.750 .125 76 2000
i 1 0.875 .125 62
i 2 1.000 .125 76 2000
i 1 1.125 .125 62
s
i 2 0.250 .125 76 2000
i 1 0.375 .125 61
i 2 0.500 .125 76 2000
i 1 0.625 .125 61
i 2 0.750 .125 76 2000
i 1 0.875 .125 61
i 2 1.000 .125 76 2000
i 1 1.125 .125 61
s
i 2 0.250 .125 76 2000
i 1 0.375 .125 60
i 2 0.500 .125 76 2000
i 1 0.625 .125 60
i 2 0.750 .125 76 2000
i 1 0.875 .125 60
i 2 1.000 .125 76 2000
i 1 1.125 .125 60
e
</CsScore>
</CsoundSynthesizer>
