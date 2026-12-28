<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jean-bird-yellow-warbler.csd: American Yellow Warbler
; Jeanette C. From The Csound Catalog: Jeanette C. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; American yellow warbler
; one of the forty bird calls in the Aves collection, version 1.0, by Jeanette C.
; after bird.clm and bird.scm by Bill Schottstaedt (CCRMA, Stanford)

          seed      0

; Global ftables used throughout the m_aves library
; Sine wave
giSine    =         ftgen(0, 0, 32768, 10, 1)
; Table for harmonic number for additive synthesis, integers from 1
giHarmonics =         ftgen(0, 0, 128, -7, 1, 128, 129)

; Generic envelope shapes
giAvesRampUp =         ftgen(0, 0, 4096, 7, 0, 4096, 1)
giAvesRampDown =         ftgen(0, 0, 4096, 7, 1, 4096, 0)
giAvesMainAmp =         ftgen(0, 0, 4096, 7, 0, 1024, 1, 1434, .75, 614, 1.0, 1024, 0)
giAvesTap =         ftgen(0, 0, 4096, 7, 0, 41, 1, 4014, 1, 41, 0)
giAvesAmp =         ftgen(0, 0, 4096, 7, 0, 1024, 1, 2048, 1, 1024, 0)

          instr     +_Aves_oscbank
; Initialise internal variables from parameters
SchannelName =         strget(p4)
iFreq     init      p5 * (1 - rnd31(.01, 0))
iFMScale  init      p6 * (1 - rnd31(.04, 0))
iAmpScale init      p7 * (1 - rnd31(.03, 0))
iFreqEnvFt init      p8
iAmpEnvFt init      p9
iPartialsFt init      p10
iPartialCount =         tableng(iPartialsFt)
iDuration init      p3
iRandomRead init      (1 - linrand(.02))

; Create a reading pointer into the envelope ftables
kReader   =         line(0, (iDuration * iRandomRead), 1)

; Create the frequency and amplitude envelope
kFreqEnv  =         table(kReader, iFreqEnvFt, 1, 0, 0)
kFreqEnv  *=        iFMScale
kAmpEnv   =         table(kReader, iAmpEnvFt, 1, 0, 0)
kAmpEnv   *=        iAmpScale

; Create the audio output from the additive oscillator bank
aOsc      =         adsynt(kAmpEnv, (iFreq + kFreqEnv), giSine, giHarmonics, iPartialsFt, iPartialCount)

; Output the audio
          chnmix(aOsc, SchannelName)
          endin

          instr     +_Aves_osc
; Initialise internal variables from parameters
SchannelName =         strget(p4)
iFreq     init      p5 * (1 - rnd31(.01, 0))
iFMScale  init      p6 * (1 - rnd31(.04, 0))
iAmpScale init      p7 * (1 - rnd31(.02, 0))
iFreqEnvFt init      p8
iAmpEnvFt init      p9
iDuration init      p3
iRandRead =         (1 - linrand(.01))

; Create a reading pointer into the envelope ftables
kReader   =         line(0, (iDuration * iRandRead), 1)

; Create and scale the frequency and amplitude envelopes
kFreqEnv  =         table(kReader, iFreqEnvFt, 1, 0, 0)
kFreqEnv  *=        iFMScale
kAmpEnv   =         table(kReader, iAmpEnvFt, 1, 0, 0)
kAmpEnv   *=        iAmpScale

; Create the audio with a simple sine oscillator
aOsc      =         oscil(kAmpEnv, (iFreq + kFreqEnv), giSine)

; Output the audio
          chnmix(aOsc, SchannelName)
          endin

; American yellow warbler (Setophaga petechia)
; https://en.wikipedia.org/wiki/American_yellow_warbler
; Habitat: near rivers and most other lands with many small trees
; iAge - simple age/size parameter between 0 and 1, where 0 is young/small
; (default: 1)
; kTrig - Optional trigger for the bird call, if omitted the call will be
; triggered once
          opcode    m_aves_yellow_warbler, a, pJ
iAge, kTrig xin

; Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

; Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

; duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

; specific envelopes
iYellowWarbler1 =         ftgenonce(0, 0, -1000, 7, 1, 50, 1, 550, 0, 20, .3, 20, .1)
iYellowWarbler2 =         ftgenonce(0, 0, -1000, 7, 0, 600, 1, 400, .5)
iYellowWarbler3 =         ftgenonce(0, 0, -1000, 7, 0, 300, .2, 500, .7, 200, .1)
iYellowWarblerAmp =         ftgenonce(0, 0, -1000, 7, 0, 900, 1, 100, 0)

; Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_yellow_warbler-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

; Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_osc", 0, (.05 * iDurRand), SchannelName, (5600 * iFreqScale), (400 * iFreqScale), .05, iYellowWarbler2, giAvesMainAmp)
          schedulek("_Aves_osc", (.23 * iDurRand), (.12 * iDurRand), SchannelName, (5000 * iFreqScale), \
                      (1500 * iFreqScale), .15, iYellowWarbler1, iYellowWarblerAmp)
          schedulek("_Aves_osc", (.45 * iDurRand), (.13 * iDurRand), SchannelName, (5000 * iFreqScale), \
                      (1700 * iFreqScale), .17, iYellowWarbler1, iYellowWarblerAmp)
          schedulek("_Aves_osc", (.62 * iDurRand), (.16 * iDurRand), SchannelName, (5000 * iFreqScale), \
                      (2000 * iFreqScale), .2, iYellowWarbler1, iYellowWarblerAmp)
          schedulek("_Aves_osc", (.85 * iDurRand), (.15 * iDurRand), SchannelName, (5000 * iFreqScale), \
                      (2000 * iFreqScale), .2, iYellowWarbler1, iYellowWarblerAmp)
          schedulek("_Aves_osc", (1.05 * iDurRand), (.075 * iDurRand), SchannelName, (3700 * iFreqScale), \
                      (1000 * iFreqScale), .2, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_osc", (1.15 * iDurRand), (.075 * iDurRand), SchannelName, (3700 * iFreqScale), \
                      (800 * iFreqScale), .15, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_osc", (1.25 * iDurRand), (.075 * iDurRand), SchannelName, (3700 * iFreqScale), \
                      (800 * iFreqScale), .15, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_osc", (1.4 * iDurRand), (.2 * iDurRand), SchannelName, (3700 * iFreqScale), \
                      (2000 * iFreqScale), .2, iYellowWarbler3, iYellowWarblerAmp)
          endif

; Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      (aOut)
kPlay     =         0
          endop

          instr     1
icps      =         p4              ; Pitch: at 440 the bird sings where the real one does
iamp      =         p5              ; Loudness
iAge      =         3 - icps / 220  ; 1 is grown up, 0 is young and a fifth higher
aBird     m_aves_yellow_warbler iAge
aL, aR    pan2      aBird * iamp, .3 + rnd31(.2, 0) + .2
          outs      aL*5, aR*5
          endin
</CsInstruments>
<CsScore>
i 1 0    1.76 440 1
i 1 2.36 1.76 440 1
i 1 4.72 1.76 587 .7  ; a young one answers
e
</CsScore>
</CsoundSynthesizer>
