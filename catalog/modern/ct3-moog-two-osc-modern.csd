<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-moog-two-osc-modern.csd: Two Oscillators and a Moog Filter
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)

instr 1
  num:i = p4
  cps:i = cpsmidinn(p4)

  rez:k init 0     // controller 1, 0 to 1
  fco:k init 2050  // controller 2, 100 to 4000

  amp:i = 0.183

  kl1:k init 0.5   // controller 3, 0 to 1
  kl2:k init 0.5   // controller 4, 0 to 1

  pwm:k init 1     // controller 5, 0 to 2
  filt:i = cps + (cps * 16 - (cps)) * 0.5 // controller 6, icps to icps * 16
  fatt:i = 0.402   // controller 7, .01 to .5
  fdec:i = 1.005   // controller 8, .01 to 2

  att:i = 0.255    // controller 9, .01 to .5
  dec:i = 2.505    // controller 10, .01 to 5
  wave1:i = 2      // controller 11, 1 to 3
  wave2:i = 2      // controller 12, 1 to 3

  klfo:k = oscil:k(kl1, kl2, 1)

  k1:k = linsegr:k(0, fatt, filt, fdec, 0)

  sig:a = vco(1, cps * 0.996, int(wave1), klfo + pwm, 1, 1 / cps * 0.996)
  sig2:a = vco(1, cps * 0.5, int(wave2), klfo + pwm, 1, 1 / cps * 0.5)

  sig = (sig + sig2) * 0.5
  ayn:a = moogvcf(sig, k1, rez)
  mgate:k = linsegr:k(0, att, 1, dec, 0)
  outs ayn * mgate * amp, ayn * mgate * amp
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
