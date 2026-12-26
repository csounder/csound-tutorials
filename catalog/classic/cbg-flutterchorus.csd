<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-flutterchorus.csd: Flutter Chorus
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    FlutterChorus, a, aaakkki
aIn, aDelTim, aAmpMod, kFeedback, kDamping, kDryWetMix, iMaxDel xin
; delay buffer
aIgnore   delayr    iMaxDel
aTap      deltapi   aDelTim
aTap      *=        aAmpMod
aTap      tone      aTap, kDamping
          delayw    aIn + (aTap * kFeedback)
aMix      ntrpol    aIn, aTap, kDryWetMix
          xout      aMix
          endop

          instr     1

aInL      diskin2   "fox.wav", 1, 0, 1 ; the live input
aInR      =         aInL

kCycles   init      1           ; Cycles, 1 to 32
kPitchModDepth init      0.002  ; Pitch modulation depth, 0 to 0.1
kAmpModDepth init      0        ; Amplitude modulation depth, 0 to 12
kDelTime  =         0.4         ; Delay time, 0.01 to 4
kFeedback init      0.9         ; Feedback, 0 to 0.98
kDamping  init      20000       ; Damping, 1000 to 20000
kInputGain init      0.5        ; Input gain, 0 to 1
kDryWetMix init      0.5        ; Dry/wet, 0 to 1
kPitchShape init      1         ; Pitch shape, 1 to 4: Sine | Tri. | Exp | Log
kPhaseOS  init      0.5         ; Phase offset, 0 to 0.5

kPortTime linseg    0, 0.01, 0.1
kDelTime  portk     kDelTime, kPortTime
aDelTime  interp    kDelTime

aInL      *=        a(kInputGain)
aInR      *=        a(kInputGain)

iSin      ftgen     1, 0, 4096, 10, 1
iTri      ftgen     2, 0, 4096, -7, -1, 2048, 1, 2048, -1
iExp      ftgen     3, 0, 4096, 9, 0.5, 1, 0
iLog      ftgen     4, 0, 4096, 9, 0.5, 1, 180

kFreq     =         1 / kDelTime
iTri      ftgen     0, 0, 1024, 7, 0, 512, 1, 512, 0
kPhs      oscil     1, kFreq, iTri
kCol      =         kPhs*255

          if changed:k(kPitchShape,kPhaseOS)==1 then
          reinit    RESTART_LFO1
          endif
RESTART_LFO1:

aTimeMod  oscili    (kPitchModDepth * kDelTime) / kCycles, kCycles / kDelTime, i(kPitchShape), i(kPhaseOS) * 0

iAmpDep   =         0
aAmpMod   oscili    kAmpModDepth / 2, kCycles / kDelTime, iTri, i(kPhaseOS) * 0
aAmpMod   -=        kAmpModDepth / 2

          rireturn

iMaxDel   =         5
aAmpMod   =         ampdbfs(aAmpMod)
aOut      FlutterChorus aInL, aDelTime + aTimeMod, aAmpMod, kFeedback, kDamping, kDryWetMix, iMaxDel
          outch     1, aOut
kFreq     =         1 / kDelTime
iTri      ftgen     0, 0, 1024, 7, 0, 512, 1, 512, 0
kPhs      oscil     1, kFreq, iTri
kCol      =         kPhs*255

          if changed:k(kPitchShape,kPhaseOS)==1 then
          reinit    RESTART_LFO2
          endif
RESTART_LFO2:

aTimeMod  oscili    (kPitchModDepth * kDelTime) / kCycles, kCycles / kDelTime, i(kPitchShape), i(kPhaseOS) * 1

iAmpDep   =         0
aAmpMod   oscili    kAmpModDepth / 2, kCycles / kDelTime, iTri, i(kPhaseOS) * 1
aAmpMod   -=        kAmpModDepth / 2

          rireturn

iMaxDel   =         5
aAmpMod   =         ampdbfs(aAmpMod)
aOut      FlutterChorus aInL, aDelTime + aTimeMod, aAmpMod, kFeedback, kDamping, kDryWetMix, iMaxDel
          outch     2, aOut

          endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
