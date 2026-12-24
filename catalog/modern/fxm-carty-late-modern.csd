<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-carty-late-modern.csd: Reverb from the Ear
// Brian Carty. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

gsrc@global:a init 0  // global

instr 1               // a plucked string, distorted and filtered

  amp:i = 0.46
  cps:i = cpspch(p4)

  a1:a = pluck(amp, cps, cps, 0, 1)
  dist:a = distort1(a1, 10, 0.5, 0, 0)
  filt:a = moogladder(dist, 8000, 0.5)
  aout:a = linen:a(filt, 0, p3, 0.01)

  gsrc = gsrc + aout

endin

instr 10              // uses output from instr1 as source

  // non-natural later reverb
  rt60low:i = 80
  rt60high:i = 75

  revl:a, revr:a, del:i hrtfreverb gsrc, rt60low, rt60high, "hrtf-44100-left.dat", "hrtf-44100-right.dat"

  outs (revl * 0.5) * 0.72, (revr * 0.5) * 0.72

  gsrc = 0

endin
</CsInstruments>
<CsScore>
// Play Instrument 1: a simple arpeggio
i 1 0 .2  8.00
i 1 + .2  8.04
i 1 + .2  8.07
i 1 + .2  8.11
i 1 + .2  9.02
i 1 + 1.5 8.11
i 1 + 1.5 8.07
i 1 + 1.5 8.04
i 1 + 1.5 8.00
i 1 + 1.5 7.09
i 1 + 4   8.00

// Play Instrument 10 for 13 seconds.
i 10 0 45
</CsScore>
</CsoundSynthesizer>
