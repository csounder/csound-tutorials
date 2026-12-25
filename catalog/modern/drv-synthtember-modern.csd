<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-synthtember-modern.csd: Synthtember
// Marko. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 11, 1)

// hello :3

// order of hand changes
// 0) Pad + delay melody root
// 1) Pad + delay melody root + melody bells
// 2) Pad + delay melody root + melody bells + reverb
// 3) full delay added
// 4) bass trigger added
// 5) Other pad added
// 6) Sparkle on main pad start
// 7) Other lead introduced
// 8) Introduce odds of other pad variance
// 9) pad and otherpad role swap!!
// 10) spectral processing on pad added
// 11) extra harmony to da melody bell
// 12) pad variance odds decreased
// 13) same for other pad ^^
// 14) another reverb for depth with all pads and melody
// 15) lead distorted
// 16) flanger on main reverb
// 17) iother lead distorted
// 18) pvsfreeze thing on pad
// 19) wack harmony on melody
// 20) BIG sparkle
// 21) crunch texture addition
seed 0
gDSig@global:a init 0
gifn@global:i = ftgen(0, 0, 257, 9, 0.5, 1, 270)
gRSend@global:a init 0
gaRSend2@global:a init 0
gkNotes@global:k[] = fillarray:k(0, 7, -7, 4, -5, 5, 12, 19)
gkInteract@global:k[] = fillarray:k(0, 2, 4, 5, 7, 11, 12, 14, 16)
gkHands@global:k[] init 30
gkHandsLeads@global:k[] init 4
gIndex@global:k init 0
instr 1999                   // the end
  event_i "e", 0, 45
endin

instr triggers
  Threshold:k init 10
  Threshold2:k init 10
  BassFlag:k init 0
  BassOdds:k init 9
  SpectralOdds:k init 3
  Counter:k init 1
  gmetro@global:k = metro(0.1)
  gmetro4@global:k = metro(2)
  gmetro3@global:k = metro(0.3)
  gmetro2@global:k = metro(1)
  gmetro5@global:k = metro(3)
  Metro4Counter:k init 0
  if gmetro == 1 then
  Counter = 1
  LinePlay:k = random:k(0, 10)
  gFreq@global:k = random:k(55, 65)
  if gkHands[9] == 1 then
  NotePad:k = random:k(0, 6)
  event "i", "otherPad", 0, 10, gFreq, 1
  event "i", "otherPad", 0, 6, (gFreq + gkNotes[floor(NotePad)]) + 7, 1
  if LinePlay > SpectralOdds then
  event "i", "pad", 0, 10, gFreq, 0, 1
  endif
  else
  event "i", "pad", 0, 10, gFreq, 0, 0
  endif
  SparklePlay:k = random:k(0, 10)
  if SparklePlay > 0 then
  event "i", "sparkle", 0, 5, gFreq
  endif
  if LinePlay > BassOdds then
  event "i", "descendingLine", 0, 10, 0
  if BassFlag == 1 then
  BassFlag = 0
  BassOdds = 9
  else
  BassFlag = 1
  BassOdds = 5
  endif
  endif
  endif

  if gmetro2 == 1 then
  NotePlay:k = random:k(0, 10)
  event "i", "melody", 0, 2, gFreq, Counter, 0
  Counter = Counter * 2 / 3
  endif

  if gmetro2 == 1 then
  NotePlay = random:k(0, 10)
  if NotePlay > 6 then
  event "i", "melodyNotes", 0, 5, floor(random(1, 6))
  endif

  if gmetro3 == 1 then
  NotePad = random:k(0, 6)
  HarmonyTest:k = random:k(0, 10)
  event "i", "otherPad", 0, 6, gFreq + gkNotes[floor(NotePad)], 0
  event "i", "otherLead", 2, 4, gFreq + gkNotes[floor(NotePad)]
  if gkHands[7] == 1 then
  Threshold = 6
  else
  Threshold = 10
  endif
  if gkHands[12] == 1 then
  Threshold = 2
  endif
  if Threshold < HarmonyTest then
  if gkHands[9] == 1 then
  if gkHands[11] == 1 then
  event "i", "pad", 0, 10, gFreq, 1, 0
  event "i", "otherPad", 0, 6, (gFreq + gkNotes[floor(NotePad)]) + 7
  else
  event "i", "pad", 0, 10, gFreq, 1, 0
  endif
  else
  event "i", "otherPad", 0, 6, (gFreq + gkNotes[floor(NotePad)]) + 7
  endif
  endif
  if gkHands[8] == 1 then
  Threshold2 = 8
  else
  Threshold2 = 10
  endif
  if gkHands[12] == 1 then
  Threshold2 = 2
  endif
  if Threshold2 < HarmonyTest then
  event "i", "pad", 0, 6, (gFreq + gkNotes[floor(NotePad)]) + 7, 1
  endif
  endif
  if gmetro4 == 1 && BassFlag == 1 then
  Metro4Counter += 1
  random4:k = random:k(0, 5)
  if Metro4Counter > 7 && random4 > 2.5 then
  turnoff2 4, 0, 0
  event "i", "bassySound", 0, 6, gFreq - 24 + gkNotes[floor(random4)], random(0, 100), 1
  Metro4Counter = 0
  endif
  endif
  endif
  if gmetro5 == 1 then
  if gkHands[20] == 1 then
  HarmonyTest = random:k(0, 10)

  if HarmonyTest > 8 then
  event "i", "texture", 0, 1.5
  endif
  endif
  endif
endin

instr melodyNotes
  metro3:k = metro(2)
  Counter:k init 0
  if metro3 == 1 && Counter != p4 then
  Note:k = random:k(0, 7)
  if gkHands[0] == 1 then
  event "i", "melody", 0, 3, gFreq + gkNotes[Note], 0.7, 1
  if gkHands[18] == 1 then
  event "i", "melody", 0, 3, gFreq + gkNotes[Note] - 7, 0.7, 1
  event "i", "melody", 0, 3, gFreq + gkNotes[Note] - 14, 0.7, 1
  endif
  endif
  if Note % 2 == 0 then
  event "i", "sparkle", 0, 4, gFreq + gkNotes[Note], 0.7
  endif
  Counter = Counter + 1
  endif
endin

instr interactiveLead

  Hand1:a = oscil:a(0.3, cpsmidinn(gFreq + gkHandsLeads[0]))
  Hand2:a = oscil:a(0.3, cpsmidinn(gFreq + gkHandsLeads[1]))
  Hand3:a = oscil:a(0.3, cpsmidinn(gFreq + gkHandsLeads[2]))
  Hand4:a = oscil:a(0.3, cpsmidinn(gFreq + gkHandsLeads[3]))

  aSum:a = Hand1 + Hand2 + Hand3 + Hand4
  outall aSum * 0.52
endin

instr pad
  gFreq = p4
  ADSRType:k = p5
  SpectralFlag:k = p6
  if ADSRType == 1 then
  Env1:k = adsr:k(1, 2, 0.3, 3)
  Env2:k = adsr:k(3, 0.1, 1, 2.9)
  else
  Env1 = adsr:k(4, 2, 0.3, 4)
  Env2 = adsr:k(6, 0.1, 1, 3.9)
  endif
  kLFO:k = lfo:k(1, 0.2)
  Sig:a = oscil:a(0.08, cpsmidinn(gFreq - 12))
  SigB:a = oscil:a(0.07, cpsmidinn(gFreq - 17))
  Sig1:a = oscil:a(0.2, cpsmidinn(gFreq))
  Sig2:a = oscil:a(0.1, cpsmidinn(gFreq - 7))
  Sig3:a = oscil:a(0.15, cpsmidinn(gFreq - 5))
  Sig4:a = oscil:a(0.1, cpsmidinn(gFreq + 7) + (kLFO * 0.5))
  Sig5:a = oscil:a(0.1, cpsmidinn(gFreq + 12))
  Sig6:a = oscil:a(0.1, cpsmidinn(gFreq + 19) + (kLFO * 0.5))
  aSum:a = ((Sig1 + Sig2 + Sig3 + Sig) * Env1) + ((Sig4 + Sig5 + Sig6 + SigB) * Env2)
  Filt:a = butterlp(aSum, 800 + ((1000 * kLFO) + 400))
  if SpectralFlag == 1 then
  bin:k = oscil:k(0.1, betarand(4, 0, 0) - 5, 1)
  fSig:f = pvsanal(Filt, 1024, 256, 2048, 0)

  fThing:f = pvsarp(fSig, bin, 0.5, 5)
  aOut:a = pvsynth(fThing)
  outall aOut * 0.52
  gRSend = aOut * 0.08
  if gkHands[17] == 1 then
  trig:k = oscil:k(3, 2, 1)  // trigger
  fThing = pvsfreeze(fSig, abs(trig), abs(trig))
  Freeze:a = pvsynth(fThing)
  outall Freeze * 0.52
  endif
  else
  outall Filt * 0.52
  gRSend = Filt * 0.1 * gkHands[1]
  gaRSend2 = gaRSend2 + (Filt * 0.2)
  endif
endin

instr bassySound
  Freq:k = cpsmidinn:k(p4)
  FMSig:a = poscil:a(p5, Freq * 2)
  Sig1:a = poscil:a(0.2, Freq + FMSig)
  Sig2:a = noise(0.005, 0)
  if p6 == 1 then
  Env:k = adsr:k(0.5, 0.5, 0.8, 6)
  else
  Env = line:k(1, 1, 0.01)
  endif
  aSum:a = Sig1 + Sig2
  outall (aSum * Env * gkHands[3]) * 0.52
endin

instr descendingLine
  Counter:k init 0
  while Counter < 6 do
  Test:k = (floor(gFreq + 1) - (Counter * -7)) - 36
  if (Counter % 2) == 1 then
  event "i", "bassySound", (6 - Counter + 1) * 0.5, 1, floor(Test), Counter * 50, 0
  else
  event "i", "bassySound", (6 - Counter + 1) * 0.5, 1, floor(Test), Counter * 50, 0
  endif
  Counter += 1
  od
endin

instr melody
  Fdback:k = 0.7
  DelayFlag:k = p6
  Env:k = adsr:k(0.1, 1.3, 0, 0.1)
  amp:k = 0.3
  freq:k = cpsmidinn(p4)
  mul:k = line:k(0, p3, 1)
  Sig:a = gbuzz(0.3, freq, 4, 6, mul, 1)
  Sig2:a = gbuzz(0.15, freq * 1.5, 4, 6, mul, 1)
  Sig3:a = gbuzz(0.2, freq / 2, 4, 6, mul, 1)
  if gkHands[11] == 1 then
  aSum:a = (Sig + Sig2 + Sig3) * 0.8
  else
  aSum = Sig
  endif
  outall (0.7 * (aSum / 2) * Env * p5) * 0.52
  if DelayFlag == 1 then
  gDSig += (Env * Sig * 0.15)
  endif
  gaRsend2@global:a = gaRSend2 + (aSum * 0.3)
endin

instr otherLead
  Freq:k = cpsmidinn:k(p4 + 12 + 7 + 12)
  Sig1:a = poscil:a(0.2, Freq, 1)
  Sig2:a = poscil:a(0.2, Freq + 5, 1)
  aEnv:a = adsr:a(2, 1, 0.7, 3)
  aSum:a = Sig1 + Sig2
  aOut:a, Dummy:a reverbsc aSum, aSum, 0.95, 20000, sr, 0
  if gkHands[14] == 1 then
  kLFO:k = lfo:k(0.1, 1)
  Filt:a = reson(aOut, 1000 * (kLFO * 1000), 300)
  kEnv:k = line:k(1, 4, 0.0001)
  outall (Filt * 0.02 * kEnv) * 0.52
  else
  outall (aOut * 0.2 * aEnv * gkHands[6]) * 0.52
  endif
endin

instr sparkle
  Freq:k = cpsmidinn:k(p4)
  Env:k = adsr:k(0.01, 3, 0, 1)
  Sig:a = vco2(0.2, Freq * 3, 12)
  Sig2:a = vco2(0.1, Freq * 1.5, 12)
  Sig3:a = vco2(0.1, Freq * 2.9, 12)
  Sig4:a = vco2(0.1, Freq / 4, 12)
  if gkHands[19] == 1 then
  aSum:a = butterlp((Sig + Sig2 + Sig3 + Sig4) * 0.6, Freq * 2)
  else
  aSum = butterlp(Sig + Sig2, Freq * 2)
  endif
  gRSend += aSum * 1 * Env * gkHands[5]
  gDSig += aSum * 0.2 * Env * gkHands[5]
  if gkHands[16] == 1 then
  kLFO:k = lfo:k(0.1, 1)
  aOut:a = distort(aSum, kLFO, gifn)
  outall (aOut * 0.7 * Env) * 0.52
  else
  outall (0.7 * aSum * Env * gkHands[5]) * 0.52
  endif
endin

instr otherPad
  Freq:k = cpsmidinn:k(p4 + 12)
  ADSRFlag:k = p5
  if ADSRFlag == 1 then
  Env:a = adsr:a(2, 5, 0.3, 8)
  else
  Env = adsr:a(2, 1, 0.7, 3)
  endif
  Sig1:a = poscil:a(0.2, Freq, 1)
  Sig2:a = poscil:a(0.2, Freq * 2, 1)
  Sig3:a = poscil:a(0.2, Freq / 2, 1)
  filtq:k = 0.8
  filtrate:k = 0.0002
  vibf:k = 5
  vamp:k = 0.01
  Sig4:a = moog(0.15, Freq, filtq, filtrate, vibf, vamp, 1, 1, 1)
  Filtenv:a = adsr:a(2, 1, 1, 3)
  asum:a = Sig1 + Sig2 + Sig3 + Sig4
  Sig:a = moogladder(asum, 500 * Filtenv, 0.3)
  outall (0.7 * Sig * Env * gkHands[4]) * 0.52
  gaRSend2 = gaRSend2 + (Sig * 02)
endin

instr texture
  Sig:a = noise(0.1, 0)
  Env:k = adsr:k(0.01, 1.5, 0, 0.1)
  Filt:a = butterlp(Sig, 1000 * noise(0.1, 0) + 1000 + (Env * 500))
  Trig:a = noise(1, 0)
  Env2:k = adsr:k(0.9, 0.1, 1, 0.5)
  if k(Trig) > 0.4 then
  Brah:a = exciter(Filt, 100, 20000, 10, 10)
  outall (Brah * Env * 6) * 0.52
  endif
endin

instr delay
  Delayed:a delayr 1         // read from delay line
  delayw gDSig               // write current signal
  aOut:a = Delayed * 0.8     // apply feedback attenuation
  gDSig = gDSig * 0          // clear input so it doesn't accumulate
  outall (aOut * gkHands[2]) * 0.52
endin

instr reverb
  aSig:a, Dummy:a reverbsc gRSend, gRSend, 0.9, 2000
  fFDSig:f = pvsanal(aSig, 1024, 256, 2056, 0)
  fPitched:f = pvshift(fFDSig, cpsmidinn(gFreq), 0)
  aOut:a = pvsynth(fPitched)
  if gkHands[15] == 1 then
  del:a = linseg:a(0, p3 * 0.5, 0.02, p3 * 0.5, 0) // max delay time =20ms
  flg:a = flanger(aSig, del, 0.99)
  asig:a = clip(flg, 1, 1)
  outall (asig * 0.2) * 0.52
  endif
  outall ((aOut + aSig) * gkHands[1]) * 0.52
  gRSend = 0
endin

instr setHand
  gkHands[p4] = p5
endin

instr reverb2
  Sig:a, Dummy:a reverbsc gaRSend2, gaRSend2, 0.95, 2000
  outall (Sig * gkHands[13] * 0.2) * 0.52
  gaRSend2 = 0
endin

instr setNote
  gkHandsLeads[p4] = p5
endin

instr setNoteTwo
  gkHandsLeads[p4] = p5
endin

schedule "reverb", 0, 999999999999
schedule "reverb2", 0, 999999999999
schedule "delay", 0, 999999999999
schedule "interactiveLead", 0, 999999999999
</CsInstruments>
<CsScore>
i 1999 0 45  // stops after 45 seconds
i 1 0 60
</CsScore>
</CsoundSynthesizer>
