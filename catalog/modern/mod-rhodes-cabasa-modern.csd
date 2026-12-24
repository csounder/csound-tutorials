<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-rhodes-cabasa-modern.csd: Rhodes with a Cabasa
// Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 10, 1)  // GEN10
Tab2@global:i = ftgen(2, 0, 256, 1, "fwavblnk.aiff", 0, 0, 0)  // GEN1

grvb@global:a init 0

instr 1  // FM Rhodes + Cabasa

  amp:k = p4
  freq:k = p5
  kc1:k = 6
  kc2:k = 0
  vdepth:k = 0.01
  vrate:k = 3
  fn1:i = 1
  fn2:i = 1
  fn3:i = 1
  fn4:i = 2
  vfn:i = 1

  jit:k = jitter(4, 1, 4)
  vib:k = lfo:k(6, 4 + jit, 1)

  jit2:k = jitter(5, 1, 4)
  vib2:k = lfo:k(7, 3 + jit2, 1)

  jit3:k = jitter(4, 2, 7)
  vib3:k = lfo:k(8, 1 + jit3, 1)

  // a1 oscil   20000, kvrate+440, 1
  a1:a = fmrhode(amp, freq + vib, kc1, kc2, vdepth, vrate, fn1, fn2, fn3, fn4, vfn)
  a2:a = fmrhode(amp, freq * 0.98 + vib2, kc1, kc2, vdepth, vrate, fn1, fn2, fn3, fn4, vfn)
  a3:a = fmrhode(amp, freq * 1.1 + vib3, kc1, kc2, vdepth, vrate, fn1, fn2, fn3, fn4, vfn)
  a4:a = cabasa(10000, 0.01)

  ipan:i = p6
  outs ((a1 + a2 + a3 + (a4 * 0.5)) * ipan) / 76205, ((a1 + a2 + a3 + (a4 * 0.5)) * (1 - ipan)) / 76205

  grvb = grvb + (a1 + a2 + a3 + (a4 * 0.5)) * 0.1

endin

instr 2

  sig:a = nreverb(grvb, 2.4, 0.1)
  outs sig / 76205, sig / 76205

  grvb = 0

endin
</CsInstruments>
<CsScore>
// Play Instrument #1 for two seconds.
i 2 0 10

i 1 0 .1 10000 110 1
i . + .  >     ~   ~
i . + .  >     ~   ~
i . + .  >     ~   ~
i . + .  >     ~   ~
i . + .  >     ~   ~
i . + .  >     ~   ~
i . + .  >     ~   ~
i . + .  >     ~   ~
i . + .  20000 220 0
e
</CsScore>
</CsoundSynthesizer>
