<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-park-ambient-modern.csd: Ambient
// Sungmin Park. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

seed 0

gTempo@global:k init 60
gResolution@global:k init 48

gRevL@global:a init 0
gRevR@global:a init 0
gDelL@global:a init 0
gDelR@global:a init 0

gkRain@global:k init 0.6

schedule "reverb", 0, -1
schedule "delay", 0, -1
schedule "clock", 0, -1
schedule "rain", 0, -1
instr 1999                  // the end
  event_i "e", 0, 180
endin

instr rain
  env:k = lag:k(gkRain, 8.0)
  al:a = dust2:a(0.5, 700)  // the recording of rain is not in the folder: drops from noise
  ar:a = dust2:a(0.5, 700)
  al = buthp(al, 900)
  ar = buthp(ar, 900)
  outs al * env, ar * env
endin

instr clock
  trig:k = metro(gTempo / 60 * gResolution)
  kcount:k init 0
  if trig == 1 then
  schedulek "schedule", 0.0, 0.1, kcount
  kcount += 1
  endif
endin

instr schedule
  icount:i = p4
  iscale:i[] = fillarray:i(0, 2, 4, 6, 7, 9, 11)
  if icount % (i(gResolution) / (1 / (4))) == 0 then
  schedule "sawPad", 0, 6, 48
  schedule "sawPad", 0, 6, 67
  schedule "sawPad", 0, 6, 71
  schedule "ambient", 0, 6, 48
  schedule "ambient", 0, 6, 55
  schedule "ambient", 0, 6, iscale[random(0, lenarray(iscale))] + 60
  schedule "ambient", 0, 6, iscale[random(0, lenarray(iscale))] + 72
  endif
  if icount % (i(gResolution) / (1 / (1))) == 0 && rnd(1.0) > 0.3 then
  schedule "bell", 0, 4, iscale[random(0, lenarray(iscale))] + 72
  endif
  if icount % (i(gResolution) / (1 / (8))) == 0 then
  schedule "pulse", 0, 0.1, 67
  schedule "pulse", 4, 0.1, 67
  imax:i = floor(random(3, 8))
  cnt:i = 0
  while cnt < imax do
  schedule "pulse", 7 + ((1 / imax) * cnt), 0.1, iscale[random(0, lenarray(iscale))] + 72
  cnt = cnt + 1
  od
  endif
endin

instr pulse
  env:k = line:k(0.1, p3, 0.0)
  sig:a = vco2(env, cpsmidinn(p4), 2, 0.5)
  outs sig, sig
  gRevL += sig * 0.3
  gRevR += sig * 0.3
  gDelL += sig * 0.3
  gDelR += sig * 0.3
endin

instr bell
  env:k = line:k(0.036, p3, 0.0)
  freq:i = cpsmidinn(p4)
  a1:a = foscil(env, freq, 1, 1, 0.7)
  a2:a = foscil(env, freq, 1, 7, 0.7)
  a3:a = foscil(env, freq, 1, 14, 0.7)
  sig:a = (a1 + a2 + a3) * 0.7
  outs sig, sig
  gRevL += sig * 0.3
  gRevR += sig * 0.3
  gDelL += sig * 0.3
  gDelR += sig * 0.3
endin

instr sawPad
  env:k = linseg:k(0.0, p3 * 0.2, 0.02, p3 * 0.6, 0.02, p3 * 0.2, 0.0)
  freq:i = cpsmidinn(p4)
  al:a = vco2(env * 2, freq)
  ar:a = vco2(env * 2, freq + 2)
  outs butterlp(al, 1000), butterlp(ar, 1000)
endin

instr ambient
  env:k = linseg:k(0.0, p3 * 0.2, 0.02, p3 * 0.6, 0.02, p3 * 0.2, 0.0)
  freq:i = cpsmidinn(p4)
  a1:a = foscil(env, freq, 1, 1, 1)
  a2:a = foscil(env, freq, 1, 2, 0.7)
  a3:a = foscil(env, freq, 1, 7, 0.4)
  klfo:k = randi:k(0.3, 0.4)
  klfo = abs(klfo) + 0.3
  a4:a = foscil(env * klfo, freq, 1, 14, 0.3)
  mod:a = oscil:a(1000, 4000)
  a5:a = oscil:a(env, freq + mod)
  sig:a = (a1 + a2 + a3 + a4 + a5) * 1.4
  al:a, ar:a pan2 sig, oscil:k(0.3, 0.4) + 0.5
  outs al, ar
  gRevL += al * 0.3
  gRevR += ar * 0.3
endin

instr reverb
  al:a, ar:a reverbsc gRevL, gRevR, 0.9, 12000
  outs al, ar
  gRevL = 0
  gRevR = 0
endin

instr delay
  al:a = vdelay(gDelL, 60 / gTempo * (1000 / 2), 4000)
  ar:a = vdelay(gDelR, 60 / gTempo * (1000 / 3), 4000)
  outs al, ar
  gDelL = al * 0.3
  gDelR = ar * 0.3
endin
</CsInstruments>
<CsScore>
i 1999 0 180  // stops after 180 seconds
</CsScore>
</CsoundSynthesizer>
