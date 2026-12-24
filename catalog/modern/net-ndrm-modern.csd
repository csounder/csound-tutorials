<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-ndrm-modern.csd: Noisy Drum
// Garth Molyneux. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab2@global:i = ftgen(2, 0, 513, 7, 0, 512, 1, 1, 1)
Tab3@global:i = ftgen(3, 0, 513, 7, 1, 512, 0, 1, 0)
Tab4@global:i = ftgen(4, 0, 513, 5, 0.001, 512, 1, 1, 1)
Tab5@global:i = ftgen(5, 0, 513, 5, 1, 512, 0.001, 1, 0.001)

// noisy  drum orchestra file
// p3 = duration
// p4 = amplitude
// p5 = pitch in pch
// p6 = pitch bend in oct

instr 1
  ipitch:i = cpspch(p5)
  pchg:k = oscil1i(0.41, p6, (p3 - 0.41), 3)
  kpitch:k = cpsoct(pchg + (octpch(p5)))
  amp:k = envlpx:k(p4, 0.03, p3, (p3 * 0.96), 2, 0.86, 0.005)
  bwchg:k = oscil1i(0.00, (ipitch * 0.6), p3, 2)
  kbw:k = bwchg + (ipitch * 0.1)
  arnd:a = rand:a(amp, -1)
  flt11:a = reson((arnd * 0.6), kpitch, kbw, 2)
  flt12:a = reson((arnd * 0.8), (kpitch * 1.5), (kbw * 1.2), 2)
  flt13:a = reson((arnd * 1.0), (kpitch * 3), (kbw * 1.9), 2)
  flt21:a = reson(flt11, kpitch, kbw, 1)
  flt22:a = reson(flt12, (kpitch * 1.5), (kbw * 1.2), 1)
  flt23:a = reson(flt13, (kpitch * 3), (kbw * 1.9), 1)
  bal:a = balance(flt21 + flt22 + flt23, arnd)
  plk:a = pluck(p4, kpitch, ipitch, 0, 4, 0.5, 1.11)
  sig:a = (bal * 0.68) + (plk * 0.39)
  outall sig
endin
</CsInstruments>
<CsScore>
//        score for  noisy  drum orchestra file
// P3 = DURATION
// P4 = AMPLITUDE
// P5 = PITCH IN PCH
// SINE WAVE
// LINEAR RISE
// LINEAR DECAY
// EXPONENTIAL RISE
// EXPONENTIAL DECAY
// INSTRUMENT CARDS
i 1 0.00 5.00 .488 12.00 -1.00
e
</CsScore>
</CsoundSynthesizer>
