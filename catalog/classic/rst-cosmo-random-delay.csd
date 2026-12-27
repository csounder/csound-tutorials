<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-cosmo-random-delay.csd: COSMO: Random Delay
; Alex Hofmann and Bernt Isak Wærstad. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Default argument values

; Toggle printing on/off

; Max and minimum values

; RandDelay - 1 in / 1 out

          opcode    RandDelay, a, akkkkk

ain, kRange, kSpeed, kFeedback, kDryWet, kStereoMode xin

kRange    init      0.1
kSpeed    init      0.4

kFeedback init      0.2
kDryWet   init      0.5
aWet      init      0

kRange    scale     kRange, 15, 0.001
kSpeed    scale     kSpeed, 2, 0.001
kFeedback scale     kFeedback, 1, 0
kDryWet   scale     kDryWet, 1, 0

          if 0 == 1 then
Sr        sprintfk  "RandDly Range: %f", kRange

Ss        sprintfk  "RandDly Speed: %f", kSpeed

Sfb       sprintfk  "RandDly Feedback: %f", kFeedback

Smix      sprintfk  "RandDly Mix: %f", kDryWet
          endif

aPulse    lfo       0.5, 3, 1
aPulse    butlp     aPulse, 100

aInSig    =         (ain*aPulse)

          if kStereoMode == 0 then
kRangeMod =         1
kSpeedMod =         1
kSeed     =         42
          else
kRangeMod =         1.05
kSpeedMod =         0.95
kSeed     =         86400
          endif

aRandomTimes randh     kRange*kRangeMod, kSpeed*kSpeedMod, i(kSeed), 0, 0.401
aRandomTimes butlp     aRandomTimes, 2

aDelay    delayr    15
aWet      deltap3   aRandomTimes             ; data at a flexible position is read from the delayline
          delayw    aInSig+(aWet*kFeedback)  ; the audio-in is written to the delayline, - to get a feedbackdelay, the delaysignal (aWet) is also added, but scaled by kFeedback

aOut      ntrpol    ain, aWet*2, kDryWet

          xout      aOut

          endop

; RandDelay - 1 in / 2 out

          opcode    RandDelay, aa, akkkk

ain, kRange, kSpeed, kFeedback, kDryWet xin

aL        RandDelay ain, kRange, kSpeed, kFeedback, kDryWet, 0
aR        RandDelay ain, kRange, kSpeed, kFeedback, kDryWet, 1

          xout      aL, aR

          endop

; RandDelay - 1 in / 2 out

          opcode    RandDelay, aa, aakkkk

ainL, ainR, kRange, kSpeed, kFeedback, kDryWet xin

aL        RandDelay ainL, kRange, kSpeed, kFeedback, kDryWet, 0
aR        RandDelay ainR, kRange, kSpeed, kFeedback, kDryWet, 1

          xout      aL, aR

          endop

          instr     1
aL        diskin2   "fox.wav", 1, 0, 1       ; the live input
aR        =         aL

; Use analog input 0 to control Mix
kMix      init      0.6                      ; Mix, 0 to 1

; Use analog input 1 to control Range
kRange    init      0.5                      ; Range, 0 to 1

; Use analog input 2 to control Drive
kSpeed    init      0.5                      ; Speed, 0 to 1

; Use analog input 2 to control Feedback
kFeed     init      0.5                      ; Feed, 0 to 1

; All arguments are normalized (0-1)

; RandDelay Arguments: Range, Speed, Feedback, Dry/wet mix, [Stereo Mode 1i/1o only]
; RandDelay Defaults:  0.1, 0.4, 0.2, 0.5 [, 0]

aL, aR    RandDelay aL, aR, kRange, kSpeed, kFeed, kMix

          outs      aL, aR

          endin
</CsInstruments>
<CsScore>
i 1 0 16
</CsScore>
</CsoundSynthesizer>
