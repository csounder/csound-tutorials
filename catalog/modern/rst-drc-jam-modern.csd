<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-drc-jam-modern.csd: Dr.C: A Scanned Lead over a Jam
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

gSine@global:i = ftgen(0, 0, 8192, 10, 1)
// a mellow saw for the grains, twelve partials
gSaw@global:i = ftgen(0, 0, 8192, 10, 1, 0.5, 0.333, 0.25, 0.2, 0.167, 0.143, 0.125, 0.111, 0.1, 0.091, 0.083)
gHann@global:i = ftgen(0, 0, 8192, 20, 2, 1)
// The jam loop's notes, double buffered: rows of (instr, start s, dur s, pitch, amp) after a count.
gLoopA@global:i = ftgen(201, 0, 4096, -2, 0)
gLoopB@global:i = ftgen(202, 0, 4096, -2, 0)

// Scanned synthesis: a ring of 64 masses on springs. scanu moves them, scans
// reads their positions as a waveform, so the timbre is the shape of the string
// and keeps changing while the note sounds.
gScanInit@global:i = ftgen(0, 0, 64, 7, 0, 32, 1, 32, 0)
gScanVel@global:i = ftgen(0, 0, 64, -7, 0, 64, 0)
gScanMass@global:i = ftgen(0, 0, 64, -7, 1, 64, 1)
gScanCentr@global:i = ftgen(0, 0, 64, -7, 0, 64, 2)
gScanDamp@global:i = ftgen(0, 0, 64, -7, 1, 64, 1)
gScanTraj@global:i = ftgen(0, 0, 64, -7, 0, 64, 64)
// the springs: each mass pulls on its two neighbours, the last on the first
gScanStiff@global:i = ftgen(0, 0, 4096, -2, 0)
iI:i = 0
while iI < 64 do
iJ:i = (iI + 1) % 64
tablew 1, iI * 64 + iJ, gScanStiff
tablew 1, iJ * 64 + iI, gScanStiff
iI += 1
od

gRvbL@global:a init 0
gRvbR@global:a init 0
gMixL@global:a init 0
gMixR@global:a init 0

// The knobs: one control channel each, defaults set here so they read right
// before the host touches them.
chn_k "keysIndex", 3, 0, 0.5, 0, 1, 0, 0, 0, 0, "label=FM_amount"
chnset 0.5, "keysIndex"
chn_k "keysTine", 3, 0, 0.4, 0, 1, 0, 0, 0, 0, "label=Tine"
chnset 0.4, "keysTine"
chn_k "keysDecay", 3, 3, 2.4, 0.3, 8, 0, 0, 0, 0, "label=Decay unit=s"
chnset 2.4, "keysDecay"
chn_k "keysTremolo", 3, 0, 0.5, 0, 1, 0, 0, 0, 0, "label=Tremolo"
chnset 0.5, "keysTremolo"
chn_k "pluckBright", 3, 3, 4000, 300, 12000, 0, 0, 0, 0, "label=Brightness unit=Hz"
chnset 4000, "pluckBright"
chn_k "pluckPick", 3, 0, 0.35, 0, 1, 0, 0, 0, 0, "label=Pick"
chnset 0.35, "pluckPick"
chn_k "pluckRelease", 3, 3, 0.4, 0.05, 4, 0, 0, 0, 0, "label=Release unit=s"
chnset 0.4, "pluckRelease"
chn_k "padStiff", 3, 0, 0.14, 0.02, 0.5, 0, 0, 0, 0, "label=Stiffness"
chnset 0.14, "padStiff"
chn_k "padMotion", 3, 0, 0.6, 0, 1, 0, 0, 0, 0, "label=Motion"
chnset 0.6, "padMotion"
chn_k "padCutoff", 3, 3, 1200, 200, 8000, 0, 0, 0, 0, "label=Cutoff unit=Hz"
chnset 1200, "padCutoff"
chn_k "padAttack", 3, 3, 0.7, 0.05, 3, 0, 0, 0, 0, "label=Attack unit=s"
chnset 0.7, "padAttack"
chn_k "padRelease", 3, 3, 1.8, 0.1, 8, 0, 0, 0, 0, "label=Release unit=s"
chnset 1.8, "padRelease"
chn_k "bassIndex", 3, 0, 0.5, 0, 1, 0, 0, 0, 0, "label=FM_amount"
chnset 0.5, "bassIndex"
chn_k "bassCutoff", 3, 3, 400, 60, 6000, 0, 0, 0, 0, "label=Cutoff unit=Hz"
chnset 400, "bassCutoff"
chn_k "bassSub", 3, 0, 0.5, 0, 1, 0, 0, 0, 0, "label=Sub"
chnset 0.5, "bassSub"
chn_k "bassDecay", 3, 3, 0.32, 0.05, 1.5, 0, 0, 0, 0, "label=Decay unit=s"
chnset 0.32, "bassDecay"
chn_k "bellRatio", 3, 0, 3.5, 1, 8, 0, 0, 0, 0, "label=Ratio"
chnset 3.5, "bellRatio"
chn_k "bellIndex", 3, 0, 0.5, 0, 1, 0, 0, 0, 0, "label=Brightness"
chnset 0.5, "bellIndex"
chn_k "bellDecay", 3, 3, 4, 0.5, 12, 0, 0, 0, 0, "label=Decay unit=s"
chnset 4, "bellDecay"
chn_k "leadIndex", 3, 0, 0.5, 0, 1, 0, 0, 0, 0, "label=FM_amount"
chnset 0.5, "leadIndex"
chn_k "leadCutoff", 3, 3, 2500, 300, 12000, 0, 0, 0, 0, "label=Cutoff unit=Hz"
chnset 2500, "leadCutoff"
chn_k "leadVibrato", 3, 0, 0.5, 0, 1, 0, 0, 0, 0, "label=Vibrato"
chnset 0.5, "leadVibrato"
chn_k "leadAttack", 3, 3, 0.05, 0.005, 1, 0, 0, 0, 0, "label=Attack unit=s"
chnset 0.05, "leadAttack"
chn_k "drumsKick", 3, 3, 48, 30, 90, 0, 0, 0, 0, "label=Kick_tune unit=Hz"
chnset 48, "drumsKick"
chn_k "drumsSnap", 3, 0, 0.5, 0, 1, 0, 0, 0, 0, "label=Snare_snap"
chnset 0.5, "drumsSnap"
chn_k "drumsDecay", 3, 3, 1, 0.3, 3, 0, 0, 0, 0, "label=Decay"
chnset 1, "drumsDecay"
chn_k "grainsDensity", 3, 3, 80, 10, 300, 0, 0, 0, 0, "label=Density unit=/s"
chnset 80, "grainsDensity"
chn_k "grainsSize", 3, 3, 0.07, 0.01, 0.3, 0, 0, 0, 0, "label=Grain unit=s"
chnset 0.07, "grainsSize"
chn_k "grainsSpread", 3, 0, 0.4, 0, 1, 0, 0, 0, 0, "label=Spread"
chnset 0.4, "grainsSpread"
chn_k "grainsCutoff", 3, 3, 2000, 300, 12000, 0, 0, 0, 0, "label=Cutoff unit=Hz"
chnset 2000, "grainsCutoff"
chn_k "stringsPressure", 3, 0, 3, 1, 5, 0, 0, 0, 0, "label=Pressure"
chnset 3, "stringsPressure"
chn_k "stringsPosition", 3, 0, 0.127, 0.03, 0.23, 0, 0, 0, 0, "label=Bow_position"
chnset 0.127, "stringsPosition"
chn_k "stringsVibrato", 3, 0, 0.5, 0, 1, 0, 0, 0, 0, "label=Vibrato"
chnset 0.5, "stringsVibrato"
chn_k "stringsBright", 3, 3, 4000, 500, 12000, 0, 0, 0, 0, "label=Brightness unit=Hz"
chnset 4000, "stringsBright"

// keys: four-operator FM electric piano. Velocity opens the modulation index,
// so a soft key is a sine and a hard one barks; a tine pair at ratio 14 gives
// the attack its click, and a slow stereo tremolo moves the sound between
// the speakers the way the original amp did.
instr 1
  Freq:i = cpsmidinn(p4)
  Amp:i = p5
  Vel:i = limit(p5 / 0.3, 0, 1)
  Dec:i = chnget:i("keysDecay")
  kFm:k = chnget:k("keysIndex")
  kTn:k = chnget:k("keysTine")
  Trm:k = chnget:k("keysTremolo")
  Env:k = madsr:k(0.002, Dec, 0.12, 0.5)
  Idx:k = madsr:k(0.001, Dec * 0.4, 0.18, 0.5)
  kTine:k = madsr:k(0.001, 0.22, 0, 0.3)
  kFm = (0.5 + Vel * 2.2) * Idx * (0.3 + kFm * 1.4)
  Body:a = foscili(Amp * Env, Freq, 1, 1, kFm, gSine)
  Bar:a = foscili(Amp * Env * 0.45, Freq * 1.002, 1, 2, kFm * 0.45, gSine)
  aTine:a = foscili(Amp * kTine * Vel * kTn, Freq, 1, 14, 1.2 * kTine, gSine)
  Sig:a = Body + Bar + aTine
  kPan:k = oscili:k(0.5 * Trm, 4.3, gSine)
  aL:a = Sig * (0.75 - kPan * 0.5)
  aR:a = Sig * (0.75 + kPan * 0.5)
  gRvbL += aL * 0.2
  gRvbR += aR * 0.2
  gMixL += aL
  gMixR += aR
endin

// pluck: Karplus-Strong. A burst of noise goes into a delay line tuned to
// the pitch and a filter in the loop eats the highs on every pass, which is
// the whole trick. Velocity sets how hard the pick hits and how bright.
instr 2
  Freq:i = cpsmidinn(p4)
  Amp:i = p5
  Vel:i = limit(p5 / 0.45, 0, 1)
  Rel:i = chnget:i("pluckRelease")
  kBr:k = chnget:k("pluckBright")
  kPk:k = chnget:k("pluckPick")
  Env:k = madsr:k(0.001, 0.02, 1, Rel)
  kPick:k = linseg:k(1, 0.004, 0)
  aStr:a = pluck(Amp * 1.6, Freq, Freq, 0, 1)
  aPick:a = noise(Amp * Vel * kPk, 0)
  Sig:a = butterlp(aStr + aPick * kPick, kBr * (0.35 + Vel * 0.65))
  Sig = Sig * Env
  Sig = dcblock2(Sig)
  gRvbL += Sig * 0.3
  gRvbR += Sig * 0.3
  gMixL += Sig
  gMixR += Sig * 0.85
endin

// pad: scanned synthesis. Each note owns a ring of 64 masses on springs, set
// swinging from a hump; scans reads the ring as the waveform at the pitch.
// The waveform drifts as the masses settle, so the pad breathes on its own.
instr 3
  Freq:i = cpsmidinn(p4)
  Amp:i = p5
  Vel:i = limit(p5 / 0.4, 0, 1)
  iId:i = int(p1) * 1000 + p4 + rnd(0.9)
  Att:i = chnget:i("padAttack")
  Rel:i = chnget:i("padRelease")
  Stf:k = chnget:k("padStiff")
  Mot:k = chnget:k("padMotion")
  Cut:k = chnget:k("padCutoff")
  Env:k = madsr:k(Att, 0.5, 0.85, Rel)
  Damp:k = 0.01 - Mot * 0.022
  Zero:a init 0
  scanu gScanInit, 0.01, gScanVel, gScanMass, gScanStiff, gScanCentr, gScanDamp, 2, Stf * (0.6 + Vel * 0.7), 0.1, Damp, 0.1, 0.5, 0, 0, Zero, 0, iId
  Scan:a = scans(Amp * Env * 2.4, Freq, gScanTraj, iId, 4)
  Sig:a = moogladder(Scan, Cut * (0.5 + Vel * 0.5) + Env * 2200, 0.15)
  Sig = dcblock2(Sig)
  gRvbL += Sig * 0.5
  gRvbR += Sig * 0.5
  gMixL += Sig * 0.85
  gMixR += Sig
endin

// bass: two-operator FM at ratio 1:1, which is a sawtooth made by a sine
// bending another. The index envelope is the filter sweep, and a sine
// underneath holds the fundamental steady.
instr 4
  Freq:i = cpsmidinn(p4)
  Amp:i = p5
  Vel:i = limit(p5 / 0.3, 0, 1)
  Dec:i = chnget:i("bassDecay")
  kFm:k = chnget:k("bassIndex")
  Cut:k = chnget:k("bassCutoff")
  kSub:k = chnget:k("bassSub")
  Env:k = madsr:k(0.004, Dec, 0.6, 0.14)
  Idx:k = madsr:k(0.001, Dec * 0.7, 0.25, 0.14)
  aFm:a = foscili(Amp * 1.7, Freq, 1, 1, (0.8 + Vel * 3.2) * Idx * (0.3 + kFm * 1.4), gSine)
  aSub:a = oscili:a(Amp * 2.2 * kSub, Freq, gSine)
  Sig:a = moogladder((aFm + aSub) * Env, Cut + Vel * 500 + Idx * 2200, 0.25)
  gRvbL += Sig * 0.04
  gRvbR += Sig * 0.04
  gMixL += Sig
  gMixR += Sig
endin

// bell: Chowning's FM bell. Two carrier and modulator pairs at the inharmonic
// ratios 1:1.4 and 1:3.5 ring against each other; the index falls faster
// than the sound, so the bell starts bright and ends as a pure tone.
instr 5
  Freq:i = cpsmidinn(p4) * (1 + rnd(0.004) - 0.002)
  Amp:i = p5
  Vel:i = limit(p5 / 0.2, 0, 1)
  Rat:i = chnget:i("bellRatio")
  Dec:i = chnget:i("bellDecay")
  kBr:k = chnget:k("bellIndex")
  Env:k = madsr:k(0.001, Dec, 0, 1.5)
  Idx:k = madsr:k(0.001, Dec * 0.35, 0.05, 1.5)
  Idx = Idx * (0.3 + kBr * 1.4)
  aHi:a = foscili(Amp * Env, Freq, 1, Rat, (0.8 + Vel * 5) * Idx, gSine)
  aLo:a = foscili(Amp * Env * 0.5, Freq * 0.5, 1, 1.4, (0.5 + Vel * 3) * Idx, gSine)
  Sig:a = aHi + aLo
  gRvbL += Sig * 0.45
  gRvbR += Sig * 0.45
  gMixL += Sig * 0.85
  gMixR += Sig
endin

// lead: FM brass. The modulation index follows the amplitude envelope, which
// is how a horn gets brighter as it gets louder; a second voice at ratio 1:2
// slightly detuned adds the width, and vibrato arrives after the note settles.
instr 6
  Freq:i = cpsmidinn(p4)
  Amp:i = p5
  Vel:i = limit(p5 / 0.22, 0, 1)
  Att:i = chnget:i("leadAttack")
  kFm:k = chnget:k("leadIndex")
  Cut:k = chnget:k("leadCutoff")
  kVb:k = chnget:k("leadVibrato")
  Env:k = madsr:k(Att, 0.18, 0.78, 0.18)
  VibD:k = linseg:k(0, 0.4, 0, 0.6, 1)
  Vib:k = oscili:k(VibD * Freq * 0.014 * kVb, 5.2, gSine)
  Idx:k = Env * (1.2 + Vel * 3.5) * (0.3 + kFm * 1.4)
  aA:a = foscili(Amp * Env * 1.8, Freq + Vib, 1, 1, Idx, gSine)
  aB:a = foscili(Amp * Env, Freq * 1.004 + Vib, 1, 2, Idx * 0.5, gSine)
  Sig:a = moogladder(aA + aB, Cut * (0.4 + Vel * 0.6) + Env * 1500, 0.1)
  gRvbL += Sig * 0.28
  gRvbR += Sig * 0.28
  gMixL += Sig
  gMixR += Sig * 0.9
endin

// drums: all synthesized, General MIDI numbers. The kick is a sine with a
// pitch drop and a click; the snare is two resonant modes and a noise burst
// the hats are six detuned squares, the way the 808 made metal; the clap is
// four noise bursts; toms are a sine sweep through a resonator.
// 35/36 kick, 37 rim, 38/40 snare, 39 clap, 42/44 closed hat, 46 open hat, 49/57 crash, 51 ride, others a tuned tom
instr 7
  Note:i = p4
  Amp:i = p5
  Vel:i = limit(p5 / 0.5, 0, 1)
  Kick:i = chnget:i("drumsKick")
  Snap:i = chnget:i("drumsSnap")
  Dcy:i = chnget:i("drumsDecay")
  xtratim 1.5 * Dcy
  if Note == 35 || Note == 36 then
  kPitch:k = expseg:k(Kick * 4, 0.03, Kick * 1.2, 0.25, Kick * 0.92)
  Env:k = expseg:k(1, 0.4 * Dcy, 0.001)
  kClick:k = linseg:k(1, 0.004, 0)
  aTone:a = oscili:a(Env, kPitch, gSine)
  aClick:a = noise(Vel * 0.8, 0)
  aClick = butterhp(aClick * kClick, 2500)
  Sig:a = tanh(aTone * (1.4 + Vel) + aClick)
  Sig = Sig * Amp * 0.9
  elseif Note == 38 || Note == 40 then
  kHit:k = linseg:k(1, 0.0015, 0)
  aHit:a = noise(1, 0)
  aHit = aHit * kHit
  Mode1:a = mode(aHit, 185, 35)
  Mode2:a = mode(aHit, 332, 25)
  Env = expseg:k(1, 0.17 * Dcy, 0.001)
  aNoise:a = noise(Vel * 1.8 * Snap, 0)
  aNoise = butterbp(aNoise * Env, 2800, 2600)
  Sig = (Mode1 + Mode2) * 2.5 + aNoise
  Sig = Sig * Amp * 0.55
  elseif Note == 39 then
  Env = expseg:k(1, 0.009, 0.1, 0.001, 1, 0.009, 0.1, 0.001, 1, 0.009, 0.1, 0.001, 1, 0.2 * Dcy, 0.001)
  aNoise = noise(1, 0)
  Sig = butterbp(aNoise * Env, 1300, 1000)
  Sig = Sig * Amp * 0.9
  elseif Note == 42 || Note == 44 || Note == 46 || Note == 37 then
  Decay:i = (Note == 46 ? 0.42 : 0.055) * Dcy
  Env = expseg:k(1, Decay, 0.001)
  aM1:a = vco2(1, 205, 10)
  aM2:a = vco2(1, 304, 10)
  aM3:a = vco2(1, 369, 10)
  aM4:a = vco2(1, 522, 10)
  aM5:a = vco2(1, 540, 10)
  aM6:a = vco2(1, 800, 10)
  Metal:a = aM1 * aM2 + aM3 * aM4 + aM5 * aM6
  Metal = butterhp(Metal, 7200)
  Metal = butterbp(Metal, 10000, 6000)
  Sig = Metal * Env * Amp * (0.6 + Vel * 0.4)
  elseif Note == 49 || Note == 57 || Note == 51 then
  Decay = (Note == 51 ? 0.6 : 1.3) * Dcy
  Env = expseg:k(1, Decay, 0.001)
  aM1 = vco2(1, 211, 10)
  aM2 = vco2(1, 317, 10)
  aM3 = vco2(1, 473, 10)
  aM4 = vco2(1, 613, 10)
  Metal = aM1 * aM2 + aM3 * aM4
  aNoise = noise(0.6, 0)
  Sig = butterhp((Metal + aNoise) * Env, 4200)
  Sig = Sig * Amp * 0.3
  else
  iTone:i = cpsmidinn(Note)
  kPitch = expseg:k(iTone * 1.6, 0.04, iTone, 0.3, iTone * 0.9)
  Env = expseg:k(1, 0.35 * Dcy, 0.001)
  kHit = linseg:k(1, 0.0015, 0)
  aHit = noise(1, 0)
  Body:a = mode(aHit * kHit, iTone, 30)
  aTone = oscili:a(Env, kPitch, gSine)
  Sig = (aTone + Body * 2) * Amp * 0.8
  endif
  gRvbL += Sig * 0.07
  gRvbR += Sig * 0.07
  gMixL += Sig
  gMixR += Sig
endin

// grains: granular synthesis from a wavetable. Tens to hundreds of grains a
// second, each a few hundredths of a second of saw in a soft window, each a
// little off the pitch. Separate clouds for left and right make it wide, and
// the velocity sets how dense and how far apart the grains are.
instr 8
  Freq:i = cpsmidinn(p4)
  Amp:i = p5
  Vel:i = limit(p5 / 0.5, 0, 1)
  kDn:k = chnget:k("grainsDensity")
  kSz:k = chnget:k("grainsSize")
  kSp:k = chnget:k("grainsSpread")
  kCt:k = chnget:k("grainsCutoff")
  Env:k = madsr:k(0.25, 0.4, 0.8, 1.2)
  Dens:k = kDn * (0.6 + Vel * 0.8)
  Dev:k = Freq * kSp * 0.03 * (0.4 + Vel * 0.6)
  aL:a = grain3(Freq, 0, Dev, 1, kSz, Dens, 128, gSaw, gHann, 0, 0, 0, 0)
  aR:a = grain3(Freq, 0, Dev, 1, kSz, Dens, 128, gSaw, gHann, 0, 0, 0, 0)
  Cut:k = kCt * (0.4 + Vel * 0.6) + Env * 1500
  aL = moogladder(aL * Amp * Env * 0.45, Cut, 0.1)
  aR = moogladder(aR * Amp * Env * 0.45, Cut, 0.1)
  gRvbL += aL * 0.5
  gRvbR += aR * 0.5
  gMixL += aL
  gMixR += aR
endin

// strings: a bowed string as a waveguide. A bow with pressure and position
// drives a delay line tuned to the pitch; the bow presses harder as the note
// starts, which gives the scrape, and vibrato comes in after the attack.
instr 9
  Freq:i = cpsmidinn(p4)
  Amp:i = p5
  Vel:i = limit(p5 / 0.45, 0, 1)
  kPr:k = chnget:k("stringsPressure")
  Pos:k = chnget:k("stringsPosition")
  kVb:k = chnget:k("stringsVibrato")
  kBr:k = chnget:k("stringsBright")
  Env:k = madsr:k(0.12, 0.3, 0.85, 0.35)
  Pres:k = linseg:k(0.5, 0.15, 0.8 + Vel * 0.5, 0.6, 0.65 + Vel * 0.3)
  VibA:k = linseg:k(0, 0.35, 0, 0.7, 1)
  Bow:a = wgbow(1, Freq, kPr * Pres, Pos, 5.3, VibA * kVb * 0.024, gSine)
  Sig:a = butterlp(Bow, kBr * (0.5 + Vel * 0.5))
  Sig = Sig * Amp * Env * 0.9
  Sig = dcblock2(Sig)
  gRvbL += Sig * 0.4
  gRvbR += Sig * 0.4
  gMixL += Sig * 0.9
  gMixR += Sig
endin

// loop clock for jam mode: at each cycle start, fire the notes in the table named
// by the "loopTable" channel. Csound's own clock, so the loop never drifts.
instr 90
  Len:i = p4
  iStart:i = times:i()
  chnset iStart, "loopStart"
  Time:k = timeinsts()
  Cycle:k = floor(Time / Len)
  Last:k init -1
  if Cycle != Last then
  Last = Cycle
  Late:k = Time - Cycle * Len
  kTab:k = chnget:k("loopTable")
  kCount:k = tablekt:k(0, kTab)
  Row:k = 0
  while Row < kCount do
  kAt:k = 1 + Row * 5
  Ins:k = tablekt:k(kAt, kTab)
  kSt:k = tablekt:k(kAt + 1, kTab)
  Dur:k = tablekt:k(kAt + 2, kTab)
  Pch:k = tablekt:k(kAt + 3, kTab)
  Amp:k = tablekt:k(kAt + 4, kTab)
  event "i", Ins, max(0, kSt - Late), Dur, Pch, Amp
  Row += 1
  od
  endif
  chnset Cycle, "loopCycle"
endin

// master: a plate-like reverb, then a tanh soft limiter so a dense arrangement never clips
instr 99
  WetL:a, WetR:a reverbsc gRvbL, gRvbR, 0.82, 10000
  aL:a = (gMixL + WetL * 0.32) * 0.85
  aR:a = (gMixR + WetR * 0.32) * 0.85
  outs (tanh(aL)) * 3.6, (tanh(aR)) * 3.6
  gRvbL = 0
  gRvbR = 0
  gMixL = 0
  gMixR = 0
endin

// your melody: add a sweeping resonant lowpass filter
instr 21
  Cps:i = cpsmidinn(p4)
  Amp:k = madsr:k(0.005, 0.2, 0.6, 0.4)
  Saw1:a = vco2(1, Cps * 1.003)
  Saw2:a = vco2(1, Cps * 0.997)
  Src:a = (Saw1 + Saw2) * 0.5
  Sweep:k = expsegr:k(6000, 0.6, 400, 0.3, 300)
  Cut:k = limit(Sweep + Cps, 100, 12000)
  Filt:a = moogladder(Src, Cut, 0.6)
  aOut:a = Filt * Amp * p5
  aL:a = aOut
  aR:a = aOut
  gMixL += aL
  gMixR += aR
  gRvbL += aL * 0.15
  gRvbR += aR * 0.15
endin
</CsInstruments>
<CsScore>
t 0 96
i 99 0      18.4
i 21 0.292  0.325 69 0.34
i 21 0.830  0.121 58 0.34
i 21 1.411  0.098 69 0.34
i 21 7.889  0.320 58 0.34
i 21 8.363  0.186 69 0.34
i 21 8.470  0.080 56 0.34
i 21 8.655  0.135 58 0.34
i 21 8.897  0.316 69 0.34
i 21 9.110  0.557 51 0.34
i 21 9.134  0.214 58 0.34
i 21 9.570  0.204 69 0.34
i 21 9.617  0.080 67 0.34
i 21 9.696  0.237 58 0.34
i 21 10.016 0.293 67 0.34
i 21 10.179 0.130 69 0.34
i 21 10.285 0.293 58 0.34
i 21 10.522 0.293 65 0.34
i 21 10.606 0.237 67 0.34
i 21 10.708 0.163 69 0.34
i 21 10.815 0.241 58 0.34
i 21 11.080 0.269 67 0.34
i 21 11.107 0.158 51 0.34
i 21 11.219 0.130 69 0.34
i 21 11.293 0.214 58 0.34
i 21 11.484 0.130 51 0.34
i 21 11.535 0.265 67 0.34
i 21 11.590 0.237 69 0.34
</CsScore>
</CsoundSynthesizer>
