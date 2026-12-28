<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jean-bird-bairds-sparrow.csd: Baird's Sparrow
; Jeanette C. From The Csound Catalog: Jeanette C. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Baird's sparrow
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

; Baird's sparrow (Centronyx bairdii)
; https://en.m.wikipedia.org/wiki/Baird%27s_sparrow
; Habitat: grassland, prairie
; iAge - simple age/size parameter between 0 and 1, where 0 is young/small
; (default: 1)
; kTrig - Optional trigger for the bird call, if omitted the call will be
; triggered once
          opcode    m_aves_bairds_sparrow, a, pJ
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
iSparrowEnd =         ftgenonce(0, 0, -1000, 7, 0, 250, 1, 250, 0, 250, 1, 250, 0)
iSparrowStart =         ftgenonce(0, 0, -1000, 7, .5, 50, 1, 50, 0, 50, 1, 50, 0, 50, 1, 50, 0, 50, 1, 50, 0, 50, 1, \
                      50, 0, 50, 1, 50, 0, 50, 1, 50, 0, 50, 1, 50, 0, 50, 1, 50, 0, 50, 1, 50, 0)

; Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_bairds_sparrow-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

; Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_osc", 0, (.09 * iDurRand), SchannelName, (6500 * iFreqScale), (1500 * iFreqScale), .2, iSparrowStart, giAvesMainAmp)
          schedulek("_Aves_osc", (.22 * iDurRand), (.01 * iDurRand), SchannelName, (5900 * iFreqScale), \
                      (100 * iFreqScale), .2, iSparrowEnd, giAvesMainAmp)
          schedulek("_Aves_osc", (.25 * iDurRand), (.09 * iDurRand), SchannelName, (6000 * iFreqScale), \
                      (1000 * iFreqScale), .2, iSparrowStart, giAvesMainAmp)
          schedulek("_Aves_osc", (.45 * iDurRand), (.01 * iDurRand), SchannelName, (4200 * iFreqScale), \
                      (100 * iFreqScale), .2, iSparrowEnd, giAvesMainAmp)
          schedulek("_Aves_osc", (.5 * iDurRand), (.08 * iDurRand), SchannelName, (4200 * iFreqScale), \
                      (600 * iFreqScale), .2, iSparrowStart, giAvesMainAmp)
          schedulek("_Aves_osc", (.59 * iDurRand), (.01 * iDurRand), SchannelName, (4400 * iFreqScale), \
                      (100 * iFreqScale), .2, iSparrowEnd, giAvesMainAmp)
          schedulek("_Aves_osc", (.6 * iDurRand), (.01 * iDurRand), SchannelName, (4400 * iFreqScale), \
                      (100 * iFreqScale), .2, iSparrowEnd, giAvesMainAmp)
          schedulek("_Aves_osc", (.68 * iDurRand), (.07 * iDurRand), SchannelName, (5400 * iFreqScale), \
                      (700 * iFreqScale), .2, iSparrowStart, giAvesMainAmp)

kIndex    =         0
          while (kIndex <15) do
          schedulek("_Aves_osc", ((.75 + .08 * kIndex) * iDurRand), (.01 * iDurRand), SchannelName, \
                      (4200 * iFreqScale), (100 * iFreqScale), (.2 - .01 * kIndex), iSparrowEnd, giAvesMainAmp)
          schedulek("_Aves_osc", ((.79 + .08 * kIndex) * iDurRand), (.01 * iDurRand), SchannelName, \
                      (4400 * iFreqScale), (100 * iFreqScale), (.2 - .01 * kIndex), iSparrowEnd, giAvesMainAmp)
kIndex    +=        1
          od

          schedulek("_Aves_osc", (1.97 * iDurRand), (.01 * iDurRand), SchannelName, (4200 * iFreqScale), \
                      (100 * iFreqScale), .05, iSparrowEnd, giAvesMainAmp)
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
aBird     m_aves_bairds_sparrow iAge
aL, aR    pan2      aBird * iamp, .3 + rnd31(.2, 0) + .2
          outs      aL*4.9, aR*4.9
          endin
</CsInstruments>
<CsScore>
i 1 0    2.13 440 1
i 1 2.73 2.13 440 1
i 1 5.46 2.13 587 .7  ; a young one answers
e
</CsScore>
</CsoundSynthesizer>
