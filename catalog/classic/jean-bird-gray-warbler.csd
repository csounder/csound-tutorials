<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jean-bird-gray-warbler.csd: Black-throated Gray Warbler
; Jeanette C. From The Csound Catalog: Jeanette C. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Black-throated gray warbler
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

; ck-throated gray warbler (Setophaga nigrescens)
; https://en.wikipedia.org/wiki/Black-throated_gray_warbler
; Habitat: various forests with underbrush and scrub lands
; iAge - simple age/size parameter between 0 and 1, where 0 is young/small
; (default: 1)
; kTrig - Optional trigger for the bird call, if omitted the call will be
; triggered once
          opcode    m_aves_gray_warbler, a, pJ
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
iGrayWarbler1 =         ftgenonce(0, 0, -1000, 7, .5, 20, .6, 20, .45, 20, .62, 20, .4, 20, .65, 20, .35, 20, .7, 40, \
                      .3, 20, .7, 20, .3, 20, .7, 10, .2, 50, .8, 50, .1, 50, .9, 50, 0, 50, 1, 50, 0, 50, 1, 50, 0, \
                      50, 1, 50, 0, 50, 1, 50, 0, 50, 1, 50, 0, 50, .5)
iGrayWarbler2 =         ftgenonce(0, 0, -1000, 7, 0, 10, .4, 10, 0, 10, .4, 10, 0, 10, .4, 10, 0, 10, .4, 10, 0, 10, \
                      .4, 10, 0, 150, .8, 150, .3, 150, 1, 150, 0, 150, .8, 150, .4)
iGrayWarbler3 =         ftgenonce(0, 0, -1000, 7, 1, 10, .6, 10, 1, 10, .6, 10, 1, 10, .6, 10, 1, 10, .6, 10, 1, 10, \
                      .6, 10, 1, 10, .6, 10, 1, 10, .6, 10, 1, 10, .6, 10, 1, 10, .6, 10, 1, 10, .6, 10, 1, 10, .55, \
                      10, 1, 10, .5, 10, 1, 10, .5, 10, 1, 10, .5, 10, 1, 10, .5, 10, 1, 10, .5, 10, 1, 10, .5, 10, 1, \
                      10, .5, 10, 1, 10, .5, 10, 1, 10, .5, 10, 1, 10, .5, 10, 1, 10, .5, 10, 1, 10, .5, 10, 1, 10, \
                      .5, 10, 1, 10, .5, 10, 1, 10, .5, 10, 1, 10, .5, 10, 1, 10, .5, 10, 1, 10, .5, 10, 1, 10, .5, \
                      10, 1, 400, 0)

; Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_gray_warbler-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

; Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_osc", 0, (.12 * iDurRand), SchannelName, (3700 * iFreqScale), (600 * iFreqScale), .05, iGrayWarbler1, giAvesMainAmp)
          schedulek("_Aves_osc", (.18 * iDurRand), (.08 * iDurRand), SchannelName, (3000 * iFreqScale), \
                      (800 * iFreqScale), .07, iGrayWarbler2, giAvesMainAmp)
          schedulek("_Aves_osc", (.28 * iDurRand), (.12 * iDurRand), SchannelName, (3700 * iFreqScale), \
                      (600 * iFreqScale), .12, iGrayWarbler1, giAvesMainAmp)
          schedulek("_Aves_osc", (.44 * iDurRand), (.08 * iDurRand), SchannelName, (3000 * iFreqScale), \
                      (800 * iFreqScale), .15, iGrayWarbler2, giAvesMainAmp)
          schedulek("_Aves_osc", (.54 * iDurRand), (.12 * iDurRand), SchannelName, (3700 * iFreqScale), \
                      (600 * iFreqScale), .2, iGrayWarbler1, giAvesMainAmp)
          schedulek("_Aves_osc", (.72 * iDurRand), (.08 * iDurRand), SchannelName, (3000 * iFreqScale), \
                      (800 * iFreqScale), .25, iGrayWarbler2, giAvesMainAmp)
          schedulek("_Aves_osc", (.82 * iDurRand), (.12 * iDurRand), SchannelName, (3700 * iFreqScale), \
                      (600 * iFreqScale), .25, iGrayWarbler1, giAvesMainAmp)
          schedulek("_Aves_osc", (.96 * iDurRand), (.2 * iDurRand), SchannelName, (3000 * iFreqScale), \
                      (2000 * iFreqScale), .2, iGrayWarbler3, giAvesMainAmp)
          schedulek("_Aves_osc", (1.2 * iDurRand), (.02 * iDurRand), SchannelName, (4500 * iFreqScale), \
                      (500 * iFreqScale), .05, giAvesRampUp, giAvesMainAmp)
          schedulek("_Aves_osc", (1.25 * iDurRand), (.02 * iDurRand), SchannelName, (4200 * iFreqScale), \
                      (800 * iFreqScale), .05, giAvesRampUp, giAvesMainAmp)
          schedulek("_Aves_osc", (1.3 * iDurRand), (.02 * iDurRand), SchannelName, (4000 * iFreqScale), \
                      (900 * iFreqScale), .05, giAvesRampUp, giAvesMainAmp)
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
aBird     m_aves_gray_warbler iAge
aL, aR    pan2      aBird * iamp, .3 + rnd31(.2, 0) + .2
          outs      aL*3.9, aR*3.9
          endin
</CsInstruments>
<CsScore>
i 1 0    1.47 440 1
i 1 2.07 1.47 440 1
i 1 4.14 1.47 587 .7  ; a young one answers
e
</CsScore>
</CsoundSynthesizer>
