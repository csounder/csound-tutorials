<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-seidel-gemini-nebula-modern.csd: Gemini Nebula
// Dave Seidel. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gTblSz@global:i = 1048576

// sine wave table
gfn1@global:i = ftgen(1, 0, gTblSz, 10, 1)

opcode yipan(iSpace:i, aout:a):(a, a)

  iSpace = iSpace * 3.14159265359 * 0.5
  rtl:k = sqrt(2) / 2 * (cos(iSpace) + sin(iSpace))
  rtr:k = sqrt(2) / 2 * (cos(iSpace) - sin(iSpace))
  Left:a = aout * rtl
  Right:a = aout * rtr
  xout Left, Right

endop

instr 1        // simple oscillator (freq)
  dur:i = p3   // duration
  amp:i = p4   // amplitude
  ifn:i = p5   // function table number (waveform)
  freq:i = p6  // frequency
  ilr:i = p7   // pan: -1.0 <-> +1.0
  env:k = linen:k(amp, 5, dur, 5)
  sig:a = poscil3:a(env, freq, ifn)
  // asig dcblock asig
  al:a, ar:a yipan ilr, sig
  outc (al / 9930)*0.245, (ar / 9930)*0.245

endin
</CsInstruments>
<CsScore>
i 1 40.909092 225 3000 1 244.21875 1
i 1 61.36364  204.5454559 3000 1 245.15625 -1
i 1 81.818184 225 3000 1 252.1875  1
i 1 102.27273 204.5454559 3000 1 254.0625  -1
i 1 122.72728 225 3000 1 256.875   1
i 1 143.18182 204.5454559 3000 1 260.625   -1
i 1 163.63637 225 3000 1 263.4375  1
i 1 184.09091 204.5454559 3000 1 265.3125  -1
i 1 204.54546 225 3000 1 266.71875 1
i 1 225.0     204.5454559 3000 1 267.65625 -1
i 1 40.909092 225 3000 1 425.625   -1
i 1 61.36364  204.5454559 3000 1 429.375   1
i 1 81.818184 225 3000 1 432.1875  -1
i 1 102.27273 204.5454559 3000 1 434.0625  1
i 1 122.72728 306.8181763 3000 1 435.0     -1
i 1 143.18182 245.4545593 3000 1 442.5     -1
i 1 163.63637 184.0909119 3000 1 448.125   -1
i 1 184.09091 163.6363678 3000 1 451.875   1
i 1 204.54546 184.0909119 3000 1 457.5     1
i 1 225.0     204.5454559 3000 1 465.0     1
i 1 0.0       450 2500 1 240.0     0
i 1 20.454546 429.5454712 2500 1 270.0     0
i 1 20.454546 429.5454712 2500 1 420.0     0
i 1 0.0       450 2500 1 480.0     0
e
</CsScore>
</CsoundSynthesizer>
