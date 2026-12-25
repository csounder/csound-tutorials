<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-sleep-tolls-modern.csd: Sleep Tolls
// René Nyffenegger. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 10, 1, .3, .1, 0, .2, .02, 0, .1, .04)

instr 1

  p3 = p3 * 1.2

  len:i = p3
  dens:i = 1000
  amp:i = ampdb(p4)
  frq:i = cpspch(p5)

  a_grain_d:a init 0
  a_grain_dd:a init 0
  a_grain_ddd:a init 0
  a_grain_dddd:a init 0

  bend:k = expseg:k(2.02, len, 0.98)
  poff:k = expseg:k(1.1, len, 0.9)

  env:k = linseg:k(0, 0.02, amp, len - 0.02, 0)

  envs1:k = linseg:k(0, len / 7, 0.3, 4 * len / 7, 1, 2 * len / 7, 0)
  a_s1:a = oscili:a(envs1 * amp, frq / 2, 1)

  envs2:k = linseg:k(0, len / 7, 0.1, 4 * len / 7, 1, 2 * len / 7, 0)
  a_s2:a = oscili:a(envs2 * 0 * amp, frq, 1)

  a_grain:a = grain(env, frq * bend, dens, 10, frq * poff, 1 / frq, 1, 2, 0.2)

  k_d:k = expseg:k(0.7, len, 0.1)

  a_grain_d = (1 - k_d) * a_grain_d + k_d * a_grain
  a_grain_dd = (1 - k_d) * a_grain_d + k_d * a_grain

  a_grain_d = delay(a_grain_d, 0.98 / frq)
  a_grain_dd = delay(a_grain_dd, 0.99 / frq)
  a_grain_ddd = delay(a_grain_ddd, 1.00 / frq)
  a_grain_dddd = delay(a_grain_dddd, 1.01 / frq)

  a_out_l:a = butterbp((a_grain_d + a_grain_ddd) / 2, frq, 10)
  a_out_r:a = butterbp((a_grain_dd + a_grain_dddd) / 2, frq, 10)

  outs (a_out_l * 4 + a_s1 + a_s2) / 1560, (a_out_r * 4 + a_s1 + a_s2) / 1560

endin
</CsInstruments>
<CsScore>
i 1 0 3 60 7.04
i 1 + 3 60 7.04
i 1 + 3 60 7.07
i 1 + 3 60 7.02
i 1 + 3 60 7.04

// i1  0  3   60   9.04
// i1  +  3   60   9.07
// i1  +  3   60   9.02
// i1  +  3   60   9.07
// i1  +  3   60   9.04
</CsScore>
</CsoundSynthesizer>
