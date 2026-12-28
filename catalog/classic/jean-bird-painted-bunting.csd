<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jean-bird-painted-bunting.csd: Painted Bunting
; Jeanette C. From The Csound Catalog: Jeanette C. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Painted bunting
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

; Painted bunting (Passerina ciris)
; https://en.wikipedia.org/wiki/Painted_bunting
; Habitat: woodlands edges, thickets, brush/scrubs (near rivers)
; iAge - simple age/size parameter between 0 and 1, where 0 is young/small
; (default: 1)
; kTrig - Optional trigger for the bird call, if omitted the call will be
; triggered once
          opcode    m_aves_painted_bunting, a, pJ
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
iBuntingUp =         giAvesRampUp
iBuntingDown =         giAvesRampDown
iBunting3 =         ftgenonce(0, 0, -1000, 7, 0, 500, 1, 500, 0)
iBunting4 =         ftgenonce(0, 0, -1000, 7, .7, 150, 0, 250, 1, 400, 1, 200, .5)
iBunting5 =         ftgenonce(0, 0, -1000, 7, 1, 250, .4, 500, .5, 250, 0)
iBunting6 =         ftgenonce(0, 0, -1000, 7, .3, 400, .4, 100, 1, 100, .2, 400, 0)
iBunting7 =         ftgenonce(0, 0, -1000, 7, .4, 250, 0, 100, 1, 150, 0, 150, 1, 100, 0, 100, 1, 150, 0)
iBunting8 =         ftgenonce(0, 0, -1000, 7, 0, 500, 1, 500, .5)
iBunting9 =         ftgenonce(0, 0, -1000, 7, .3, 300, 1, 300, .3, 400, 0)
iBuntingAmp1 =         ftgenonce(0, 0, -1000, 7, 0, 900, 1, 100, 0)
iBuntingAmp2 =         ftgenonce(0, 0, -1000, 7, 0, 100, .5, 50, 0, 250, 1, 500, 1, 100, 0)
iBuntingAmp3 =         ftgenonce(0, 0, -1000, 7, 0, 50, 1, 250, 1, 200, .3, 400, 1, 100, 0)
iBuntingAmp4 =         ftgenonce(0, 0, -1000, 7, 0, 50, 1, 250, .2, 300, .2, 300, 1, 100, 0)
iBuntingAmp5 =         ftgenonce(0, 0, -1000, 7, 0, 100, .5, 400, .5, 400, 1, 100, 0)

; Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_painted_bunting-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

; Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_osc", 0, (.1 * iDurRand), SchannelName, (3100 * iFreqScale), (900 * iFreqScale), .05, iBuntingUp, iBuntingAmp1)
          schedulek("_Aves_osc", (.16 * iDurRand), (.07 * iDurRand), SchannelName, (4100 * iFreqScale), \
                      (700 * iFreqScale), .15, iBuntingDown, giAvesMainAmp)
          schedulek("_Aves_osc", (.31 * iDurRand), (.12 * iDurRand), SchannelName, (3700 * iFreqScale), \
                      (1000 * iFreqScale), .2, iBunting3, giAvesMainAmp)
          schedulek("_Aves_osc", (.47 * iDurRand), (.08 * iDurRand), SchannelName, (2300 * iFreqScale), \
                      (1600 * iFreqScale), .15, iBunting4, iBuntingAmp2)
          schedulek("_Aves_osc", (.63 * iDurRand), (.1 * iDurRand), SchannelName, (4000 * iFreqScale), \
                      (1000 * iFreqScale), .25, iBuntingUp, giAvesTap)
          schedulek("_Aves_osc", (.75 * iDurRand), (.12 * iDurRand), SchannelName, (2300 * iFreqScale), \
                      (1700 * iFreqScale), .2, iBunting5, giAvesMainAmp)
          schedulek("_Aves_osc", (.91 * iDurRand), (.15 * iDurRand), SchannelName, (3800 * iFreqScale), \
                      (2200 * iFreqScale), .3, iBunting6, iBuntingAmp3)
          schedulek("_Aves_osc", (1.13 * iDurRand), (.1 * iDurRand), SchannelName, (2300 * iFreqScale), \
                      (1600 * iFreqScale), .15, iBunting7, giAvesMainAmp)
          schedulek("_Aves_osc", (1.25 * iDurRand), (.02 * iDurRand), SchannelName, (3200 * iFreqScale), \
                      (1000 * iFreqScale), .1, iBuntingDown, giAvesMainAmp)
          schedulek("_Aves_osc", (1.28 * iDurRand), (.02 * iDurRand), SchannelName, (3200 * iFreqScale), \
                      (1000 * iFreqScale), .1, iBuntingDown, giAvesMainAmp)
          schedulek("_Aves_osc", (1.31 * iDurRand), (.02 * iDurRand), SchannelName, (3200 * iFreqScale), \
                      (1000 * iFreqScale), .1, iBuntingDown, giAvesMainAmp)
          schedulek("_Aves_osc", (1.35 * iDurRand), (.03 * iDurRand), SchannelName, (4000 * iFreqScale), \
                      (2000 * iFreqScale), .12, iBunting8, iBuntingAmp4)
          schedulek("_Aves_osc", (1.42 * iDurRand), (.1 * iDurRand), SchannelName, (2300 * iFreqScale), \
                      (1700 * iFreqScale), .2, iBunting9, iBuntingAmp5)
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
aBird     m_aves_painted_bunting iAge
aL, aR    pan2      aBird * iamp, .3 + rnd31(.2, 0) + .2
          outs      aL*3.2, aR*3.2
          endin
</CsInstruments>
<CsScore>
i 1 0    1.66 440 1
i 1 2.26 1.66 440 1
i 1 4.52 1.66 587 .7  ; a young one answers
e
</CsScore>
</CsoundSynthesizer>
