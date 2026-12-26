<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-air-raid-siren-modern.csd: Air Raid Siren
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Initialize the global variables.

giRatios@global:i[] = fillarray:i(1 / 1, 2 / 1, 3 / 2, 4 / 3, 5 / 4, 6 / 5, 7 / 6, 8 / 7, 3 / 1, 5 / 3, 7 / 5, 9 / 7, 4 / 1, 5 / 2, 7 / 4, 8 / 5, 10 / 7)
giRatioN@global:i[] = fillarray:i(2, 4, 3, 4, 5, 6, 7, 8, 6, 5, 7, 9, 8, 5, 7, 8, 10)
giRatioD@global:i[] = fillarray:i(2, 2, 2, 3, 4, 5, 6, 7, 2, 3, 5, 7, 2, 2, 4, 5, 7)

gWave@global:i = ftgen(101, 0, 512, 10, 1)

instr 1
  kOn:k init 1                               // On
  Latch:k init 1                             // Latch
  if changed:k(Latch) == 1 then
  Smsg:S = sprintfk("latched(%d)", Latch)

  endif

  if changed:k(kOn) == 1 then

  endif

  Level:k init 0.8                           // Level, 0 to 1
  Speed:k init 470                           // Top speed, 10 to 2000
  RiseDamp:k init 0.5                        // Rise, 0.01 to 10
  FallDamp:k init 4                          // Fall, 0.01 to 10
  kClip:k init 0.3                           // Clip, 0 to 1
  Skew:k init 0.9                            // Skew, 0 to 1
  HornFrq:k = 500                            // Horn frequency, 50 to 5000
  PortTime:k = linseg:k(0, 0.001, 0.05)
  HornFrq = portk(HornFrq, PortTime)
  HornRes:k init 0.3                         // Horn resonance, -0.9 to 0.9
  LoCut:k init 2                             // Low cut, 1 to 8
  HiCut:k init 3000                          // High cut, 50 to 8000
  Ratio:k = giRatios[6 - 1]
  kPan:k init 0.4                            // Pan, 0 to 1
  Dist:k init 0.5                            // Distance, 0 to 0.99
  PTime:k = kOn > 0.5 ? RiseDamp : FallDamp  // it seems helpful to use a different portamento time if the siren is rising or falling
  Amp:k = portk(kOn, PTime)                  // apply portamento (lap) to create the amplitude of the siren
  CPS:k = limit:k(portk:k(kOn * Speed, PTime), 10, 20000) // apply portamento (lap) to create the frequency value of the siren (the maximum frequency of the siren is 470 hertz)
  Wob:k = jspline:k(0.05, 1, 20)             // a bit of analogue jitter

  MinSweep:k init 24                         // Rounding, 4 to 64

  if changed:k(MinSweep) == 1 then
  reinit RESTART
  endif
RESTART:
  // generate the two tones
  Siren1:a, a_:a squinewave a(CPS * semitone(Wob)), a(kClip), a(-Skew), a(0), i(MinSweep)
  if Ratio > 1 then
  Siren2:a, a_ squinewave a(CPS * (Ratio) * semitone(Wob)), a(kClip), a(-Skew), a(0), i(MinSweep)
  else
  Siren2 = 0
  endif

  // update waveform view
  Wave:a, Sync:a squinewave a(CPS), a(kClip), a(-Skew), a(0), i(MinSweep), 0
  aPtr:a = phasor:a(CPS)
  tablew Wave, aPtr, 101, 1

  rireturn
  Siren:a = Siren1 + Siren2                  // mix of the two halves of the siren
  Siren = buthp(Siren, limit:k(CPS * port:k(LoCut, 0.05), 20, sr / 2)) // highpass filter the siren

  // filtering...
  Siren = dcblock2(Siren)                    // DC block the siren (this is another highpass filter but it seems to help).
  Siren = butlp(Siren, port:k(HiCut, 0.05))
  // a short delay is applied the siren to emulate the pipe. This is like a comb filtering effect
  Siren = flanger(Siren, a(1 / HornFrq), HornRes)

  // stereo placement
  aL:a, aR:a pan2 Siren * Amp^2 * (1 - Dist) * Level, kPan // pan the siren left or right according to the direction indicated in the score p-field
  outs aL * 2.6, aR * 2.6
  // send some of the signal through a reverb
  RvbSend:i = 2
  chnmix aL * RvbSend * Dist, "SendL"
  chnmix aR * RvbSend * Dist, "SendR"

  chnset CPS / 2000, "VU_SPEED"

  // meter
  if metro:k(10) == 1 then
  reinit REFRESH_METER
  endif
REFRESH_METER:
  res:k init 0
  res = peak(aL)
  rireturn
  res = lagud:k(res, 0.01, 0.01)
  chnset res, "VU_LEVEL"

  if changed:k(6) == 1 then

  Cnt:k = 1
  while Cnt <= 10 do
  SID:S = sprintfk("Fins1_ident%d", Cnt)

  SID = sprintfk("Fins2_ident%d", Cnt)

  Cnt += 1
  od
  endif

  // Draw fins
  kPtr:k = phasor:k(CPS / 100)

  if metro(30) == 1 then
  Cnt = 1
  // kNFins = 5
  NFins:k = giRatioN[6 - 1]
  Wid:k = 100 / NFins
  Wid *= (100 + Wid) / 100
  while Cnt <= NFins do
  Ptr1:k = wrap:k(kPtr + ((Cnt - 1) / NFins), 0, 1)

  SID = sprintfk("Fins1_ident%d", Cnt)

  Cnt += 1
  od

  Cnt = 1
  // kNFins = 6
  NFins = giRatioD[6 - 1]
  Wid = 100 / NFins
  Wid *= (100 + Wid) / 100
  while Cnt <= NFins do
  Ptr1 = wrap:k(kPtr + ((Cnt - 1) / NFins), 0, 1)

  SID = sprintfk("Fins2_ident%d", Cnt)

  Cnt += 1
  od

  endif

endin

instr 99                                     // reverb
  InL:a = chnget:a("SendL")
  InR:a = chnget:a("SendR")
  chnclear "SendL"
  chnclear "SendR"

  aDl:a, aDR:a init 0
  aDL:a delayr 0.471
  delayw InL * 0.3 + aDR * 0.4
  aDR delayr 0.471
  delayw InR * 0.3 + aDL * 0.4

  aL:a, aR:a reverbsc InL + aDL, InR + aDR, 0.8, 3000
  outs aL * 2.6, aR * 2.6
endin
</CsInstruments>
<CsScore>
i 1 0 24
e 26
</CsScore>
</CsoundSynthesizer>
