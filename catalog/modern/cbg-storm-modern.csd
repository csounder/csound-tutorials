<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-storm-modern.csd: Stormy Weather: Wind and Rain
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Initialize the global variables.
// sr is set by the host
seed 0
instr 1999                  // the end
  event_i "e", 0, 30
endin

instr 1
  gWind@global:k init 1     // Wind
  gWindLev@global:k init 0.5 // WindLev, 0 to 1

  Thunder:k init 0          // Thunder
  ThunderDur:k init 11      // ThunderDur, 4 to 25
  ThunderDist:k = scale(0.1, 1, 1.7)

  Rain:k init 1             // Rain

  if trigger:k(gWind, 0.5, 0) == 1 then
  event "i", 2, 0, 3600
  endif

  if trigger:k(Thunder, 0.5, 0) == 1 then
  event "i", 3, 0, ThunderDur, ThunderDist
  event "i", 3, 0, ThunderDur, ThunderDist
  endif

  if trigger:k(Rain, 0.5, 0) == 1 then
  event "i", 4, 0, 3600
  elseif trigger:k(Rain, 0.5, 1) == 1 then
  turnoff2 4, 0, 1
  endif

endin

opcode Wind, aa, ip
  Layers:i, iCount:i xin
  aML:a = a(0)
  aMR:a = a(0)
  kdB:k = rspline:k(-3, 0, 5, 15)
  env:k = expseg:k(0.01, 4, 1, 1, 1)
  aNoise:a = dust2:a(0.02 * ampdbfs(kdB) * env * gWindLev, 12000)
  kCF:k = rspline:k(8, 12.5, 0.1, 0.2)
  kBW:k = rspline:k(0.04, 0.2, 0.2, 2)
  aNoise = reson(aNoise, cpsoct(kCF), cpsoct(kCF) * kBW, 2)
  kpan:k = rspline:k(0.1, 0.9, 0.4, 0.8)
  aL:a, aR:a pan2 aNoise, kpan
  if iCount < Layers then
  aML, aMR Wind Layers, iCount + 1
  endif
  xout aL + aML, aR + aMR
endop

instr 2                     // howling wind
  if gWind == 0 then
  turnoff
  endif
  Layers:k init 2           // WindLayers, 1 to 10
  if changed(Layers) == 1 then
  reinit RELAYER
  endif
RELAYER:
  aL:a, aR:a Wind i(Layers)
  outs aL * 30, aR * 30

  chnmix aL * 0.3, "SendL"  // also send to the reverb
  chnmix aR * 0.3, "SendR"
endin

instr 3                     // thunder
  env:k = expseg:k(0.01, 0.05, 1, 0.1, 0.5, p3 - 0.01, 0.01)
  Nse:a = pinkish(env * 0.6)
  kCF:k = expon:k(p4, p3, 0.03)
  CFoct:k = randomh:k(2 * kCF, 6 * kCF, 20)
  Nse = reson(Nse * 3, a(cpsoct(CFoct)), a(cpsoct(CFoct) * 5), 1)
  Nse = butlp(Nse, 1000)
  ipan:i = random:i(0, 1)
  aL:a, aR:a pan2 Nse, ipan
  outs aL * 30, aR * 30
  chnmix aL * 0.15, "SendL" // also send to the reverb
  chnmix aR * 0.15, "SendR"
endin

instr 4                     // rain
  RainMix:k init 0.5        // RainMix, 0 to 1
  RainDens:k init 0.5       // RainDens, 0 to 1

  Trig:k = dust:k(1, 500 * RainDens)
  env:k = linsegr:k(0, 2, 1, 5, 0)
  schedkwhen Trig, 0, 0, 5, 0, 0.008, env * (1 - sqrt(RainMix))
  Nse:a = dust2:a(0.1 * env * sqrt(RainMix), 3000 * RainDens)
  Nse2:a = dust2:a(0.1 * env * sqrt(RainMix), 1500 * RainDens)
  Nse = butlp(Nse, 1000)
  Nse2 = butlp(Nse2, 1000)
  outs Nse * 30, Nse2 * 30
endin

instr 5                     // rain
  CPS1:i = random:i(10, 11)
  CPS2:i = random:i(13, 14)
  idB:i = random:i(-10, -32)
  CPS:a = expon:a(cpsoct(CPS1), p3, cpsoct(CPS2))
  Env:a = expon:a(1, p3, 0.001)
  Sig:a = poscil:a(Env * ampdbfs(idB) * p4, CPS)
  Sig = buthp(Sig, 9000)
  ipan:i = random:i(0, 1)
  aL:a, aR:a pan2 Sig, ipan
  outs aL * 30, aR * 30
  chnmix aL * 0.3, "SendL"  // also send to the reverb
  chnmix aR * 0.3, "SendR"
endin

instr 999                   // reverb
  InL:a = chnget:a("SendL")
  InR:a = chnget:a("SendR")
  aL:a, aR:a reverbsc InL, InR, 0.9, 12000
  outs aL * 30, aR * 30
  chnclear "SendL"
  chnclear "SendR"
endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
i 1    0 36

i 999 0 36
</CsScore>
</CsoundSynthesizer>
