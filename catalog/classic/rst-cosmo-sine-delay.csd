<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-cosmo-sine-delay.csd: COSMO: Sine Delay
; Alex Hofmann and Bernt Isak Wærstad. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         16
nchnls    =         2
0dbfs     =         1

; Default argument values

; Toggle printing on/off

; Max and minimum values

; SineDelay - 1 in / 1 out

          opcode    SineDelay, a, akkkkk

ain, kRange, kFrequency, kModIdx, kFeedback, kDryWet xin

kRange    init      0.8
kFrequency init      0.3
kModIdx   init      0.1
kFeedback init      0.3
kDryWet   init      0.5
aWet      init      0.5

kRange    scale     kRange, 0.5, 0.001

kFrequency expcurve  kFrequency, 10
kFrequency scale     kFrequency, 10, 0.1

kModIdx   scale     kModIdx, 5, 0

kFeedback scale     kFeedback, 1, 0

kDryWet   scale     kDryWet, 1, 0

          if 0 == 1 then
Srange    sprintfk  "SindeDelay range: %f", kRange
Sfreq     sprintfk  "SineDelay Frequency: %fHz", kFrequency
Smod      sprintfk  "SineDelay Modulation Index: %d", kModIdx
Sfb       sprintfk  "SineDelay Feedback: %f", kFeedback
Smix      sprintfk  "SineDelay Mix: %f", kDryWet
          endif

kRange    port      kRange, 0.1
aRange    interp    kRange

kFrequency port      kFrequency, 0.1

; Frequency modulation of the sine controlling the delay time
kMod      oscil     kModIdx*kFrequency, kFrequency*kModIdx
aSin      poscil    aRange, kFrequency+kMod

aDelay    delayr    0.5*2
aWet      deltap3   aSin+0.5              ; data at a flexible position is read from the delayline
          delayw    ain+(aWet*kFeedback)  ; the audio in is written to the delayline, - to get a feedbackdelay, the delaysignal (aWet) is also added, but scaled by kFeedback

aOut      ntrpol    ain, aWet, kDryWet

          xout      aOut
          endop

; SineDelay - 1 in / 2 out

          opcode    SineDelay, aa, akkkkk

ain, kRange, kFrequency, kModIdx, kFeedback, kDryWet xin

aoutL     SineDelay ain, kRange, kFrequency, kModIdx, kFeedback, kDryWet
aoutR     SineDelay ain, kRange, kFrequency, kModIdx, kFeedback, kDryWet

          xout      aoutL, aoutR
          endop

; SineDelay - 2 in / 2 out

          opcode    SineDelay, aa, aakkkkk

ainL, ainR, kRange, kFrequency, kModIdx, kFeedback, kDryWet xin

aoutL     SineDelay ainL, kRange, kFrequency, kModIdx, kFeedback, kDryWet
aoutR     SineDelay ainR, kRange, kFrequency, kModIdx, kFeedback, kDryWet

          xout      aoutL, aoutR
          endop

          instr     1
aL        diskin2   "fox.wav", 1, 0, 1    ; the live input
aR        =         aL

; Use analog input 0 to control Mix
kMix      init      0.6                   ; Mix, 0 to 1

; Use analog input 1 to control Range
kRange    init      0.5                   ; Range, 0 to 1

; Use analog input 2 to control Freq
kFreq     init      0.5                   ; Frequency, 0 to 1

; Use analog input 3 to control Index
kIndex    init      0.5                   ; Index, 0 to 1

; Use analog input 4 to control Feed
kFeed     init      0.5                   ; Feed, 0 to 1

; All arguments are normalized (0-1)

; SineDelay Arguments: Range, Frequency, ModulationIdx, Feedback, Dry/wet mix
; SineDelay Defaults:  0.8, 0.3, 0.1, 0.3, 0.5

aL, aR    SineDelay aL, aR, kRange, kFreq, kIndex, kFeed, kMix

          outs      aL, aR

          endin
</CsInstruments>
<CsScore>
i 1 0 16
</CsScore>
</CsoundSynthesizer>
