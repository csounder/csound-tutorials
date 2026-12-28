<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-drc-jam.csd: Dr.C: A Scanned Lead over a Jam
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

giSine    ftgen     0, 0, 8192, 10, 1
; a mellow saw for the grains, twelve partials
giSaw     ftgen     0, 0, 8192, 10, 1, 0.5, 0.333, 0.25, 0.2, 0.167, 0.143, 0.125, 0.111, 0.1, 0.091, 0.083
giHann    ftgen     0, 0, 8192, 20, 2, 1
; The jam loop's notes, double buffered: rows of (instr, start s, dur s, pitch, amp) after a count.
giLoopA   ftgen     201, 0, 4096, -2, 0
giLoopB   ftgen     202, 0, 4096, -2, 0

; Scanned synthesis: a ring of 64 masses on springs. scanu moves them, scans
; reads their positions as a waveform, so the timbre is the shape of the string
; and keeps changing while the note sounds.
giScanInit ftgen     0, 0, 64, 7, 0, 32, 1, 32, 0
giScanVel ftgen     0, 0, 64, -7, 0, 64, 0
giScanMass ftgen     0, 0, 64, -7, 1, 64, 1
giScanCentr ftgen     0, 0, 64, -7, 0, 64, 2
giScanDamp ftgen     0, 0, 64, -7, 1, 64, 1
giScanTraj ftgen     0, 0, 64, -7, 0, 64, 64
; the springs: each mass pulls on its two neighbours, the last on the first
giScanStiff ftgen     0, 0, 4096, -2, 0
iI        =         0
          while iI < 64 do
iJ        =         (iI + 1) % 64
          tableiw   1, iI * 64 + iJ, giScanStiff
          tableiw   1, iJ * 64 + iI, giScanStiff
iI        +=        1
          od

gaRvbL    init      0
gaRvbR    init      0
gaMixL    init      0
gaMixR    init      0

; The knobs: one control channel each, defaults set here so they read right
; before the host touches them.
          chn_k     "keysIndex", 3, 0, 0.5, 0, 1, 0, 0, 0, 0, "label=FM_amount"
          chnset    0.5, "keysIndex"
          chn_k     "keysTine", 3, 0, 0.4, 0, 1, 0, 0, 0, 0, "label=Tine"
          chnset    0.4, "keysTine"
          chn_k     "keysDecay", 3, 3, 2.4, 0.3, 8, 0, 0, 0, 0, "label=Decay unit=s"
          chnset    2.4, "keysDecay"
          chn_k     "keysTremolo", 3, 0, 0.5, 0, 1, 0, 0, 0, 0, "label=Tremolo"
          chnset    0.5, "keysTremolo"
          chn_k     "pluckBright", 3, 3, 4000, 300, 12000, 0, 0, 0, 0, "label=Brightness unit=Hz"
          chnset    4000, "pluckBright"
          chn_k     "pluckPick", 3, 0, 0.35, 0, 1, 0, 0, 0, 0, "label=Pick"
          chnset    0.35, "pluckPick"
          chn_k     "pluckRelease", 3, 3, 0.4, 0.05, 4, 0, 0, 0, 0, "label=Release unit=s"
          chnset    0.4, "pluckRelease"
          chn_k     "padStiff", 3, 0, 0.14, 0.02, 0.5, 0, 0, 0, 0, "label=Stiffness"
          chnset    0.14, "padStiff"
          chn_k     "padMotion", 3, 0, 0.6, 0, 1, 0, 0, 0, 0, "label=Motion"
          chnset    0.6, "padMotion"
          chn_k     "padCutoff", 3, 3, 1200, 200, 8000, 0, 0, 0, 0, "label=Cutoff unit=Hz"
          chnset    1200, "padCutoff"
          chn_k     "padAttack", 3, 3, 0.7, 0.05, 3, 0, 0, 0, 0, "label=Attack unit=s"
          chnset    0.7, "padAttack"
          chn_k     "padRelease", 3, 3, 1.8, 0.1, 8, 0, 0, 0, 0, "label=Release unit=s"
          chnset    1.8, "padRelease"
          chn_k     "bassIndex", 3, 0, 0.5, 0, 1, 0, 0, 0, 0, "label=FM_amount"
          chnset    0.5, "bassIndex"
          chn_k     "bassCutoff", 3, 3, 400, 60, 6000, 0, 0, 0, 0, "label=Cutoff unit=Hz"
          chnset    400, "bassCutoff"
          chn_k     "bassSub", 3, 0, 0.5, 0, 1, 0, 0, 0, 0, "label=Sub"
          chnset    0.5, "bassSub"
          chn_k     "bassDecay", 3, 3, 0.32, 0.05, 1.5, 0, 0, 0, 0, "label=Decay unit=s"
          chnset    0.32, "bassDecay"
          chn_k     "bellRatio", 3, 0, 3.5, 1, 8, 0, 0, 0, 0, "label=Ratio"
          chnset    3.5, "bellRatio"
          chn_k     "bellIndex", 3, 0, 0.5, 0, 1, 0, 0, 0, 0, "label=Brightness"
          chnset    0.5, "bellIndex"
          chn_k     "bellDecay", 3, 3, 4, 0.5, 12, 0, 0, 0, 0, "label=Decay unit=s"
          chnset    4, "bellDecay"
          chn_k     "leadIndex", 3, 0, 0.5, 0, 1, 0, 0, 0, 0, "label=FM_amount"
          chnset    0.5, "leadIndex"
          chn_k     "leadCutoff", 3, 3, 2500, 300, 12000, 0, 0, 0, 0, "label=Cutoff unit=Hz"
          chnset    2500, "leadCutoff"
          chn_k     "leadVibrato", 3, 0, 0.5, 0, 1, 0, 0, 0, 0, "label=Vibrato"
          chnset    0.5, "leadVibrato"
          chn_k     "leadAttack", 3, 3, 0.05, 0.005, 1, 0, 0, 0, 0, "label=Attack unit=s"
          chnset    0.05, "leadAttack"
          chn_k     "drumsKick", 3, 3, 48, 30, 90, 0, 0, 0, 0, "label=Kick_tune unit=Hz"
          chnset    48, "drumsKick"
          chn_k     "drumsSnap", 3, 0, 0.5, 0, 1, 0, 0, 0, 0, "label=Snare_snap"
          chnset    0.5, "drumsSnap"
          chn_k     "drumsDecay", 3, 3, 1, 0.3, 3, 0, 0, 0, 0, "label=Decay"
          chnset    1, "drumsDecay"
          chn_k     "grainsDensity", 3, 3, 80, 10, 300, 0, 0, 0, 0, "label=Density unit=/s"
          chnset    80, "grainsDensity"
          chn_k     "grainsSize", 3, 3, 0.07, 0.01, 0.3, 0, 0, 0, 0, "label=Grain unit=s"
          chnset    0.07, "grainsSize"
          chn_k     "grainsSpread", 3, 0, 0.4, 0, 1, 0, 0, 0, 0, "label=Spread"
          chnset    0.4, "grainsSpread"
          chn_k     "grainsCutoff", 3, 3, 2000, 300, 12000, 0, 0, 0, 0, "label=Cutoff unit=Hz"
          chnset    2000, "grainsCutoff"
          chn_k     "stringsPressure", 3, 0, 3, 1, 5, 0, 0, 0, 0, "label=Pressure"
          chnset    3, "stringsPressure"
          chn_k     "stringsPosition", 3, 0, 0.127, 0.03, 0.23, 0, 0, 0, 0, "label=Bow_position"
          chnset    0.127, "stringsPosition"
          chn_k     "stringsVibrato", 3, 0, 0.5, 0, 1, 0, 0, 0, 0, "label=Vibrato"
          chnset    0.5, "stringsVibrato"
          chn_k     "stringsBright", 3, 3, 4000, 500, 12000, 0, 0, 0, 0, "label=Brightness unit=Hz"
          chnset    4000, "stringsBright"

; keys: four-operator FM electric piano. Velocity opens the modulation index,
; so a soft key is a sine and a hard one barks; a tine pair at ratio 14 gives
; the attack its click, and a slow stereo tremolo moves the sound between
; the speakers the way the original amp did.
          instr     1
iFreq     =         cpsmidinn(p4)
iAmp      =         p5
iVel      =         limit(p5 / 0.3, 0, 1)
iDec      chnget    "keysDecay"
kFm       chnget    "keysIndex"
kTn       chnget    "keysTine"
kTrm      chnget    "keysTremolo"
kEnv      madsr     0.002, iDec, 0.12, 0.5
kIdx      madsr     0.001, iDec * 0.4, 0.18, 0.5
kTine     madsr     0.001, 0.22, 0, 0.3
kFm       =         (0.5 + iVel * 2.2) * kIdx * (0.3 + kFm * 1.4)
aBody     foscili   iAmp * kEnv, iFreq, 1, 1, kFm, giSine
aBar      foscili   iAmp * kEnv * 0.45, iFreq * 1.002, 1, 2, kFm * 0.45, giSine
aTine     foscili   iAmp * kTine * iVel * kTn, iFreq, 1, 14, 1.2 * kTine, giSine
aSig      =         aBody + aBar + aTine
kPan      oscili    0.5 * kTrm, 4.3, giSine
aL        =         aSig * (0.75 - kPan * 0.5)
aR        =         aSig * (0.75 + kPan * 0.5)
gaRvbL    +=        aL * 0.2
gaRvbR    +=        aR * 0.2
gaMixL    +=        aL
gaMixR    +=        aR
          endin

; pluck: Karplus-Strong. A burst of noise goes into a delay line tuned to
; the pitch and a filter in the loop eats the highs on every pass, which is
; the whole trick. Velocity sets how hard the pick hits and how bright.
          instr     2
iFreq     =         cpsmidinn(p4)
iAmp      =         p5
iVel      =         limit(p5 / 0.45, 0, 1)
iRel      chnget    "pluckRelease"
kBr       chnget    "pluckBright"
kPk       chnget    "pluckPick"
kEnv      madsr     0.001, 0.02, 1, iRel
kPick     linseg    1, 0.004, 0
aStr      pluck     iAmp * 1.6, iFreq, iFreq, 0, 1
aPick     noise     iAmp * iVel * kPk, 0
aSig      butterlp  aStr + aPick * kPick, kBr * (0.35 + iVel * 0.65)
aSig      =         aSig * kEnv
aSig      dcblock2  aSig
gaRvbL    +=        aSig * 0.3
gaRvbR    +=        aSig * 0.3
gaMixL    +=        aSig
gaMixR    +=        aSig * 0.85
          endin

; pad: scanned synthesis. Each note owns a ring of 64 masses on springs, set
; swinging from a hump; scans reads the ring as the waveform at the pitch.
; The waveform drifts as the masses settle, so the pad breathes on its own.
          instr     3
iFreq     =         cpsmidinn(p4)
iAmp      =         p5
iVel      =         limit(p5 / 0.4, 0, 1)
iId       =         int(p1) * 1000 + p4 + rnd(0.9)
iAtt      chnget    "padAttack"
iRel      chnget    "padRelease"
kStf      chnget    "padStiff"
kMot      chnget    "padMotion"
kCut      chnget    "padCutoff"
kEnv      madsr     iAtt, 0.5, 0.85, iRel
kDamp     =         0.01 - kMot * 0.022
aZero     init      0
          scanu     giScanInit, 0.01, giScanVel, giScanMass, giScanStiff, giScanCentr, giScanDamp, 2, \
                      kStf * (0.6 + iVel * 0.7), 0.1, kDamp, 0.1, 0.5, 0, 0, aZero, 0, iId
aScan     scans     iAmp * kEnv * 2.4, iFreq, giScanTraj, iId, 4
aSig      moogladder aScan, kCut * (0.5 + iVel * 0.5) + kEnv * 2200, 0.15
aSig      dcblock2  aSig
gaRvbL    +=        aSig * 0.5
gaRvbR    +=        aSig * 0.5
gaMixL    +=        aSig * 0.85
gaMixR    +=        aSig
          endin

; bass: two-operator FM at ratio 1:1, which is a sawtooth made by a sine
; bending another. The index envelope is the filter sweep, and a sine
; underneath holds the fundamental steady.
          instr     4
iFreq     =         cpsmidinn(p4)
iAmp      =         p5
iVel      =         limit(p5 / 0.3, 0, 1)
iDec      chnget    "bassDecay"
kFm       chnget    "bassIndex"
kCut      chnget    "bassCutoff"
kSub      chnget    "bassSub"
kEnv      madsr     0.004, iDec, 0.6, 0.14
kIdx      madsr     0.001, iDec * 0.7, 0.25, 0.14
aFm       foscili   iAmp * 1.7, iFreq, 1, 1, (0.8 + iVel * 3.2) * kIdx * (0.3 + kFm * 1.4), giSine
aSub      oscili    iAmp * 2.2 * kSub, iFreq, giSine
aSig      moogladder (aFm + aSub) * kEnv, kCut + iVel * 500 + kIdx * 2200, 0.25
gaRvbL    +=        aSig * 0.04
gaRvbR    +=        aSig * 0.04
gaMixL    +=        aSig
gaMixR    +=        aSig
          endin

; bell: Chowning's FM bell. Two carrier and modulator pairs at the inharmonic
; ratios 1:1.4 and 1:3.5 ring against each other; the index falls faster
; than the sound, so the bell starts bright and ends as a pure tone.
          instr     5
iFreq     =         cpsmidinn(p4) * (1 + rnd(0.004) - 0.002)
iAmp      =         p5
iVel      =         limit(p5 / 0.2, 0, 1)
iRat      chnget    "bellRatio"
iDec      chnget    "bellDecay"
kBr       chnget    "bellIndex"
kEnv      madsr     0.001, iDec, 0, 1.5
kIdx      madsr     0.001, iDec * 0.35, 0.05, 1.5
kIdx      =         kIdx * (0.3 + kBr * 1.4)
aHi       foscili   iAmp * kEnv, iFreq, 1, iRat, (0.8 + iVel * 5) * kIdx, giSine
aLo       foscili   iAmp * kEnv * 0.5, iFreq * 0.5, 1, 1.4, (0.5 + iVel * 3) * kIdx, giSine
aSig      =         aHi + aLo
gaRvbL    +=        aSig * 0.45
gaRvbR    +=        aSig * 0.45
gaMixL    +=        aSig * 0.85
gaMixR    +=        aSig
          endin

; lead: FM brass. The modulation index follows the amplitude envelope, which
; is how a horn gets brighter as it gets louder; a second voice at ratio 1:2
; slightly detuned adds the width, and vibrato arrives after the note settles.
          instr     6
iFreq     =         cpsmidinn(p4)
iAmp      =         p5
iVel      =         limit(p5 / 0.22, 0, 1)
iAtt      chnget    "leadAttack"
kFm       chnget    "leadIndex"
kCut      chnget    "leadCutoff"
kVb       chnget    "leadVibrato"
kEnv      madsr     iAtt, 0.18, 0.78, 0.18
kVibD     linseg    0, 0.4, 0, 0.6, 1
kVib      oscili    kVibD * iFreq * 0.014 * kVb, 5.2, giSine
kIdx      =         kEnv * (1.2 + iVel * 3.5) * (0.3 + kFm * 1.4)
aA        foscili   iAmp * kEnv * 1.8, iFreq + kVib, 1, 1, kIdx, giSine
aB        foscili   iAmp * kEnv, iFreq * 1.004 + kVib, 1, 2, kIdx * 0.5, giSine
aSig      moogladder aA + aB, kCut * (0.4 + iVel * 0.6) + kEnv * 1500, 0.1
gaRvbL    +=        aSig * 0.28
gaRvbR    +=        aSig * 0.28
gaMixL    +=        aSig
gaMixR    +=        aSig * 0.9
          endin

; drums: all synthesized, General MIDI numbers. The kick is a sine with a
; pitch drop and a click; the snare is two resonant modes and a noise burst
; the hats are six detuned squares, the way the 808 made metal; the clap is
; four noise bursts; toms are a sine sweep through a resonator.
; 35/36 kick, 37 rim, 38/40 snare, 39 clap, 42/44 closed hat, 46 open hat, 49/57 crash, 51 ride, others a tuned tom
          instr     7
iNote     =         p4
iAmp      =         p5
iVel      =         limit(p5 / 0.5, 0, 1)
iKick     chnget    "drumsKick"
iSnap     chnget    "drumsSnap"
iDcy      chnget    "drumsDecay"
          xtratim   1.5 * iDcy
          if iNote == 35 || iNote == 36 then
kPitch    expseg    iKick * 4, 0.03, iKick * 1.2, 0.25, iKick * 0.92
kEnv      expseg    1, 0.4 * iDcy, 0.001
kClick    linseg    1, 0.004, 0
aTone     oscili    kEnv, kPitch, giSine
aClick    noise     iVel * 0.8, 0
aClick    butterhp  aClick * kClick, 2500
aSig      =         tanh(aTone * (1.4 + iVel) + aClick)
aSig      =         aSig * iAmp * 0.9
          elseif iNote == 38 || iNote == 40 then
kHit      linseg    1, 0.0015, 0
aHit      noise     1, 0
aHit      =         aHit * kHit
aMode1    mode      aHit, 185, 35
aMode2    mode      aHit, 332, 25
kEnv      expseg    1, 0.17 * iDcy, 0.001
aNoise    noise     iVel * 1.8 * iSnap, 0
aNoise    butterbp  aNoise * kEnv, 2800, 2600
aSig      =         (aMode1 + aMode2) * 2.5 + aNoise
aSig      =         aSig * iAmp * 0.55
          elseif iNote == 39 then
kEnv      expseg    1, 0.009, 0.1, 0.001, 1, 0.009, 0.1, 0.001, 1, 0.009, 0.1, 0.001, 1, 0.2 * iDcy, 0.001
aNoise    noise     1, 0
aSig      butterbp  aNoise * kEnv, 1300, 1000
aSig      =         aSig * iAmp * 0.9
          elseif iNote == 42 || iNote == 44 || iNote == 46 || iNote == 37 then
iDecay    =         (iNote == 46 ? 0.42 : 0.055) * iDcy
kEnv      expseg    1, iDecay, 0.001
aM1       vco2      1, 205, 10
aM2       vco2      1, 304, 10
aM3       vco2      1, 369, 10
aM4       vco2      1, 522, 10
aM5       vco2      1, 540, 10
aM6       vco2      1, 800, 10
aMetal    =         aM1 * aM2 + aM3 * aM4 + aM5 * aM6
aMetal    butterhp  aMetal, 7200
aMetal    butterbp  aMetal, 10000, 6000
aSig      =         aMetal * kEnv * iAmp * (0.6 + iVel * 0.4)
          elseif iNote == 49 || iNote == 57 || iNote == 51 then
iDecay    =         (iNote == 51 ? 0.6 : 1.3) * iDcy
kEnv      expseg    1, iDecay, 0.001
aM1       vco2      1, 211, 10
aM2       vco2      1, 317, 10
aM3       vco2      1, 473, 10
aM4       vco2      1, 613, 10
aMetal    =         aM1 * aM2 + aM3 * aM4
aNoise    noise     0.6, 0
aSig      butterhp  (aMetal + aNoise) * kEnv, 4200
aSig      =         aSig * iAmp * 0.3
          else
iTone     =         cpsmidinn(iNote)
kPitch    expseg    iTone * 1.6, 0.04, iTone, 0.3, iTone * 0.9
kEnv      expseg    1, 0.35 * iDcy, 0.001
kHit      linseg    1, 0.0015, 0
aHit      noise     1, 0
aBody     mode      aHit * kHit, iTone, 30
aTone     oscili    kEnv, kPitch, giSine
aSig      =         (aTone + aBody * 2) * iAmp * 0.8
          endif
gaRvbL    +=        aSig * 0.07
gaRvbR    +=        aSig * 0.07
gaMixL    +=        aSig
gaMixR    +=        aSig
          endin

; grains: granular synthesis from a wavetable. Tens to hundreds of grains a
; second, each a few hundredths of a second of saw in a soft window, each a
; little off the pitch. Separate clouds for left and right make it wide, and
; the velocity sets how dense and how far apart the grains are.
          instr     8
iFreq     =         cpsmidinn(p4)
iAmp      =         p5
iVel      =         limit(p5 / 0.5, 0, 1)
kDn       chnget    "grainsDensity"
kSz       chnget    "grainsSize"
kSp       chnget    "grainsSpread"
kCt       chnget    "grainsCutoff"
kEnv      madsr     0.25, 0.4, 0.8, 1.2
kDens     =         kDn * (0.6 + iVel * 0.8)
kDev      =         iFreq * kSp * 0.03 * (0.4 + iVel * 0.6)
aL        grain3    iFreq, 0, kDev, 1, kSz, kDens, 128, giSaw, giHann, 0, 0, 0, 0
aR        grain3    iFreq, 0, kDev, 1, kSz, kDens, 128, giSaw, giHann, 0, 0, 0, 0
kCut      =         kCt * (0.4 + iVel * 0.6) + kEnv * 1500
aL        moogladder aL * iAmp * kEnv * 0.45, kCut, 0.1
aR        moogladder aR * iAmp * kEnv * 0.45, kCut, 0.1
gaRvbL    +=        aL * 0.5
gaRvbR    +=        aR * 0.5
gaMixL    +=        aL
gaMixR    +=        aR
          endin

; strings: a bowed string as a waveguide. A bow with pressure and position
; drives a delay line tuned to the pitch; the bow presses harder as the note
; starts, which gives the scrape, and vibrato comes in after the attack.
          instr     9
iFreq     =         cpsmidinn(p4)
iAmp      =         p5
iVel      =         limit(p5 / 0.45, 0, 1)
kPr       chnget    "stringsPressure"
kPos      chnget    "stringsPosition"
kVb       chnget    "stringsVibrato"
kBr       chnget    "stringsBright"
kEnv      madsr     0.12, 0.3, 0.85, 0.35
kPres     linseg    0.5, 0.15, 0.8 + iVel * 0.5, 0.6, 0.65 + iVel * 0.3
kVibA     linseg    0, 0.35, 0, 0.7, 1
aBow      wgbow     1, iFreq, kPr * kPres, kPos, 5.3, kVibA * kVb * 0.024, giSine
aSig      butterlp  aBow, kBr * (0.5 + iVel * 0.5)
aSig      =         aSig * iAmp * kEnv * 0.9
aSig      dcblock2  aSig
gaRvbL    +=        aSig * 0.4
gaRvbR    +=        aSig * 0.4
gaMixL    +=        aSig * 0.9
gaMixR    +=        aSig
          endin

; loop clock for jam mode: at each cycle start, fire the notes in the table named
; by the "loopTable" channel. Csound's own clock, so the loop never drifts.
          instr     90
iLen      =         p4
iStart    times
          chnset    iStart, "loopStart"
kTime     timeinsts
kCycle    =         floor(kTime / iLen)
kLast     init      -1
          if kCycle != kLast then
kLast     =         kCycle
kLate     =         kTime - kCycle * iLen
kTab      chnget    "loopTable"
kCount    tablekt   0, kTab
kRow      =         0
          while kRow < kCount do
kAt       =         1 + kRow * 5
kIns      tablekt   kAt, kTab
kSt       tablekt   kAt + 1, kTab
kDur      tablekt   kAt + 2, kTab
kPch      tablekt   kAt + 3, kTab
kAmp      tablekt   kAt + 4, kTab
          event     "i", kIns, max(0, kSt - kLate), kDur, kPch, kAmp
kRow      +=        1
          od
          endif
          chnset    kCycle, "loopCycle"
          endin

; master: a plate-like reverb, then a tanh soft limiter so a dense arrangement never clips
          instr     99
aWetL, aWetR reverbsc  gaRvbL, gaRvbR, 0.82, 10000
aL        =         (gaMixL + aWetL * 0.32) * 0.85
aR        =         (gaMixR + aWetR * 0.32) * 0.85
          outs      (tanh(aL))*3.6, (tanh(aR))*3.6
gaRvbL    =         0
gaRvbR    =         0
gaMixL    =         0
gaMixR    =         0
          endin

; your melody: add a sweeping resonant lowpass filter
          instr     21
iCps      =         cpsmidinn(p4)
kAmp      madsr     0.005, 0.2, 0.6, 0.4
aSaw1     vco2      1, iCps * 1.003
aSaw2     vco2      1, iCps * 0.997
aSrc      =         (aSaw1 + aSaw2) * 0.5
kSweep    expsegr   6000, 0.6, 400, 0.3, 300
kCut      =         limit(kSweep + iCps, 100, 12000)
aFilt     moogladder aSrc, kCut, 0.6
aOut      =         aFilt * kAmp * p5
aL        =         aOut
aR        =         aOut
gaMixL    +=        aL
gaMixR    +=        aR
gaRvbL    +=        aL * 0.15
gaRvbR    +=        aR * 0.15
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
