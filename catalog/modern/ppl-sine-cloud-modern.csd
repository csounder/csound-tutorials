<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ppl-sine-cloud-modern.csd: From One Sine to a Cloud
// Joachim Heintz. From The Csound Catalog: Dr.B's Models: Friends and Colleagues. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

// 1_12.csd in functional style

instr Cloud
  Density:k init 2
  if (metro:k(Density) == 1) then
  schedulek("PercSine", 0, random:k(1 / 3, 3), random:k(-30, -5), random:k(50, 70))
  Density = random:k(1, 3)
  endif
endin

instr PercSine
  iDb:i = p4
  MidiPitch:i = p5
  Env:a = transeg:a(ampdb(iDb), p3, -4, 0)
  Sine:a = poscil:a(Env, mtof(MidiPitch))
  outs Sine, Sine
endin
</CsInstruments>
<CsScore>
i "Cloud" 0 36
</CsScore>
</CsoundSynthesizer>
