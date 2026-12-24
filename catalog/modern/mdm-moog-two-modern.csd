<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-moog-two-modern.csd: Two Pulses and a Moog Filter
// Jacob Joaquin. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

instr 1

  num:i = p4
  cps:i = cpsmidinn(p4)
  rez:k init 0.1   // controller 1, .1 to 1
  fco:k init 2050  // controller 2, 100 to 4000

  amp:i = 0.519

  kl1:k init 2     // controller 3, 0 to 4
  kl2:k init 3     // controller 4, 0 to 6
  detune:k init 1  // controller 5, .99 to 1.01

  klfo:k = oscil:k(kl1, kl2, 1)
  klfo = klfo + kl1
  pulse1:a = buzz(1, cps + klfo * 0.5, sr * 0.5 / cps * 0.5, 1)
  pulse2:a = buzz(1, cps * detune, sr * 0.5 / (cps * detune), 1)

  pulse1 = (pulse1 + pulse2) * 0.5
  saw:a = integ:a(pulse1)
  ax:a = saw - 0.5
  k1:k = expseg:k(cps * 16, 4, cps * 4)

  ayn:a = moogvcf(ax, k1, rez)
  mgate:k = linsegr:k(0, 0.1, 1, 1, 0.5, 0.25, 0)
  outs ayn * amp * mgate, ayn * amp * mgate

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
