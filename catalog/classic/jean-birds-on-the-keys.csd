<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jean-birds-on-the-keys.csd: A Bird on Every Key
; Jeanette C. From The Csound Catalog: Jeanette C. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; The bird calls are from the Aves collection, version 1.0, by Jeanette C.,
; after bird.clm and bird.scm by Bill Schottstaedt (CCRMA, Stanford).
; The keyboard was made for this library.

          seed      0

gaL       init      0
gaR       init      0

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

; Bobwhite (Colinus virginianus - or other subspecies)
; https://en.wikipedia.org/wiki/Colinus
; Habitat: grassland, open woodland, roadsides, wood edges
; iAge - simple age/size parameter between 0 and 1, where 0 is young/small
; (default: 1)
; kTrig - Optional trigger for the bird call, if omitted the call will be
; triggered once
          opcode    m_aves_bobwhite, a, pJ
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
iBobwhiteUp1 =         ftgenonce(0, 0, -1000, 7, 0, 400, 1, 600, 1)
iBobwhiteUp2 =         ftgenonce(0, 0, -1000, 7, 0, 650, .5, 350, 1)

; Create partial harmonic amp ftables
iBobwhiteHarm =         ftgenonce(0, 0, 2, 2, 1, .02)

; Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_bobwhite-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

; Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_oscbank", 0, (.2 * iDurRand), SchannelName, (1800 * iFreqScale), (200 * iFreqScale), .1, \
                      iBobwhiteUp1, giAvesMainAmp, iBobwhiteHarm)
          schedulek("_Aves_oscbank", (.6 * iDurRand), (.2 * iDurRand), SchannelName, (1800 * iFreqScale), \
                      (1200 * iFreqScale), .2, iBobwhiteUp2, giAvesMainAmp, iBobwhiteHarm)
          endif

; Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      (aOut)
kPlay     =         0
          endop

; Cedar waxwing (Bombycilla cedrorum)
; https://en.wikipedia.org/wiki/Cedar_waxwing
; Habitat: edge of woods, open forest
; iAge - simple age/size parameter between 0 and 1, where 0 is young/small
; (default: 1)
; kTrig - Optional trigger for the bird call, if omitted the call will be
; triggered once
          opcode    m_aves_cedar_waxwing, a, pJ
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
iCedar1   =         ftgenonce(0, 0, -1000, 7, 0, 250, .7, 450, 1, 200, 1, 100, .2)
iCedarAmp =         ftgenonce(0, 0, -1000, 7, 0, 200, 1, 200, 1, 600, 0)

; Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_cedar_waxwing-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

; Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_osc", 0, (.5 * iDurRand), SchannelName, (6000 * iFreqScale), (800 * iFreqScale), .2, iCedar1, iCedarAmp)
          endif

; Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      (aOut)
kPlay     =         0
          endop

; Western meadowlark (Sturnella neglecta)
; https://en.wikipedia.org/wiki/Western_meadowlark
; Habitat: grasslands, prairies, pastures, abandoned fields
; iAge - simple age/size parameter between 0 and 1, where 0 is young/small
; (default: 1)
; kTrig - Optional trigger for the bird call, if omitted the call will be
; triggered once
          opcode    m_aves_meadowlark, a, pJ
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
iMeadowlarkDown =         ftgenonce(0, 0, -1000, 7, 1, 400, .4, 600, 0)
iMeadowlarkLine =         ftgenonce(0, 0, 2, 2, 0, 0)

; Create partial harmonic amp ftables
iMeadowlarkHarm =         ftgenonce(0, 0, 2, 2, 1, .04)

; Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_meadowlark-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

; Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_oscbank", 0, (.1 * iDurRand), SchannelName, (2010 * iFreqScale), (0 * iFreqScale), .1, \
                      iMeadowlarkLine, giAvesMainAmp, iMeadowlarkHarm)
          schedulek("_Aves_oscbank", (.3 * iDurRand), (.15 * iDurRand), SchannelName, (3000 * iFreqScale), \
                      (100 * iFreqScale), .11, iMeadowlarkDown, giAvesMainAmp, iMeadowlarkHarm)
          schedulek("_Aves_oscbank", (.5 * iDurRand), (.25 * iDurRand), SchannelName, (2000 * iFreqScale), \
                      (150 * iFreqScale), .2, iMeadowlarkDown, giAvesMainAmp, iMeadowlarkHarm)
          schedulek("_Aves_oscbank", (.85 * iDurRand), (.15 * iDurRand), SchannelName, (3010 * iFreqScale), \
                      (250 * iFreqScale), .11, iMeadowlarkDown, giAvesMainAmp, iMeadowlarkHarm)
          schedulek("_Aves_oscbank", (1.05 * iDurRand), (.1 * iDurRand), SchannelName, (2200 * iFreqScale), \
                      (150 * iFreqScale), .11, iMeadowlarkDown, giAvesMainAmp, iMeadowlarkHarm)
          schedulek("_Aves_oscbank", (1.2 * iDurRand), (.1 * iDurRand), SchannelName, (3200 * iFreqScale), \
                      (1400 * iFreqScale), .11, giAvesRampDown, giAvesMainAmp, iMeadowlarkHarm)
          schedulek("_Aves_oscbank", (1.4 * iDurRand), (.05 * iDurRand), SchannelName, (2000 * iFreqScale), \
                      (200 * iFreqScale), .11, giAvesRampDown, giAvesMainAmp, iMeadowlarkHarm)
          schedulek("_Aves_oscbank", (1.5 * iDurRand), (.1 * iDurRand), SchannelName, (1600 * iFreqScale), \
                      (0 * iFreqScale), .11, giAvesRampDown, giAvesMainAmp, iMeadowlarkHarm)
          endif

; Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      (aOut)
kPlay     =         0
          endop

; Eastern bluebird (Sialia sialis)
; https://en.wikipedia.org/wiki/Eastern_bluebird
; Habitat: open country near trees, sparse ground cover
; iAge - simple age/size parameter between 0 and 1, where 0 is young/small
; (default: 1)
; kTrig - Optional trigger for the bird call, if omitted the call will be
; triggered once
          opcode    m_aves_eastern_bluebird, a, pJ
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
iBluebird1 =         ftgenonce(0, 0, -1000, 7, .6, 100, 1, 100, 0, 50, 1, 50, 0, 50, 1, 50, 0, 50, 1, 50, 0, 250, 1, 250, 0)
iBluebird2 =         ftgenonce(0, 0, -1000, 7, 0, 500, 1, 500, 0)
iBluebird3 =         ftgenonce(0, 0, -1000, 7, .5, 100, 1, 100, 0, 150, 1, 150, 0, 150, 1, 150, 0, 150, 1, 50, .5)

; Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_eastern_bluebird-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

; Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_osc", 0, (.02 * iDurRand), SchannelName, (2000 * iFreqScale), (1600 * iFreqScale), .1, giAvesRampUp, giAvesAmp)
          schedulek("_Aves_osc", (.05 * iDurRand), (.02 * iDurRand), SchannelName, (2000 * iFreqScale), \
                      (1600 * iFreqScale), .1, giAvesRampUp, giAvesAmp)
          schedulek("_Aves_osc", (.11 * iDurRand), (.02 * iDurRand), SchannelName, (2000 * iFreqScale), \
                      (1600 * iFreqScale), .1, giAvesRampUp, giAvesAmp)
          schedulek("_Aves_osc", (.25 * iDurRand), (.13 * iDurRand), SchannelName, (2000 * iFreqScale), \
                      (1400 * iFreqScale), .2, giAvesRampDown, giAvesAmp)
          schedulek("_Aves_osc", (.45 * iDurRand), (.24 * iDurRand), SchannelName, (2000 * iFreqScale), \
                      (800 * iFreqScale), .2, iBluebird1, giAvesAmp)
          schedulek("_Aves_osc", (.93 * iDurRand), (.03 * iDurRand), SchannelName, (2200 * iFreqScale), \
                      (400 * iFreqScale), .1, giAvesRampUp, giAvesAmp)
          schedulek("_Aves_osc", (.97 * iDurRand), (.1 * iDurRand), SchannelName, (1950 * iFreqScale), \
                      (100 * iFreqScale), .15, iBluebird2, giAvesAmp)
          schedulek("_Aves_osc", (1.21 * iDurRand), (.15 * iDurRand), SchannelName, (2000 * iFreqScale), \
                      (600 * iFreqScale), .2, iBluebird3, giAvesAmp)
          endif

; Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      (aOut)
kPlay     =         0
          endop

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

; Chuck-will's-widow (Antrostomus carolinensis)
; https://en.wikipedia.org/wiki/Chuck-will%27s-widow
; Habitat: near swamps, rocky uplands and pine woods
; iAge - simple age/size parameter between 0 and 1, where 0 is young/small
; (default: 1)
; kTrig - Optional trigger for the bird call, if omitted the call will be
; triggered once
          opcode    m_aves_wills_widow, a, pJ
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
iWidow1   =         ftgenonce(0, 0, -1000, 7, 0, 100, .1, 150, 1, 250, .3, 300, .7, 200, 0)
iWidow2   =         ftgenonce(0, 0, -1000, 7, .2, 300, 1, 200, .3, 100, .7, 300, .1, 100, 0)

; Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_wills_widow-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

; Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_osc", 0, (.03 * iDurRand), SchannelName, (1000 * iFreqScale), (800 * iFreqScale), .1, giAvesRampDown, giAvesAmp)
          schedulek("_Aves_osc", (.27 * iDurRand), (.2 * iDurRand), SchannelName, (1000 * iFreqScale), (1000 * iFreqScale), .2, iWidow1, giAvesAmp)
          schedulek("_Aves_osc", (.51 * iDurRand), (.29 * iDurRand), SchannelName, (900 * iFreqScale), (1100 * iFreqScale), .2, iWidow2, giAvesAmp)
          endif

; Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      (aOut)
kPlay     =         0
          endop

; Indigo bunting (Passerina cyanea)
; https://en.wikipedia.org/wiki/Indigo_bunting
; Habitat: brushy forest edges, open deciduous woods, farmland
; iAge - simple age/size parameter between 0 and 1, where 0 is young/small
; (default: 1)
; kTrig - Optional trigger for the bird call, if omitted the call will be
; triggered once
          opcode    m_aves_indigo_bunting, a, pJ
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
iBuntingV =         ftgenonce(0, 0, -1000, 7, 0, 500, 1, 500, 0)
iBuntingY =         ftgenonce(0, 0, -1000, 7, 1, 500, 0, 500, .9)
iBuntingN =         ftgenonce(0, 0, -1000, 7, .8, 300, 1, 400, .2, 300, 0)
iBuntingZ =         ftgenonce(0, 0, -1000, 7, 1, 100, .5, 150, .9, 750, 0)

; Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_indigo_bunting-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

; Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_osc", 0, (.08 * iDurRand), SchannelName, (3000 * iFreqScale), (700 * iFreqScale), .25, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_osc", (.12 * iDurRand), (.02 * iDurRand), SchannelName, (6200 * iFreqScale), \
                      (1000 * iFreqScale), .05, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_osc", (.15 * iDurRand), (.15 * iDurRand), SchannelName, (3500 * iFreqScale), \
                      (2300 * iFreqScale), .1, iBuntingV, giAvesMainAmp)
          schedulek("_Aves_osc", (.34 * iDurRand), (.02 * iDurRand), SchannelName, (6200 * iFreqScale), \
                      (1800 * iFreqScale), .05, iBuntingZ, giAvesMainAmp)
          schedulek("_Aves_osc", (.4 * iDurRand), (.15 * iDurRand), SchannelName, (3400 * iFreqScale), \
                      (2300 * iFreqScale), .1, iBuntingV, giAvesMainAmp)
          schedulek("_Aves_osc", (.6 * iDurRand), (.1 * iDurRand), SchannelName, (3400 * iFreqScale), \
                      (800 * iFreqScale), .2, iBuntingV, giAvesMainAmp)
          schedulek("_Aves_osc", (.73 * iDurRand), (.03 * iDurRand), SchannelName, (4100 * iFreqScale), \
                      (2000 * iFreqScale), .05, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_osc", (.85 * iDurRand), (.08 * iDurRand), SchannelName, (3400 * iFreqScale), \
                      (800 * iFreqScale), .2, iBuntingV, giAvesMainAmp)
          schedulek("_Aves_osc", (1 * iDurRand), (.03 * iDurRand), SchannelName, (4100 * iFreqScale), \
                      (2000 * iFreqScale), .05, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_osc", (1.1 * iDurRand), (.08 * iDurRand), SchannelName, (3700 * iFreqScale), \
                      (300 * iFreqScale), .1, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_osc", (1.2 * iDurRand), (.1 * iDurRand), SchannelName, (4100 * iFreqScale), \
                      (2200 * iFreqScale), .15, iBuntingY, giAvesMainAmp)
          schedulek("_Aves_osc", (1.32 * iDurRand), (.05 * iDurRand), SchannelName, (3700 * iFreqScale), \
                      (300 * iFreqScale), .1, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_osc", (1.41 * iDurRand), (.1 * iDurRand), SchannelName, (4100 * iFreqScale), \
                      (2200 * iFreqScale), .15, iBuntingY, giAvesMainAmp)
          schedulek("_Aves_osc", (1.54 * iDurRand), (.07 * iDurRand), SchannelName, (5200 * iFreqScale), \
                      (1800 * iFreqScale), .2, iBuntingN, giAvesMainAmp)
          schedulek("_Aves_osc", (1.65 * iDurRand), (.08 * iDurRand), SchannelName, (3000 * iFreqScale), \
                      (1500 * iFreqScale), .15, giAvesRampUp, giAvesMainAmp)
          schedulek("_Aves_osc", (1.8 * iDurRand), (.07 * iDurRand), SchannelName, (5200 * iFreqScale), \
                      (1800 * iFreqScale), .2, iBuntingN, giAvesMainAmp)
          schedulek("_Aves_osc", (1.93 * iDurRand), (.08 * iDurRand), SchannelName, (3000 * iFreqScale), \
                      (1500 * iFreqScale), .15, giAvesRampUp, giAvesMainAmp)
          schedulek("_Aves_osc", (2.03 * iDurRand), (.07 * iDurRand), SchannelName, (5200 * iFreqScale), \
                      (1800 * iFreqScale), .1, iBuntingN, giAvesMainAmp)
          schedulek("_Aves_osc", (2.11 * iDurRand), (.08 * iDurRand), SchannelName, (3000 * iFreqScale), \
                      (1500 * iFreqScale), .1, giAvesRampUp, giAvesMainAmp)
          endif

; Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      (aOut)
kPlay     =         0
          endop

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

; Black-throated sparrow (Amphispiza bilineata)
; https://en.wikipedia.org/wiki/Black-throated_sparrow
; Habitat: arid desert hillsides, scrubland
; iAge - simple age/size parameter between 0 and 1, where 0 is young/small
; (default: 1)
; kTrig - Optional trigger for the bird call, if omitted the call will be
; triggered once
          opcode    m_aves_black_throated_sparrow, a, pJ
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
iBlack1   =         ftgenonce(0, 0, -1000, 7, 0, 30, .7, 30, 0, 30, .75, 30, 0, 30, .8, 30, .05, 30, .85, 30, .1, 30, \
                      .9, 30, .1, 30, 1, 30, .1, 30, 1, 30, .1, 30, 1, 30, .1, 30, 1, 30, .1, 30, 1, 30, .1, 30, 1, \
                      30, .1, 30, 1, 30, .1, 30, 1, 30, .1, 30, 1, 30, .1, 30, 1, 30, 0, 30, .95, 30, 0, 40, .9)
iBlack2   =         ftgenonce(0, 0, -1000, 7, 0, 500, 1, 500, .2)
iBlackAmp1 =         ftgenonce(0, 0, -1000, 7, 0, 50, 1, 950, 0)
iBlackAmp2 =         ftgenonce(0, 0, -1000, 7, 0, 750, 1, 250, 0)

; Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_black_throated_sparrow-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

; Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_osc", 0, (.02 * iDurRand), SchannelName, (2200 * iFreqScale), (1000 * iFreqScale), .1, giAvesRampDown, giAvesAmp)
          schedulek("_Aves_osc", (.03 * iDurRand), (.01 * iDurRand), SchannelName, (3000 * iFreqScale), \
                      (200 * iFreqScale), .05, giAvesRampUp, giAvesAmp)
          schedulek("_Aves_osc", (.16 * iDurRand), (.02 * iDurRand), SchannelName, (5800 * iFreqScale), \
                      (500 * iFreqScale), .05, giAvesRampUp, giAvesAmp)
          schedulek("_Aves_osc", (.2 * iDurRand), (.02 * iDurRand), SchannelName, (4000 * iFreqScale), \
                      (200 * iFreqScale), .05, giAvesRampUp, giAvesAmp)
          schedulek("_Aves_osc", (.24 * iDurRand), (.1 * iDurRand), SchannelName, (2100 * iFreqScale), \
                      (1600 * iFreqScale), .15, giAvesRampDown, iBlackAmp2)
          schedulek("_Aves_osc", (.35 * iDurRand), (.05 * iDurRand), SchannelName, (5700 * iFreqScale), \
                      (400 * iFreqScale), .25, giAvesRampUp, giAvesAmp)
          schedulek("_Aves_osc", (.45 * iDurRand), (.25 * iDurRand), SchannelName, (2000 * iFreqScale), (900 * iFreqScale), .2, iBlack1, giAvesAmp)
          schedulek("_Aves_osc", (.72 * iDurRand), (.05 * iDurRand), SchannelName, (5600 * iFreqScale), (400 * iFreqScale), .15, iBlack2, giAvesAmp)
          schedulek("_Aves_osc", (.8 * iDurRand), (.04 * iDurRand), SchannelName, (3900 * iFreqScale), \
                      (1100 * iFreqScale), .15, giAvesRampUp, giAvesAmp)
          schedulek("_Aves_osc", (.86 * iDurRand), (.01 * iDurRand), SchannelName, (1900 * iFreqScale), \
                      (100 * iFreqScale), .1, giAvesRampUp, iBlackAmp1)

kIndex    =         0
          while (kIndex <5) do
          schedulek("_Aves_osc", ((.89 + .9 * kIndex) * iDurRand), (.01 * iDurRand), SchannelName, \
                      (3600 * iFreqScale), (300 * iFreqScale), .1, giAvesRampUp, iBlackAmp1)
          schedulek("_Aves_osc", ((.91 + .9 * kIndex) * iDurRand), (.03 * iDurRand), SchannelName, \
                      (3900 * iFreqScale), (1000 * iFreqScale), .15, giAvesRampUp, iBlackAmp1)
          schedulek("_Aves_osc", ((.94 + .9 * kIndex) * iDurRand), (.02 * iDurRand), SchannelName, \
                      (5000 * iFreqScale), (100 * iFreqScale), .2, giAvesRampUp, iBlackAmp1)
          schedulek("_Aves_osc", ((.96 + .9 * kIndex) * iDurRand), (.01 * iDurRand), SchannelName, \
                      (1900 * iFreqScale), (100 * iFreqScale), .1, giAvesRampUp, iBlackAmp1)
kIndex    +=        1
          od

          schedulek("_Aves_osc", (1.36 * iDurRand), (.03 * iDurRand), SchannelName, (3800 * iFreqScale), \
                      (300 * iFreqScale), .1, giAvesRampUp, giAvesAmp)
          endif

; Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      (aOut)
kPlay     =         0
          endop

; Orchard oriole (Icterus spurius)
; https://en.wikipedia.org/wiki/Orchard_oriole
; Habitat: semi-open land with deciduous trees
; iAge - simple age/size parameter between 0 and 1, where 0 is young/small
; (default: 1)
; kTrig - Optional trigger for the bird call, if omitted the call will be
; triggered once
          opcode    m_aves_orchard_oriole, a, pJ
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
iOrioleUpDownA =         ftgenonce(0, 0, -1000, 7, 0, 600, 1, 400, .6)
iOrioleUpDownB =         ftgenonce(0, 0, -1000, 7, .5, 300, 1, 700, 0)
iOrioleEnv1 =         ftgenonce(0, 0, -1000, 7, .9, 150, 1, 250, .3, 200, .6, 250, 0, 150, 0)
iOrioleEnv2 =         ftgenonce(0, 0, -1000, 7, .3, 250, 0, 750, 1)
iOrioleMid =         ftgenonce(0, 0, -1000, 7, 1, 50, .5, 50, 1, 150, 0, 600, .5, 150, 0)
iOrioleAmp =         ftgenonce(0, 0, -1000, 7, 0, 100, 1, 900, 0)

; Create harmonic spectra
iOrioleHarm1 =         ftgenonce(0, 0, 4, 2, 1, .02, .05, 0)
iOrioleHarm2 =         ftgenonce(0, 0, 2, 2, 1, .05)
iOrioleHarm3 =         ftgenonce(0, 0, 2, 2, 1, .04)

; Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_orchard_oriole-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

; Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_osc", 0, (.03 * iDurRand), SchannelName, (3700 * iFreqScale), (100 * iFreqScale), .05, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_osc", (.03 * iDurRand), (.05 * iDurRand), SchannelName, (2500 * iFreqScale), \
                      (1000 * iFreqScale), .1, giAvesRampUp, giAvesMainAmp)
          schedulek("_Aves_oscbank", (.12 * iDurRand), (.1 * iDurRand), SchannelName, (2000 * iFreqScale), \
                      (800 * iFreqScale), .2, iOrioleUpDownA, giAvesMainAmp, iOrioleHarm1)
          schedulek("_Aves_osc", (.27 * iDurRand), (.03 * iDurRand), SchannelName, (3900 * iFreqScale), \
                      (1200 * iFreqScale), .1, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_oscbank", (.32 * iDurRand), (.21 * iDurRand), SchannelName, (2000 * iFreqScale), \
                      (1200 * iFreqScale), .15, iOrioleEnv1, giAvesMainAmp, iOrioleHarm2)
          schedulek("_Aves_osc", (.62 * iDurRand), (.05 * iDurRand), SchannelName, (4200 * iFreqScale), \
                      (1000 * iFreqScale), .1, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_oscbank", (.72 * iDurRand), (.1 * iDurRand), SchannelName, (2000 * iFreqScale), \
                      (1000 * iFreqScale), .25, iOrioleMid, giAvesMainAmp, iOrioleHarm2)
          schedulek("_Aves_oscbank", (.92 * iDurRand), (.1 * iDurRand), SchannelName, (2000 * iFreqScale), \
                      (1000 * iFreqScale), .25, iOrioleMid, giAvesMainAmp, iOrioleHarm2)
          schedulek("_Aves_osc", (1.1 * iDurRand), (.1 * iDurRand), SchannelName, (2300 * iFreqScale), \
                      (3200 * iFreqScale), .1, iOrioleUpDownB, iOrioleAmp)
          schedulek("_Aves_osc", (1.27 * iDurRand), (.03 * iDurRand), SchannelName, (1800 * iFreqScale), \
                      (300 * iFreqScale), .05, giAvesRampUp, giAvesMainAmp)
          schedulek("_Aves_osc", (1.32 * iDurRand), (.03 * iDurRand), SchannelName, (2200 * iFreqScale), \
                      (100 * iFreqScale), .04, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_osc", (1.42 * iDurRand), (.07 * iDurRand), SchannelName, (2500 * iFreqScale), \
                      (2200 * iFreqScale), .15, iOrioleUpDownB, iOrioleAmp)
          schedulek("_Aves_oscbank", (1.54 * iDurRand), (.2 * iDurRand), SchannelName, (2400 * iFreqScale), \
                      (1200 * iFreqScale), .25, iOrioleEnv2, giAvesMainAmp, iOrioleHarm2)
          schedulek("_Aves_osc", (1.82 * iDurRand), (.02 * iDurRand), SchannelName, (2200 * iFreqScale), \
                      (3000 * iFreqScale), .04, giAvesRampUp, giAvesMainAmp)
          schedulek("_Aves_osc", (1.9 * iDurRand), (.02 * iDurRand), SchannelName, (2200 * iFreqScale), \
                      (3000 * iFreqScale), .04, giAvesRampUp, giAvesMainAmp)
          schedulek("_Aves_oscbank", (2.02 * iDurRand), (.17 * iDurRand), SchannelName, (2000 * iFreqScale), \
                      (1000 * iFreqScale), .2, iOrioleUpDownA, iOrioleAmp, iOrioleHarm3)
          endif

; Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      (aOut)
kPlay     =         0
          endop

; Kentucky warbler (Geothlypis formosa)
; https://en.wikipedia.org/wiki/Kentucky_warbler
; Habitat: Deciduous forest
; iAge - simple age/size parameter between 0 and 1, where 0 is young/small
; (default: 1)
; kTrig - Optional trigger for the bird call, if omitted the call will be
; triggered once
          opcode    m_aves_kentucky_warbler, a, pJ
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
iKentuckyStart =         ftgenonce(0, 0, -1000, 7, .3, 500, 1, 500, 0)
iKentuckyDown =         ftgenonce(0, 0, -1000, 7, .9, 100, 1, 900, 0)
iKentuckyTrill =         ftgenonce(0, 0, -1000, 7, 1, 250, 0, 250, 0, 250, 1, 250, 0)

; Create partial harmonic amp ftables
iKentuckyHarm0 =         ftgenonce(0, 0, 2, 2, 1, .03)
iKentuckyHarm1 =         ftgenonce(0, 0, 2, 2, 1, .01)
iKentuckyHarm2 =         ftgenonce(0, 0, 2, 2, 1, .1)

; Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_kentucky_warbler-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

; Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_oscbank", 0, (.02 * iDurRand), SchannelName, (3800 * iFreqScale), (200 * iFreqScale), .05, \
                      iKentuckyStart, giAvesMainAmp, iKentuckyHarm0)
          schedulek("_Aves_oscbank", (.05 * iDurRand), (.03 * iDurRand), SchannelName, (4300 * iFreqScale), \
                      (200 * iFreqScale), .15,giAvesRampUp, giAvesMainAmp, iKentuckyHarm2)
          schedulek("_Aves_oscbank", (.08 * iDurRand), (.02 * iDurRand), SchannelName, (3200 * iFreqScale), \
                      (100 * iFreqScale), .1, iKentuckyDown, giAvesMainAmp, iKentuckyHarm2)

kIndex    =         0
          while (kIndex <4) do
          schedulek("_Aves_oscbank", ((.15 + .35 * kIndex) * iDurRand), (.05 * iDurRand), SchannelName, \
                      (3000 * iFreqScale), (800 * iFreqScale), .15, iKentuckyStart, giAvesMainAmp, iKentuckyHarm1)
          schedulek("_Aves_oscbank", ((.22 + .35 * kIndex) * iDurRand), (.06 * iDurRand), SchannelName, \
                      (3100 * iFreqScale), (1200 * iFreqScale), .1, iKentuckyDown, giAvesMainAmp, iKentuckyHarm1)
          schedulek("_Aves_oscbank", ((.3 + .35 * kIndex) * iDurRand), (.06 * iDurRand), SchannelName, \
                      (3200 * iFreqScale), (1200 * iFreqScale), .1, iKentuckyDown, giAvesMainAmp, iKentuckyHarm1)
          schedulek("_Aves_oscbank", ((.38 + .35 * kIndex) * iDurRand), (.05 * iDurRand), SchannelName, \
                      (4600 * iFreqScale), (100 * iFreqScale), .2, iKentuckyTrill, giAvesMainAmp, iKentuckyHarm2)
kIndex    +=        1
          od

kIndex    =         0
          while (kIndex < 2) do
          schedulek("_Aves_oscbank", ((1.45 + .25 * kIndex) * iDurRand), (.05 * iDurRand), SchannelName, \
                      (2800 * iFreqScale), (800 * iFreqScale), .15, iKentuckyStart, giAvesMainAmp, iKentuckyHarm1)
          schedulek("_Aves_oscbank", ((1.52 + .25 * kIndex) * iDurRand), (.06 * iDurRand), SchannelName, \
                      (2700 * iFreqScale), (1200 * iFreqScale), .1, iKentuckyDown, giAvesMainAmp, iKentuckyHarm1)
          schedulek("_Aves_oscbank", ((1.6  + .25 * kIndex) * iDurRand), (.05 * iDurRand), SchannelName, \
                      (4700 * iFreqScale), (100 * iFreqScale), .25, iKentuckyTrill, giAvesMainAmp, iKentuckyHarm2)
kIndex    +=        1
          od
          endif

; Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      (aOut)
kPlay     =         0
          endop

; Great horned owl (Bubo virginianus)
; https://en.wikipedia.org/wiki/Great_horned_owl
; Habitat: trees bordering almost any landscape
; iAge - simple age/size parameter between 0 and 1, where 0 is young/small
; (default: 1)
; kTrig - Optional trigger for the bird call, if omitted the call will be
; triggered once
          opcode    m_aves_great_horned_owl, a, pJ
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
iHornedOwlUp =         ftgenonce(0, 0, -1000, 7, 0, 300, 1, 700, 1)

; Create partial harmonic amp ftables
iHornedOwlHarm =         ftgenonce(0, 0, 8, 2, 1, 0, .02, 0, 0, 0, .01, 0)

; Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_great_horned_owl-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

; Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_oscbank", 0, (.1 * iDurRand), SchannelName, (300 * iFreqScale), (0 * iFreqScale), .1, \
                      giAvesMainAmp, giAvesMainAmp, iHornedOwlHarm)
          schedulek("_Aves_oscbank", (.3 * iDurRand), (.4 * iDurRand), SchannelName, (293 * iFreqScale), \
                      (6 * iFreqScale), .1, giAvesRampDown, giAvesMainAmp, iHornedOwlHarm)
          schedulek("_Aves_oscbank", (1.45 * iDurRand), (.35 * iDurRand), SchannelName, (293 * iFreqScale), \
                      (7 * iFreqScale), .1, iHornedOwlUp, giAvesMainAmp, iHornedOwlHarm)
          schedulek("_Aves_oscbank", (2.2 * iDurRand), (.2 * iDurRand), SchannelName, (300 * iFreqScale), \
                      (-9 * iFreqScale), .1, iHornedOwlUp, giAvesMainAmp, iHornedOwlHarm)
          endif

; Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      (aOut)
kPlay     =         0
          endop

; the twelve keys of an octave are twelve birds, from C to B:
; bobwhite, cedar waxwing, western meadowlark, eastern bluebird, american robin, chuck-will's-widow, indigo bunting, painted bunting, black-throated sparrow, orchard oriole, kentucky warbler, great horned owl
; each octave above middle C makes them younger, and each octave below older

          instr     1
icps      =         p4                     ; Pitch
iamp      =         p5                     ; Loudness
kroom     init      .35                    ; Forest, 0 to 1
iKey      =         round(12 * logbtwo(icps / cpsmidinn(60)))
iOct      =         floor(iKey / 12)
iBird     =         iKey - iOct * 12
iAge      =         3 - 2 * 2^(iOct * .4)  ; 1 is grown up
aBird     init      0
          if iBird == 0 then
aBird     m_aves_bobwhite iAge
          elseif iBird == 1 then
aBird     m_aves_cedar_waxwing iAge
          elseif iBird == 2 then
aBird     m_aves_meadowlark iAge
          elseif iBird == 3 then
aBird     m_aves_eastern_bluebird iAge
          elseif iBird == 4 then
aBird     m_aves_robin iAge
          elseif iBird == 5 then
aBird     m_aves_wills_widow iAge
          elseif iBird == 6 then
aBird     m_aves_indigo_bunting iAge
          elseif iBird == 7 then
aBird     m_aves_painted_bunting iAge
          elseif iBird == 8 then
aBird     m_aves_black_throated_sparrow iAge
          elseif iBird == 9 then
aBird     m_aves_orchard_oriole iAge
          elseif iBird == 10 then
aBird     m_aves_kentucky_warbler iAge
          elseif iBird == 11 then
aBird     m_aves_great_horned_owl iAge
          endif
aL, aR    pan2      aBird * iamp, .15 + .7 * iBird / 11
          outs      aL*3, aR*3
gaL       =         gaL + aL * kroom
gaR       =         gaR + aR * kroom
          endin

          instr     99                     ; the forest
aL, aR    reverbsc  gaL, gaR, .82, 9000
          outs      (aL * .5)*3, (aR * .5)*3
          clear     gaL, gaR
          endin
</CsInstruments>
<CsScore>
i 99 0     29.1
i 1  0.00  1.00 261.626 .9  ; bobwhite
i 1  1.15  0.70 277.183 .9  ; cedar waxwing
i 1  2.00  1.79 293.665 .9  ; western meadowlark
i 1  3.94  1.56 311.127 .9  ; eastern bluebird
i 1  5.65  2.29 329.628 .9  ; american robin
i 1  8.09  1.00 349.228 .9  ; chuck-will's-widow
i 1  9.24  2.41 369.994 .9  ; indigo bunting
i 1  11.80 1.71 391.995 .9  ; painted bunting
i 1  13.66 4.73 415.305 .9  ; black-throated sparrow
i 1  18.54 2.37 440.000 .9  ; orchard oriole
i 1  21.06 2.11 466.164 .9  ; kentucky warbler
i 1  23.32 2.60 493.883 .9  ; great horned owl
e
</CsScore>
</CsoundSynthesizer>
