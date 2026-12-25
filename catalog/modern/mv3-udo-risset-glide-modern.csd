<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-udo-risset-glide-modern.csd: Risset's Glissando as an Opcode
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// RissGliss-Udo by Giorgio Zucco

opcode RissGliss(amp:i, freq:k, func:i):a

  // irise

  rise:i = 0.5
  env1:k = expseg:k(0.01, rise, amp * 1200, 1000 - rise, 1)
  k1:k = randi:k(freq * 0.05, 1, 0.2 / (1000))
  k2:k = randi:k(freq * 0.25, 0.1, 0.3 / (1000))
  a1:a = oscili:a(env1, freq + k1 + k2, func)
  env11:k = expseg:k(0.01, rise, amp * 0.83 * 1200, 1000 - rise, 1)
  k11:k = randi:k(freq * 0.05 * 1.154, 1, 0.2 / (1000))
  k12:k = randi:k(freq * 0.25 * 1.154, 0.1, 0.3 / (1000))
  a11:a = oscili:a(env11, freq * 1.154 + k11 + k12, func)
  env21:k = expseg:k(0.01, rise, amp * 0.33 * 1200, 1000 - rise, 1)
  k21:k = randi:k(freq * 0.051 * 0.417, 1, 0.2 / (1000))
  k22:k = randi:k(freq * 0.25 * 1.417, 0.1, 0.3 / (1000))
  a21:a = oscili:a(env21, freq * 1.417 + k21 + k22, func)
  env31:k = expseg:k(0.01, rise, amp * 0.67 * 1200, 1000 - rise, 1)
  k31:k = randi:k(freq * 0.05 * 1.604, 1, 0.2 / (1000))
  k32:k = randi:k(freq * 0.25 * 1.604, 0.1, 0.3 / (1000))
  a31:a = oscili:a(env31, freq * 1.604 + k31 + k32, func)
  env41:k = expseg:k(0.01, rise, amp * 1200, 1000 - rise, 1)
  k41:k = randi:k(freq * 0.05 * 2.521, 1, 0.2 / (1000))
  k42:k = randi:k(freq * 0.25 * 2.521, 0.1, 0.3 / (1000))
  a41:a = oscili:a(env41, freq * 2.521 + k41 + k42, func)
  env51:k = expseg:k(0.01, rise, amp * 0.33 * 1200, 1000 - rise, 1)
  k51:k = randi:k(freq * 0.05 * 2.792, 1, 0.2 / (1000))
  k52:k = randi:k(freq * 0.25 * 2.792, 0.1, 0.3 / (1000))
  a51:a = oscili:a(env51, freq * 2.792 + k51 + k52, func)
  env61:k = expseg:k(0.01, rise, amp * 0.33 * 1200, 1000 - rise, 1)
  k61:k = randi:k(freq * 0.05 * 3.383, 1, 0.2 / (1000))
  k62:k = randi:k(freq * 0.25 * 3.383, 0.1, 0.3 / (1000))
  a61:a = oscili:a(env61, freq * 3.383 + k61 + k62, func)
  a1 = (a1 + a11 + a21 + a31 + a41 + a51 + a61) * 0.01

  // kenv71 expseg .01, irise, 1, 100*.5, 1, 100*.5-irise, 1

  // kdeclick linsegr  0,.1,1,.3,.5,0.001,.01
  declick:k = linsegr:k(0.01, 0.01, 1, 0.33 * 1, 0)

  xout (a1) * declick * 0.02  // write output

endop

instr 1
  amp:i = 15000 * p5 / 127

  freq:i = cpsmidinn(p4)

  a1:a = RissGliss(amp, freq, 1)

  outs a1 / 32768, a1 / 32768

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
