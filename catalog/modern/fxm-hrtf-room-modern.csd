<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-hrtf-room-modern.csd: The Fox in a Room for Two Ears
// Brian Carty. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsrc@global:a init 0                      // global

instr 1
  aout:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  gsrc = gsrc + aout
endin

instr 10                                  // uses output from instr1 as source
  // non-natural later reverb
  rt60low:i = 80
  rt60high:i = 75
  revl:a, revr:a, del:i hrtfreverb gsrc, rt60low, rt60high, "hrtf-44100-left.dat", "hrtf-44100-right.dat"
  outs (revl * 0.5) * 2.8, (revr * 0.5) * 2.8
  gsrc = 0
endin
</CsInstruments>
<CsScore>
i 1  0 45
i 10 0 45
</CsScore>
</CsoundSynthesizer>
