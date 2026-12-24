<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-sungmin-seq-modern.csd: Kick and Sequence at 113
// Sungmin Park. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

gTempo@global:k init (113 / 60) * 4

gSin@global:i = ftgen(1, 0, 1024, 10, 1)
gSample@global:i = ftgen(2, 0, 0, 1, "kick1.aif", 0, 4, 1)

schedule "clock", 0, -1
schedule "reverb", 0, -1
instr 1999  // the end
  event_i "e", 0, 45
endin

instr clock
  trig:k = metro(gTempo)
  kcount:k init 0
  if trig == 1 then
  schedulek "schedule", 0.0, 0.1, kcount
  kcount += 1
  endif
endin

instr schedule
  icount:i = p4
  if icount % 1 == 0 then
  schedule "_init_sound", 0.0, 0.3
  schedule "_bass", 0.0, 0.3
  endif
  if icount % 1 == 0 then
  schedule "_hihat", 0.0, random(0.03, 0.13)
  endif
  if icount % 4 == 0 then
  schedule "_init_sound", 0.0, (1 / i(gTempo)) * 6.
  schedule "_kick", 0.0, 1.0
  endif
endin

instr _init_sound
  freq:i = 110 * int(random(1, 3))
  ratio:i = 0.5 * int(random(1, 14))
  ndx:i = 2.
  attk:i = random(0.0, 1.0) > 0.5 ? 0.001 : 0.9
  env:a = linseg:a(0.0, p3 * attk, 0.2, p3 * (1 - attk), 0.0)
  mod:a = oscil:a(freq * ratio * ndx, freq * ratio)
  sig:a = oscil:a(env, freq + mod)
  al:a, ar:a pan2 sig, 0.5 + random(-0.4, 0.4)
  outs al * 0.51, ar * 0.51
  chnmix al * 0.3, "reverbL"
  chnmix ar * 0.3, "reverbR"
endin

instr _kick
  indx:a = line:a(0.0, p3, ftsr(gSample) * p3)
  sig:a = table:a(indx, gSample)
  sig = sig * 0.7
  outs sig * 0.51, sig * 0.51
endin

instr _hihat
  sig:a = noise(line:a(0.24, p3, 0.0), 0.0)
  outs sig * 0.51, sig * 0.51
endin

instr _bass
  sig:a = vco(line:a(0.2, p3, 0.0), 110, 1, 0, gSin)
  sig = lowpass2(sig, 400 + 400 * int(random(1, 10)), 4)
  outs sig * 0.51, sig * 0.51
  chnmix sig * 0.2, "reverbL"
  chnmix sig * 0.2, "reverbR"
endin

instr reverb
  al:a, ar:a reverbsc chnget:a("reverbL"), chnget:a("reverbR"), 0.9, 12000
  outs al * 0.51, ar * 0.51
  chnclear "reverbL", "reverbR"
endin
</CsInstruments>
<CsScore>
i 1999 0 45  // stops after 45 seconds
</CsScore>
</CsoundSynthesizer>
