<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-compress-modern.csd: Plucks Multiplied with Themselves
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 7, -1, 256, 1, 256, -1, 512, 0, 7168, 0)
Tab3@global:i = ftgen(3, 0, 8192, 7, .001, 4096, 1, 4096, .001)
Tab5@global:i = ftgen(5, 0, 1025, 7, 1, 512, 1, 513, .5)

gsig@global:a init 0

// pluck
instr 1

  fqc:i = cpspch(p5)
  amp:k = linseg:k(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0)

  sig:a = oscil:a(amp, fqc, 1)
  gsig = gsig + sig

endin

// pluck
instr 2

  fqc:i = cpspch(p5)
  amp:k = linseg:k(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0)

  sin1:a = pluck(amp, fqc, fqc, p6, p7)
  sig1:a = butterhp(sin1, 10)
  sig:a = butterlp(sig1, 5000)
  // out    asig
  gsig = gsig + sig

endin

// compressor
instr 3

  amp:k = rms(gsig, p4)

  ampn:k = amp / 40000
  kcomp:k = tablei:k(ampn, p5, 1, 0.5)
  acomp:a = kcomp * gsig

  outs (p6 * acomp) / 32768, (p6 * acomp) / 32768
  gsig = 0

endin

// noise gate
instr 4

  amp:k = rms(gsig, p4)

  ampn:k = amp / 40000
  kcomp:k = tablei:k(ampn, p5, 1, 0.5)
  acomp:a = kcomp * gsig

  outs (p6 * acomp) / 32768, (p6 * acomp) / 32768
  gsig = 0

endin

// ring modulator
instr 5
  outs (gsig * gsig / 2000000) / 32768, (gsig * gsig / 2000000) / 32768
endin
</CsInstruments>
<CsScore>
// An attempt at emulating tube distortion.

// SINE WAVE
// TRIANGLE WAVE
// EXP WAVE

// COMPRESSION CURVE

// COMPRESSOR
//   Sta Dur  Frqc  Table  PostGain
// i3 0   1.6  10    5      1

// RING MODULATOR
// Sta Dur
i 5 0 1.6

// i1 0   .5  20000 8.00

// PLUCK USE FUNC 2 FOR DISTORTION
//  Sta Dur Amp   Fqc  Func Meth
i 2 0.0 1.6 30000 7.00 0    1
i 2 0.2 1.4 24000 7.05 .    .
i 2 0.4 1.2 11000 8.00 .    .
i 2 0.6 1.0 20000 8.05 .    .
i 2 0.8 0.8 30000 7.00 .    .
i 2 1.0 0.6 24000 7.05 .    .
i 2 1.2 0.4 11000 8.00 .    .
i 2 1.4 0.2 20000 8.05 .    .
</CsScore>
</CsoundSynthesizer>
