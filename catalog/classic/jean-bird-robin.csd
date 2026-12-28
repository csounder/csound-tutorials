<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jean-bird-robin.csd: American Robin
; Jeanette C. From The Csound Catalog: Jeanette C. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; American robin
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

; (American) Robin (Turdus migratorius)
; https://en.wikipedia.org/wiki/American_robin
; Habitat: woodland, more open farmland, urban areas
; iAge - simple age/size parameter between 0 and 1, where 0 is young/small
; (default: 1)
; kTrig - Optional trigger for the bird call, if omitted the call will be
; triggered once
          opcode    m_aves_robin, a, pJ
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
iRobin1   =         ftgenonce(0, 0, -1000, 7, 0, 120, .7, 180, 0, 500, 1, 200, .5)
iRobin2   =         ftgenonce(0, 0, -1000, 7, .1, 80, .7, 220, 0, 50, 1, 50, .3, 600, .3)
iRobin3   =         ftgenonce(0, 0, -1000, 7, 0, 100, 1, 100, .7, 150, .7, 300, .3, 50, .5, 100, 0, 100, .2, 100, 0)
iRobin4   =         ftgenonce(0, 0, -1000, 7, .2, 250, 1, 350, .7, 300, 0, 100, .1)
iRobin5   =         giAvesRampDown
iRobin6   =         ftgenonce(0, 0, -1000, 7, .5, 100, 0, 100, .1, 100, 0, 100, 1, 100, 0, 100, 1, 100, .5, 300, .2)

; Create partial harmonic amp ftables
iRobinHarm =         ftgenonce(0, 0, 2, 2, 1, .1)

; Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_robin-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

; Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_oscbank", 0, (.06 * iDurRand), SchannelName, (2000 * iFreqScale), (800 * iFreqScale), .15, \
                      iRobin1, giAvesMainAmp, iRobinHarm)
          schedulek("_Aves_oscbank", (.11 * iDurRand), (.1 * iDurRand), SchannelName, (2000 * iFreqScale), \
                      (900 * iFreqScale), .15, iRobin2, giAvesMainAmp, iRobinHarm)
          schedulek("_Aves_oscbank", (.59 * iDurRand), (.24 * iDurRand), SchannelName, (2000 * iFreqScale), \
                      (2000 * iFreqScale), .25, iRobin3, giAvesMainAmp, iRobinHarm)
          schedulek("_Aves_oscbank", (1.18 * iDurRand), (.13 * iDurRand), SchannelName, (1900 * iFreqScale), \
                      (1600 * iFreqScale), .2, iRobin4, giAvesMainAmp, iRobinHarm)
          schedulek("_Aves_oscbank", (1.35 * iDurRand), (.11 * iDurRand), SchannelName, (2200 * iFreqScale), \
                      (1200 * iFreqScale), .25, iRobin5, giAvesMainAmp, iRobinHarm)
          schedulek("_Aves_oscbank", (1.86 * iDurRand), (.21 * iDurRand), SchannelName, (1950 * iFreqScale), \
                      (2000 * iFreqScale), .15, iRobin6, giAvesMainAmp, iRobinHarm)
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
aBird     m_aves_robin iAge
aL, aR    pan2      aBird * iamp, .3 + rnd31(.2, 0) + .2
          outs      aL*4.2, aR*4.2
          endin
</CsInstruments>
<CsScore>
i 1 0    2.24 440 1
i 1 2.84 2.24 440 1
i 1 5.68 2.24 587 .7  ; a young one answers
e
</CsScore>
</CsoundSynthesizer>
