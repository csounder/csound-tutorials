<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jean-bird-louisiana-waterthrush.csd: Louisiana Waterthrush
; Jeanette C. From The Csound Catalog: Jeanette C. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Louisiana waterthrush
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

; Louisiana waterthrush (Parkesia motacilla)
; https://en.wikipedia.org/wiki/Louisiana_waterthrush
; Habitat: near streams
; iAge - simple age/size parameter between 0 and 1, where 0 is young/small
; (default: 1)
; kTrig - Optional trigger for the bird call, if omitted the call will be
; triggered once
          opcode    m_aves_louisiana_waterthrush, a, pJ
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
iWaterthrush1 =         ftgenonce(0, 0, -1000, 7, .8, 350, .4, 100, .9, 50, 1, 250, 1, 250, .1)
iWaterthrush2 =         ftgenonce(0, 0, -1000, 7, 1, 400, 0, 200, .1, 400, .8)
iWaterthrush3 =         ftgenonce(0, 0, -1000, 7, 1, 950, 0, 50, 0)
iWaterthrushDamp =         ftgenonce(0, 0, -1000, 7, 0, 900, 1, 100, 0)
iWaterthrushAmp =         ftgenonce(0, 0, -1000, 7, 0, 350, 1, 150, .2, 400, 1, 100, 0)

; Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_louisiana_waterthrush-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

; Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_osc", 0, (.17 * iDurRand), SchannelName, (4100 * iFreqScale), (2000 * iFreqScale), .2, iWaterthrush1, iWaterthrushAmp)
          schedulek("_Aves_osc", (.32 * iDurRand), (.18 * iDurRand), SchannelName, (4050 * iFreqScale), \
                      (2050 * iFreqScale), .3, iWaterthrush1, iWaterthrushAmp)
          schedulek("_Aves_osc", (.64 * iDurRand), (.2 * iDurRand), SchannelName, (4000 * iFreqScale), \
                      (1900 * iFreqScale), .25, iWaterthrush1, iWaterthrushAmp)
          schedulek("_Aves_osc", (.9 * iDurRand), (.2 * iDurRand), SchannelName, (3900 * iFreqScale), \
                      (2000 * iFreqScale), .3, iWaterthrush2, giAvesTap)
          schedulek("_Aves_osc", (1.25 * iDurRand), (.12 * iDurRand), SchannelName, (3000 * iFreqScale), \
                      (3000 * iFreqScale), .25, iWaterthrush3, iWaterthrushDamp)
          schedulek("_Aves_osc", (1.4 * iDurRand), (.1 * iDurRand), SchannelName, (2700 * iFreqScale), \
                      (1500 * iFreqScale), .2, giAvesRampUp, iWaterthrushDamp)
          schedulek("_Aves_osc", (1.58 * iDurRand), (.02 * iDurRand), SchannelName, (5200 * iFreqScale), \
                      (1000 * iFreqScale), .1, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_osc", (1.65 * iDurRand), (.02 * iDurRand), SchannelName, (5200 * iFreqScale), \
                      (1000 * iFreqScale), .1,  giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_osc", (1.7 * iDurRand), (.035 * iDurRand), SchannelName, (3200 * iFreqScale), \
                      (1000 * iFreqScale), .1, giAvesRampUp, iWaterthrushDamp)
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
aBird     m_aves_louisiana_waterthrush iAge
aL, aR    pan2      aBird * iamp, .3 + rnd31(.2, 0) + .2
          outs      aL*3.3, aR*3.3
          endin
</CsInstruments>
<CsScore>
i 1 0    1.89 440 1
i 1 2.49 1.89 440 1
i 1 4.98 1.89 587 .7  ; a young one answers
e
</CsScore>
</CsoundSynthesizer>
