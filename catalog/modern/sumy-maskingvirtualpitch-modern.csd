<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// sumy-maskingvirtualpitch-modern.csd: A Melody That Noise Cannot Hide
// Sumy. From The Csound Catalog: Psychoacoustics: Rossing. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)  // SINE WAVE
Tab2@global:i = ftgen(2, 0, 512, 10, 0, 0, 0, .5, .5, .5)

// masking spectral and virtual pitch

// this demonstration uses masking noise of high and low frequency to mask out, alternately, a
// melody carried by single pure tones of low frequency and the same melody resulting from the
// virtual pitch from groups of three tones of high frequency (4th, 5th and 6th harmonics). the
// inability of the low-frequency noise to mask the virtual pitch in the same range points out the
// inadequency of the place theory of pitch.
// you will hear the familiar westminister chime melody played with pairs of tones. the first tone
// of each pair is a sinusoid, the second a complex tone of the same pitch. then you will hear the
// pure tone notes masked with a low-pass noise. you will will still hear the pitches of the complex
// tones. lastly the complex tones is masked by high-pass noise. the pure tone melody is still heard.

// header

instr 1

  amp:i = ampdbfs(p4)
  func:i = p6

  k1:k = linen:k(amp, 0.02, p3, 0.02)
  a1:a = oscili:a(k1, p5, func)
  outall a1
endin

instr 2

  amp:i = ampdbfs(p4)
  ifc:i = p5                          // center frequency

  k1:k = linen:k(amp, 0.02, p3, 0.02)
  anoise:a = randi:a(k1, 0.38 * ifc)  // noise with a bandwidth from 182.9HZ - 407.1HZ
  a1:a = oscil:a(anoise, ifc, 1)
  outall a1
endin

instr 3

  amp:i = ampdbfs(p4)
  ifc:i = p5                          // center frequenc

  k1:k = linen:k(amp, 0.02, p3, 0.02)
  anoise:a = randi:a(k1, 0.47 * ifc)  // noise with a bandwidth from 731.87HZ - 2029.91HZ
  a1:a = oscil:a(anoise, ifc, 1)
  outall a1
endin
</CsInstruments>
<CsScore>
// MASKING SPECTRAL AND VIRTUAL PITCH

t 0 67

//    p1      p2      p3    p4       p5       p6
//inst strt  isus amp   ifc    ifunc
i 1    1.00  .5   -16.4 261.63 1
i 1    1.55  .5   -16.4 261.63 2
i 1    2.10  .5   -16.4 329.63 1
i 1    2.65  .5   -16.4 329.63 2
i 1    3.20  .5   -16.4 293.66 1
i 1    3.75  .5   -16.4 293.66 2
i 1    4.30  .5   -16.4 196.00 1
i 1    4.85  .5   -16.4 196.00 2
i 1    6.00  .5   -16.4 261.63 1
i 1    6.55  .5   -16.4 261.63 2
i 1    7.10  .5   -16.4 293.66 1
i 1    7.65  .5   -16.4 293.66 2
i 1    8.20  .5   -16.4 329.63 1
i 1    8.75  .5   -16.4 329.63 2
i 1    9.30  .5   -16.4 261.63 1
i 1    9.85  .5   -16.4 261.63 2
i 1    11.00 .5   -16.4 329.63 1
i 1    11.55 .5   -16.4 329.63 2
i 1    12.10 .5   -16.4 293.66 1
i 1    12.65 .5   -16.4 293.66 2
i 1    13.20 .5   -16.4 261.63 1
i 1    13.75 .5   -16.4 261.63 2
i 1    14.30 .5   -16.4 196.00 1
i 1    14.85 .5   -16.4 196.00 2
i 1    16.00 .5   -16.4 261.63 1
i 1    16.55 .5   -16.4 261.63 2
i 1    17.10 .5   -16.4 293.66 1
i 1    17.65 .5   -16.4 293.66 2
i 1    18.20 .5   -16.4 329.63 1
i 1    18.75 .5   -16.4 329.63 2
i 1    19.30 .5   -16.4 261.63 1
i 1    19.85 .5   -16.4 261.63 2
s

// PURE TONES ARE MASKED

t 0 67

//    p1      p2      p3    p4       p5       p6
//inst strt  isus amp   ifc    ifunc
i 1    1.00  .5   -16.4 261.63 1
i 1    1.55  .5   -16.4 261.63 2
i 1    2.10  .5   -16.4 329.63 1
i 1    2.65  .5   -16.4 329.63 2
i 1    3.20  .5   -16.4 293.66 1
i 1    3.75  .5   -16.4 293.66 2
i 2    4.25  10.0 -3.9  295.00
i 1    4.30  .5   -16.4 196.00 1
i 1    4.85  .5   -16.4 196.00 2
i 1    6.00  .5   -16.4 261.63 1
i 1    6.55  .5   -16.4 261.63 2
i 1    7.10  .5   -16.4 293.66 1
i 1    7.65  .5   -16.4 293.66 2
i 1    8.20  .5   -16.4 329.63 1
i 1    8.75  .5   -16.4 329.63 2
i 1    9.30  .5   -16.4 261.63 1
i 1    9.85  .5   -16.4 261.63 2
i 1    11.00 .5   -16.4 329.63 1
i 1    11.55 .5   -16.4 329.63 2
i 1    12.10 .5   -16.4 293.66 1
i 1    12.65 .5   -16.4 293.66 2
i 1    13.20 .5   -16.4 261.63 1
i 1    13.75 .5   -16.4 261.63 2
i 1    14.30 .5   -16.4 196.00 1
i 1    14.85 .5   -16.4 196.00 2
i 1    16.00 .5   -16.4 261.63 1
i 1    16.55 .5   -16.4 261.63 2
i 1    17.10 .5   -16.4 293.66 1
i 1    17.65 .5   -16.4 293.66 2
i 1    18.20 .5   -16.4 329.63 1
i 1    18.75 .5   -16.4 329.63 2
i 1    19.30 .5   -16.4 261.63 1
i 1    19.85 .5   -16.4 261.63 2
s

// COMPLEX TONE IS MASKED

t 0 67

//    p1      p2      p3    p4       p5       p6
//inst strt  isus amp   ifc     ifunc
i 1    1.00  .5   -19.4 261.63  1
i 1    1.55  .5   -19.4 261.63  2
i 1    2.10  .5   -19.4 329.63  1
i 1    2.65  .5   -19.4 329.63  2
i 1    3.20  .5   -19.4 293.66  1
i 1    3.75  .5   -19.4 293.66  2
i 3    4.25  10.0 -2.4  1380.89
i 1    4.30  .5   -19.4 196.00  1
i 1    4.85  .5   -19.4 196.00  2
i 1    6.00  .5   -19.4 261.63  1
i 1    6.55  .5   -19.4 261.63  2
i 1    7.10  .5   -19.4 293.66  1
i 1    7.65  .5   -19.4 293.66  2
i 1    8.20  .5   -19.4 329.63  1
i 1    8.75  .5   -19.4 329.63  2
i 1    9.30  .5   -19.4 261.63  1
i 1    9.85  .5   -19.4 261.63  2
i 1    11.00 .5   -19.4 329.63  1
i 1    11.55 .5   -19.4 329.63  2
i 1    12.10 .5   -19.4 293.66  1
i 1    12.65 .5   -19.4 293.66  2
i 1    13.20 .5   -19.4 261.63  1
i 1    13.75 .5   -19.4 261.63  2
i 1    14.30 .5   -19.4 196.00  1
i 1    14.85 .5   -19.4 196.00  2
i 1    16.00 .5   -19.4 261.63  1
i 1    16.55 .5   -19.4 261.63  2
i 1    17.10 .5   -19.4 293.66  1
i 1    17.65 .5   -19.4 293.66  2
i 1    18.20 .5   -19.4 329.63  1
i 1    18.75 .5   -19.4 329.63  2
i 1    19.30 .5   -19.4 261.63  1
i 1    19.85 .5   -19.4 261.63  2
e
</CsScore>
</CsoundSynthesizer>
