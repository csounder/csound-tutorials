<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-phasor-air-modern.csd: rst-phasor-air
// From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Phasor Air: noise that becomes a choir of filters
// made for this library by Dr.B & Dr.C, December 2026
// with the phasor filters of Max Mathews and Julius O. Smith III (2003), in Csound: mvmfilter

seed 0
opcode Air(cps:k, dec:k, gust:k, odd:k, bri:k, imax:i, ik:i):(a, a) // noise through one harmonic, and then the next
  noi:a = pinkish(0.5)
  wind:k = jspline:k(1, 0.15 * gust, 0.6 * gust)
  wind = limit(wind, 0, 1)
  wind = port(wind * wind, 0.05)
  lev:k = pow(ik, -bri) * ((ik % 2) == 0 ? 1 - odd : 1)
  aout:a = mvmfilter(noi * wind * lev, cps * ik, dec)
  aout *= 1 / sqrt(1 + dec * 3000)
  aL:a, aR:a pan2 aout, rnd31(0.45, 0) + 0.5
  if ik < imax then
  aL2:a, aR2:a Air cps, dec, gust, odd, bri, imax, ik + 1
  aL += aL2
  aR += aR2
  endif
  xout aL, aR
endop

instr 1
  cps:i = p4       // Pitch
  amp:i = p5       // Loudness
  dec:k init 0.25  // How long each filter rings, .004 to 4
  gust:k init 1    // Speed of the wind, .1 to 8
  odd:k init 0     // Without the even harmonics, 0 to 1
  bri:k init 0.6   // Dark, 0 to 2
  aL:a, aR:a Air cps, port(dec, 0.1, i(dec)), gust, odd, bri, 14, 1
  env:a = linsegr:a(0, 0.6, 1, 1.2, 0)
  outs aL * env * amp * 0.7, aR * env * amp * 0.7
endin
</CsInstruments>
<CsScore>
i 1 0 14 110    .8
i 1 2 12 164.81 .7
i 1 5 9  246.94 .6
i 1 8 6  369.99 .5
e
</CsScore>
</CsoundSynthesizer>
