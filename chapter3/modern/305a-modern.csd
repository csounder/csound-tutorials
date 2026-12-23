<CsoundSynthesizer>
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
// 305a-modern.csd: Four Instruments at 333 Hz, with Two Mistakes in the Score
// John ffitch. From The Csound Book, chapter 3. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i    = ftgen(1, 0, 16384, 10, 1)  // sine
Drum@global:i    = ftgen(11, 0, 512, 9, 10, 1, 0, 16, 1.5, 0, 22, 2, 0, 23, 1.5, 0)  // partials 10, 16, 22 and 23
EnvSlow@global:i = ftgen(51, 0, 513, 5, 256, 512, 1)  // envelope
EnvFast@global:i = ftgen(52, 0, 513, 5, 4096, 512, 1)  // faster envelope

instr 307                                    // pure sine wave at 333 Hz
  declick:a = linseg(1, p3 - 0.05, 1, 0.05, 0, 0.01, 0)
  sig:a = oscili(p4, 333, Sine)
  outall(sig * declick)
endin

instr 308                                    // noise at 333 Hz, narrowing
  band:k = line(p5, p3, p6)
  declick:a = linseg(1, p3 - 0.05, 1, 0.05, 0, 0.01, 0)
  noise:a = rand(p4)
  sig:a = butterbp(noise, 333, band)
  outall(sig * declick)
endin

instr 309                                    // impure sine wave at 333 Hz
  same:i = sqrt(10 / ksmps)                    // same roughness at any ksmps
  left:k = gauss(p5 * same)
  right:k = gauss(p6 * same)
  declick:a = linseg(1, p3 - 0.05, 1, 0.05, 0, 0.01, 0)
  pure:a = oscili(p4 / 2, 333, Sine)
  rough1:a = oscili(p4 / 2, 333 + left, Sine)
  rough2:a = oscili(p4 / 2, 333 + right, Sine)
  outch(1, (pure + rough1) * declick, 2, (pure + rough2) * declick)
endin

instr 310                                    // pitched drum
  amp:i = p4
  once:i = 1 / p3                              // the envelope is read once per note
  noise:a = randi(amp, 1500)
  noiseEnv:a = oscili(noise, once, EnvFast)
  snap:a = oscili(noiseEnv, 4000, Sine)
  drumEnv:a = oscili(amp * 0.3, once, EnvFast)
  drum:a = oscili(drumEnv, 33.1, Drum)
  toneEnv:a = oscili(amp * 0.8, once, EnvSlow)
  tone:a = oscili(toneEnv, 333, Sine)
  outall(tone + drum + snap)
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  amp  bw1  bw2
i 308  0     10   0.3  333  0
//ins  strt  dur  amp    dev1  dev2  xtra
i 309  1     10   0.15   33    33    1
//ins  strt  dur  amp
i 307  2     10
//ins  strt  dur  amp    dev1  dev2  xtra
i 309  3     10   0.15   17.5  17.5
i 309  4     10   0.001
//ins  strt  dur  amp
i 310  5     0.3  0.06
i 310  5     0.1  0.06
i 310  +     .    <
i 310  +     .    .
i 310  +     .    .
i 310  +     .    .
i 310  +     .    .
i 310  +     .    0.27
i 310  7     0.1  0.3
</CsScore>
</CsoundSynthesizer>
