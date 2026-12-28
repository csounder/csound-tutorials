<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-phasor-rain-modern.csd: rst-phasor-rain
// From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Rain on Phasor Filters
// made for this library by Dr.B & Dr.C, December 2026
// with the phasor filters of Max Mathews and Julius O. Smith III (2003), in Csound: mvmfilter

seed 0
giOut@global:i[] init 2

instr 1
  cps:i = p4      // Pitch
  amp:i = p5      // Loudness
  dens:k init 9   // Drops per second, .3 to 60
  dec:k init 2.5  // Ringing time in seconds, .05 to 12
  high:k init 12  // Highest harmonic, 1 to 32
  scat:k init 0   // Out of tune, 0 to 1
  env:k = linsegr:k(0, 0.05, 1, 0.2, 0)
  trig:k = dust:k(1, dens)
  if trig > 0 then
  kh:k = int(random:k(1, high + 0.999))
  kh *= 1 + rnd31:k(0.06 * scat, 0)
  event "i", 2, 0, dec, cps * kh, amp * env * abs(trig) / sqrt(kh), dec, random:k(0.05, 0.95)
  endif
endin

instr 2           // one drop, one filter
  hit:a = mpulse(p5, 0)
  hit = butterlp(hit * 8, 6000)
  aout:a = mvmfilter(hit, p4 < 16000 ? p4 : 16000, p6 / 6.91)
  aout *= linseg:a(1, p3 - 0.02, 1, 0.02, 0)
  aL:a, aR:a pan2 aout * 0.07, p7
  outs aL, aR
endin
</CsInstruments>
<CsScore>
i 1 0 14 110    .8
i 1 6 8  164.81 .6
i 1 9 5  73.42  .9
e
</CsScore>
</CsoundSynthesizer>
