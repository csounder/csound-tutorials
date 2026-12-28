<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jean-bird-chestnut-warbler.csd: Chestnut-sided Warbler
; Jeanette C. From The Csound Catalog: Jeanette C. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Chestnut-sided warbler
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

; Chestnut-sided warbler (Setophaga pensylvanica)
; https://en.wikipedia.org/wiki/Chestnut-sided_warbler
; Habitat: forests (with scrubs and bushes)
; iAge - simple age/size parameter between 0 and 1, where 0 is young/small
; (default: 1)
; kTrig - Optional trigger for the bird call, if omitted the call will be
; triggered once
          opcode    m_aves_chestnut_warbler, a, pJ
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
iChestnutWarblerY =         ftgenonce(0, 0, -1000, 7, 1, 300, .5, 300, 1, 200, .2, 200, 0)
iChestnutWarblerV =         ftgenonce(0, 0, -1000, 7, .2, 500, 1, 500, 0)
iChestnutWarblerW =         ftgenonce(0, 0, -1000, 7, .5, 150, 0, 300, .1, 150, 1, 100, .9, 300, .9)
iChestnutWarblerA =         ftgenonce(0, 0, -1000, 7, 0, 950, 1, 50, 1)
iChestnutWarblerB =         ftgenonce(0, 0, -1000, 7, 1, 250, .3, 350, .15, 400, 0)
iChestnutWarblerAmp1 =         ftgenonce(0, 0, -1000, 7, 0, 900, 1, 100, 0)
iChestnutWarblerAmp2 =         ftgenonce(0, 0, -1000, 7, 0, 100, 1, 300, .1, 100, .9, 100, .1, 100, 1, 300, 0)

; Create partial harmonic amp ftables
iChestnutWarblerHarm =         ftgenonce(0, 0, 2, 2, 1, .1)

; Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_chestnut_warbler-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

; Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_oscbank", 0, (.1 * iDurRand), SchannelName, (4050 * iFreqScale), (1200 * iFreqScale), .05, \
                      iChestnutWarblerY, giAvesMainAmp, iChestnutWarblerHarm)
          schedulek("_Aves_oscbank", (.15 * iDurRand), (.03 * iDurRand), SchannelName, (3900 * iFreqScale), \
                      (300 * iFreqScale), .07, iChestnutWarblerV, giAvesMainAmp, iChestnutWarblerHarm)
          schedulek("_Aves_oscbank", (.2 * iDurRand), (.1 * iDurRand), SchannelName, (4050 * iFreqScale), \
                      (1200 * iFreqScale), .15, iChestnutWarblerY, iChestnutWarblerAmp1, iChestnutWarblerHarm)
          schedulek("_Aves_oscbank", (.32 * iDurRand), (.03 * iDurRand), SchannelName, (3800 * iFreqScale), \
                      (500 * iFreqScale), .1, iChestnutWarblerV, giAvesMainAmp, iChestnutWarblerHarm)
          schedulek("_Aves_oscbank", (.4 * iDurRand), (.1 * iDurRand), SchannelName, (4000 * iFreqScale), \
                      (1200 * iFreqScale), .2, iChestnutWarblerY, giAvesTap, iChestnutWarblerHarm)
          schedulek("_Aves_oscbank", (.55 * iDurRand), (.03 * iDurRand), SchannelName, (3800 * iFreqScale), \
                      (500 * iFreqScale), .15, iChestnutWarblerV, giAvesMainAmp, iChestnutWarblerHarm)
          schedulek("_Aves_oscbank", (.62 * iDurRand), (.1 * iDurRand), SchannelName, (4000 * iFreqScale), \
                      (1200 * iFreqScale), .2, iChestnutWarblerY, giAvesTap, iChestnutWarblerHarm)
          schedulek("_Aves_oscbank", (.75 * iDurRand), (.03 * iDurRand), SchannelName, (3800 * iFreqScale), \
                      (500 * iFreqScale), .15, iChestnutWarblerV, giAvesMainAmp, iChestnutWarblerHarm)
          schedulek("_Aves_oscbank", (.81 * iDurRand), (.1 * iDurRand), SchannelName, (4000 * iFreqScale), \
                      (1200 * iFreqScale), .2, iChestnutWarblerY, giAvesTap, iChestnutWarblerHarm)
          schedulek("_Aves_oscbank", (.95 * iDurRand), (.12 * iDurRand), SchannelName, (3800 * iFreqScale), \
                      (2200 * iFreqScale), .15, iChestnutWarblerW, iChestnutWarblerAmp2, iChestnutWarblerHarm)
          schedulek("_Aves_oscbank", (1.1 * iDurRand), (.12 * iDurRand), SchannelName, (3800 * iFreqScale), \
                      (2200 * iFreqScale), .15, iChestnutWarblerW, iChestnutWarblerAmp2, iChestnutWarblerHarm)
          schedulek("_Aves_oscbank", (1.25 * iDurRand), (.12 * iDurRand), SchannelName, (2500 * iFreqScale), \
                      (2200 * iFreqScale), .25, iChestnutWarblerA, iChestnutWarblerAmp1, iChestnutWarblerHarm)
          schedulek("_Aves_oscbank", (1.4 * iDurRand), (.12 * iDurRand), SchannelName, (2500 * iFreqScale), \
                      (4000 * iFreqScale), .15, iChestnutWarblerB, giAvesMainAmp, iChestnutWarblerHarm)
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
aBird     m_aves_chestnut_warbler iAge
aL, aR    pan2      aBird * iamp, .3 + rnd31(.2, 0) + .2
          outs      aL*4.2, aR*4.2
          endin
</CsInstruments>
<CsScore>
i 1 0    1.69 440 1
i 1 2.29 1.69 440 1
i 1 4.58 1.69 587 .7  ; a young one answers
e
</CsScore>
</CsoundSynthesizer>
