<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-midsong-modern.csd: Midsong
// Lorne Bregitzer. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // LORNE BREGITZER
Tab2@global:i = ftgen(2, 0, 512, 7, 0, 10, 1, 12, .5, 190, .6, 290, .7, 10, 0)  // MIDTERM PROJECT
Tab3@global:i = ftgen(3, 0, 1024, 7, 0, 28, 1, 30, .6, 260, .5, 330, .45, 400, 0)

// lorne bregitzer
// midterm project
// midsong.orc

instr 1                           // bouncing sound
  env:k = oscil:k(p4, 1 / p3, 2)  // amplitude envelope
  kx:k = expseg:k(0.001, p3, 1)   // expon envelope
  kx2:k = expseg:k(1, p3, 0.001)
  a1:a = oscil:a(env, (p6 * kx) * (kx * p5), 1) // sine wave
  a2:a = oscil:a(env, (p6 * kx2) * (kx * p5), 1)
  a3:a = a1 * a2
  del1:a = delay(a3, 0.2, 0)
  del2:a = delay(a3, 0.1, 0)
  outs (a3 + del1) / 32768, (a3 + del2) / 32768
endin

instr 2                           // pad sound
  amp:k = oscil:k(p6, p7, 1)
  sig:a = oscil:a(p4 + amp, p5, 1)
  rev1:a = reverb(sig, 1)
  rev2:a = reverb(sig, 2)
  outs (sig + rev1) / 32768, (sig + rev2) / 32768
endin

instr 3                           // wierd sound
  env:k = expon:k(0.001, p3, p4)
  vib:k = oscil:k(env, 5, 1)
  amp:k = oscil:k(p4, 1 / p3, 3)
  a1:a = oscil:a(amp, vib, 2)
  a2:a = oscil:a(amp, p5 / 2, 1)
  a3:a = a1 * a2
  rev:a = reverb(a3, 2)
  outs rev / 32768, a3 / 32768
endin

instr 4                           // wierd sound
  env:k = expon:k(0.001, p3, p4)
  vib:k = oscil:k(env, 5, 1)
  amp:k = oscil:k(p4, 1 / p3, 3)
  a1:a = oscil:a(amp, vib, 2)
  a2:a = oscil:a(amp, p5 / 2, 1)
  a3:a = a1 * a2
  rev:a = reverb(a3, 2)
  outs a3 / 32768, rev / 32768
endin
</CsInstruments>
<CsScore>
// MIDSONG.SCO

// BOUNCING SOUND
//  inst    st   dur  amp       hzc   phz pam
i 1 10 8 45 880  440
i 1 25 8 55 1320 880
i 1 45 8 80 1320 880
i 1 50 8 80 880  440

// PAD SOUND
//inst st dur amp  hzc ampmad rate
i 2    0  60  1200 220 2000   1

// WIERD SOUND RIGHT
//inst st dur amp hzc
i 3    45 7   100 440
i 3    20 8   100 880
i 3    35 7   100 1760
i 3    7  8   100 880

// WIERD SOUND RIGHT
//inst st dur amp hzc
i 4    30 8   100 880
i 4    47 7   100 440
i 4    50 8   50  1320
i 4    5  8   100 880
e
</CsScore>
</CsoundSynthesizer>
