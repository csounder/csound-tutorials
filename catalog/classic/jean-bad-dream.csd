<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jean-bad-dream.csd: Bad Dreams
; Jeanette C. From The Csound Catalog: Jeanette C. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

; Plink Mix volume
gkPlinkVol init      0

          instr     Bass
; Read MIDI input
iPitch    =         cpsmidinn(p4)
iVelo     init      linlin:i(p5, 0, 1, 0, 127)

; Set the decay factor and pitch random
iDecFac   init      linlin:i(p4, 1, .5, 36, 60)
iRandom   =         random:i(.999, 1.001)

; Set up the oscillator
kPitchLFO =         oscil:k(.004, 1, -1) + 1
iMode     init      2                     ; square
iPWM      init      random:i(.13, .2)
aOsc      =         vco2(.5, (iPitch * iRandom * kPitchLFO), iMode, iPWM)

; Filter the sound
iLpfLo    init      iPitch * 2
iLpfVel   init      linlin:i(iVelo, .3, 1)
iLpfHi    init      limit:i((iPitch * 16), 1000, (3000 * iLpfVel))
iFiltDec  init      1.2 * iDecFac
kCutoff   =         linlin:k(expcurve(madsr(.00001, iFiltDec, 0, .05), 8), iLpfLo, iLpfHi)
aFilt     =         mvclpf2(aOsc, kCutoff, .1)

; Apply a volume envelope
iVolVel   init      linlin:i(iVelo, .22, .32)
iVolAtt   init      bpf:i(iVelo, 0, .008, .3, .008, .6, .001, 1, .00001)
iVolDec   init      4 * iDecFac
kVolEnv   =         madsr(iVolAtt, iVolDec, 0, .05) * iVolVel

; Post processing
iFold     init      .4 * iVolVel
aFold     =         mirror:a((aFilt * kVolEnv), -iFold, iFold)
aEq1      =         rbjeq(aFold, 350, .2, 3, 1, 8)
aEq2      =         rbjeq(aFold, 2500, .2, 2, 1, 8)
aEq       =         rbjeq((aEq1 + aEq2), 100, .5, 1, 1, 10)

; Output the audio
aOut      =         dcblock2((aEq * .8))
          outs      aOut*5.1, aOut*5.1    ; PLAY
          endin

          instr     BassPlay
; Set up the trigger and performance values
kTrig     =         metro(1)
kNote     init      0
kVelo     init      0
kCount    init      0

; Trigger the notes
          if (kTrig != 0) then
          if ((kCount == 0) || (kCount == 2) || (kCount == 4) || (kCount == 6) || (kCount == 7)) then
kNote     =         int(gauss:k(11) + 33)
kVelo     =         random:k(16, 127)

; Set up duration
          if ((kCount == 6) || (kCount == 7)) then
kDur      =         1
          else
kDur      =         2
          endif

; Play the note
          schedulek("bass", 0, kDur, kNote, kVelo)
          endif

; Increase the note counter
kCount    =         (kCount + 1) % 8
          endif
          endin

          instr     Pad
; Setup
kTrig     =         metro(2.7182818 / (2 * 3.1415927))
kIntIndex init      0
kIntDir   init      0
kInterval init      0
kNote     init      50
kPitch    init      cpsmidinn(60)
kPitchRandom init      gauss:i(.01) + 1

; Trigger change
          if (kTrig != 0) then
; Note selection by interval change
kIntIndex =         int(betarand:k(4.99, .7, .7))
kInterval =         bpf:k(kIntIndex, 0, 2, 1, 4, 2, 6, 3, 8, 4, 10)
          if (kIntDir == 0) then          ; upwards
          if ((kNote + kInterval) > 72) then
          if ((kNote - kInterval) <46) then
kIntIndex =         limit:k((kIntIndex - 2), 0, 5)
kInterval =         bpf:k(kIntIndex, 0, 2, 1, 4, 2, 6, 3, 8, 5, 10)
kNote     -=        kInterval
          else
kNote     -=        kInterval
          endif
          else
kNote     +=        kInterval
kIntDir   =         1
          endif
          else                            ; downwards
          if ((kNote - kInterval) < 46) then
          if ((kNote + kInterval) > 72) then
kIntIndex =         limit:k((kIntIndex -2), 0, 5)
kInterval =         bpf:k(kIntIndex, 0, 2, 1, 4, 2, 6, 3, 8, 5, 10)
kNote     -=        kInterval
          else
kNote     +=        kInterval
          endif
          else
kNote     -=        kInterval
kIntDir   =         0
          endif
          endif
kPitchRandom =         gauss:k(.1) + 1
          endif

; Oscillator setup
kPitch    =         cpsmidinn(port(kNote, .09, 60)) * kPitchRandom
kPitchDrift =         randomh:k(.994, 1.006, .5, 3)
kPitchLFO =         oscil:k(.009, 1.5, -1) + 1
kPWM      =         oscil:k(.1, 4, -1) + .2
aOsc1     =         vco2(.5, (kPitch * kPitchLFO), 0)
aOsc2     =         vco2(.5, (kPitch * kPitchDrift * kPitchLFO), 2, kPWM)
aOsc3     =         oscil:a(.05, (kPitch * kPitchLFO * 2), -1)

; Set up the filter
kCutoff   =         kPitch * 1.7
aFilt1    =         mvchpf(mvclpf2(aOsc1, kCutoff, .2), 100)
aFilt2    =         mvchpf(mvclpf2(aOsc2, kCutoff, .2), 100)

; Volume envelope
kVolEnv   =         linseg:k(0, 5, 0, 10, 1, 49, 1, 4, 0, 10, 1, 9, 1, 1, 0) * .14

; Output the audio
aOutL     =         (aFilt1 + aOsc3) * kVolEnv
aOutR     =         (aFilt2 + aOsc3) * kVolEnv
iRevSend  init      .05
          chnmix((aOutL * iRevSend), "RevShort.L")
          chnmix((aOutR * iRevSend), "RevShort.R")
          outs      aOutL*5.1, aOutR*5.1  ; PLAY
          endin

          instr     Plink1
; Read MIDI input
iPitch    init      cpsmidinn(p4)
iVelo     init      p5 / 127

; Envelope setup
iAtt      init      linlin:i(iVelo, .001, .00001)
iDec      init      linlin:i(iVelo, .1, .05)
iLen      =         2 * (iAtt + iDec)
          if (p3 < iLen) then
          xtratim   (iLen - p3)
          endif
iVolFac   init      linlin:i(iVelo, .05, .1)
kEnv1     =         madsr(iAtt, iDec, 0, iDec) * iVolFac
kEnv2     =         madsr(iAtt, iDec, 0, iDec, iDec) * iVolFac

; Oscillator setup
iPitchRand =         linrand:i(.05) + .975
iPitchUp  =         random:i(1.93, 2.27)
aOsc1     =         oscil:a(kEnv1, (iPitch * iPitchRand), -1)
aOsc2     =         oscil:a(kEnv2, (iPitch * iPitchRand * iPitchUp), -1)

; Output the audio
iRevSend  init      linlin:i(iVelo, .7, .1) * random:i(.6, 1)
iPan      init      limit:i(linrand:i(1), .1, .9)
aOut      =         (aOsc1 + aOsc2) * gkPlinkVol
aOutL, aOutR pan2      aOut, iPan
          chnmix((aOutL * iRevSend), "RevLong.L")
          chnmix((aOutR * iRevSend), "RevLong.R")
          chnmix(aOutL, "Plink.L")
          chnmix(aOutR, "Plink.R")
          endin

          instr     Plink2
; Read in MIDI
iPitch    init      cpsmidinn(p4)
iVelo     init      p5 / 127

; Volume envelope
iVolAtt   init      bpf:i(iVelo, 0, .04, .3, .009, .6, .003, 1, .0001)
iVolDec   init      p3 - iVolAtt
iVolFac   init      linlin:i(iVelo, .35, .45)
iLen      init      iVolAtt + iVolDec
          if (p3 < iLen) then
          xtratim   (iLen - p3)
          endif
kVolEnv   =         madsr(iVolAtt, iVolDec, 0, .05) * iVolFac

; Oscillator
iPitchRandom init      gauss:i(.1) + 1
iQuality  init      random:i(.1, .3)
aOsc      =         vco2(.5, (iPitch * iPitchRandom), 0, .5, 0, iQuality)

; Filter
iLpfLoVel =         linlin:i(iVelo, .8, 1.2)
iLpfLo    =         random:i((iPitch * 1.5), (iPitch * 3))
iLpfHi    =         linlin:i(iVelo, 1500, 5000)
iLpfAtt   init      linlin:i(iVelo, .01, .001)
iLpfDec   init      linlin:i(iVelo, 1, .6)
kCutoff   =         linlin:k(madsr(iLpfAtt, iLpfDec, 0, .1), iLpfLo, iLpfHi)
aFilt     =         mvclpf2(aOsc, kCutoff, .75)

; Output the audio
iRevSend  init      linlin:i(iVelo, .3, .05) * random:i(.7, 1)
iPan      init      limit:i(gauss:i(.5) + .5, .25, .75)
aOut      =         aFilt * kVolEnv * gkPlinkVol
aOutL, aOutR pan2      aOut, iPan
          chnmix((aOutL * iRevSend), "RevLong.L")
          chnmix((aOutR * iRevSend), "RevLong.R")
          chnmix(aOutL, "Plink.L")
          chnmix(aOutR, "Plink.R")
          endin

          instr     Plink3
; Read MIDI input
iPitch    init      cpsmidinn(p4)
iVelo     init      p5 / 127

; Volume envelope
iVolFac   init      linlin:i(iVelo, .06, .13)
kVolEnv   =         madsr(.0001, .9, 0, .0999) * iVolFac

; Oscillator setup
iPitchRandom =         random:i(.95, 1.05)
iPitchStart init      random:i(1.005, 1.07)
kPitchDrift =         port(randomh:k(.99, 1.01, .417), .3, iPitchStart)
aOsc1     =         vco2(.3, (iPitch * iPitchRandom), 2, .5)
aOsc2     =         vco2(.3, (iPitch * iPitchRandom * kPitchDrift), 2, .5)

; Filter
iCutoff   init      random:i(5.1, 6.3) * iPitch
kCutoff   =         linlin:k(expcurve(madsr(.00001, .09, 0, .05), 8), iCutoff, 6000)
aFilt     =         mvclpf2((aOsc1 + aOsc2), kCutoff, .1)

; Output the audio
iRevSend  init      random:i(.2, .4)
iPan      init      limit:i(random:i(0, 1), .2, .8)
aOut      =         aFilt * kVolEnv * gkPlinkVol
aOutL, aOutR pan2      aOut, iPan
          chnmix((aOutL * iRevSend), "RevShort.L")
          chnmix((aOutR * iRevSend), "RevShort.R")
          chnmix(aOutL, "Plink.L")
          chnmix(aOutR, "Plink.R")
          endin

          instr     PlinkMix
; Create audio channels
          chn_a("Plink.L", 3)
          chn_a("Plink.R", 3)

; Read in the audio
aInL      =         chnget:a("Plink.L")
aInR      =         chnget:a("Plink.R")

; Set the Pink vol
gkPlinkVol =         linseg:k(0, 10.3, 0, 6.7, 1, 30, 1, 5.2, 0, 8.8, 0, 2, 1, 20, 1, 7, 0)

; output the audio
aOutL     =         aInL
aOutR     =         aInR
          outs      aOutL*5.1, aOutR*5.1

; clear the channels
          chnclear("Plink.L")
          chnclear("Plink.R")
          endin

          instr     RevShort
; Create the channels
          chn_a("RevShort.L", 3)
          chn_a("RevShort.R", 3)

; Read the input
aInL      =         chnget:a("RevShort.L")
aInR      =         chnget:a("RevShort.R")

; Set up the reverb
iRevTime  init      1
aRevL     =         reverb(aInL, iRevTime)
aRevR     =         reverb(aInR, iRevTime)

; Output the audio
aOutL     =         aRevL
aOutR     =         aRevR
          outs      aOutL*5.1, aOutR*5.1

; Clear the channels
          chnclear("RevShort.L")
          chnclear("RevShort.R")
          endin

          instr     RevLong
; Create the input channels
          chn_a("RevLong.L", 3)
          chn_a("RevLong.R", 3)

; Read the audio input
aInL      =         chnget:a("RevLong.L")
aInR      =         chnget:a("RevLong.R")

; Set up the reverb
iRevTime  init      2
iHDiff    init      0
aRevL     =         nreverb(aInL, iRevTime, iHDiff)
aRevR     =         nreverb(aInR, iRevTime, iHDiff)

; Filter
iHpf      init      300
aHpL      =         butterhp(aRevL, iHpf)
aHpR      =         butterhp(aRevR, iHpf)

; Output the audio
iVolFac   init      .6
aOutL     =         aHpL * iVolFac
aOutR     =         aHpR * iVolFac
          outs      aOutL*5.1, aOutR*5.1

; Clear channels
          chnclear("RevLong.L")
          chnclear("RevLong.R")
          endin

          instr     PlayPlink
; Set up instrument array
iIns1     =         nstrnum("Plink1")
iIns2     =         nstrnum("Plink2")
iIns3     =         nstrnum("Plink3")
iInstruments[] =         fillarray(iIns1, iIns2, iIns3)

; Set up performance parameters
kTrig     =         metro(3)
kNote     init      55
kVelo     init      60
kInsIndex init      0

; Note LFO
iRamp     =         ftgenonce(0, 0, 4096, -7, 0, 4096, 1)
kNoteLFO  =         oscil:k(13, 3/7, iRamp) + 52

          if (kTrig != 0) then
kInsIndex =         int(random:k(0, 31) % 3)
kVelo     =         random:k(0, 127)
kNote     =         int(kNoteLFO)
          schedulek(iInstruments[kInsIndex], 0, .2, kNote, kVelo)
          endif
          endin

          instr     Crackle
; Set up
iDustRate init      random:i(20, 50)
iTrigThresh init      linrand:i(.2) + .48
iLpfHi    init      linlin:i(betarand:i(1, 1.7, .3), 4000, 7000)
iLpfLo    init      random:i(600, 2000)
iHpf      init      random:i(250, 850)
iAmpDec   init      (1 * iDustRate) * random:i(.7, 1.2)
iVolFac   init      (linrand:i(.3) + .7) * .02
iFiltDec  init      (1 / iDustRate) * random:i(.3, .8)
iFiltAtt  =         limit:i(((1 / iDustRate) - iFiltDec), .0001, 1)
iLpfQ     init      random:i(.1, .5)

; Set up the dust and trigger
kDust     =         dust:k(1, iDustRate)
kTrig     =         trigger(kDust, iTrigThresh, 0)
kLpf      =         trandom(kTrig, iLpfLo, iLpfHi)
kAmpEnv   =         triglinseg:k(kTrig, 0, .00001, 1, iAmpDec, 0) * iVolFac
kFiltEnv  =         lagud:k(kLpf, iFiltAtt, iFiltDec)

; Create the noise
iNoise    init      linrand(1)
aNoise    =         noise(kAmpEnv, iNoise)
aFilt     =         butterhp(mvclpf1(aNoise, kFiltEnv, iLpfQ), iHpf)

; Outut the audio
iPan      init      random:i(.2, .8)
aOutL, aOutR pan2      (aFilt * iVolFac), iPan
          outs      aOutL*5.1, aOutR*5.1
          endin

          instr     AmpNoise
; Low hum
aHumOsc   =         vco2(.5, 50, 2, .1)
aHumFilt  =         butterhp(mvclpf2(aHumOsc, 200, 0), 50)
kHumVol   =         oscil:k(.1, 7) + .74
aHumFilt  *=        kHumVol * .3

; Noise
kPinkVol  =         port(randomh:k(.04, .01, 3), .09, .03)
aPink     =         fractalnoise(.012, 1)
aDust     =         dust:a(1, 50)
kPinkHpf  =         port(randomh:k(7500, 8500, 3), .03, 7800)
kPinkBand =         port(randomh:k(2500, 4000, 4), .04, 2500)
aPinkFilt =         butterbp(aPink, kPinkHpf, kPinkBand)
aDustFilt =         butterbp(aDust, 3000, 1500)
kDustRate =         random:k(.2, 1)
kDustVol  =         randomh:k(0, 1, kDustRate)
aDust     *=        kDustVol * .2

; Crackle
kCrackTrig =         gausstrig(1, .07, .8, 0, 1)
kCrackDur init      0
          if (kCrackTrig != 0) then
kCrackDur =         betarand:k(5.3, .7, .8) + .7
          schedulek("Crackle", 0, kCrackDur)
          endif

; Volume envelope
kEnv      =         linseg:k(0, .1, 1, (p3 - 2.1), 1, 2, 0) * .6

; Output the audio
kDustPan  =         randomh:k(.2, .8, .3)
aDustL, aDustR pan2      aDust, kDustPan
aOutL     =         (aPinkFilt + aHumFilt + aDustL) * kEnv
aOutR     =         (aPinkFilt + aHumFilt + aDustR) * kEnv
          outs      aOutL*5.1, aOutR*5.1
          endin
</CsInstruments>
<CsScore>
i "PlinkMix"  0   60
i "RevLong"   0   60
i "RevShort"  0   60
i "AmpNoise"  0   60
i "BassPlay"  .01 59.99
i "Pad"       .01 59.99
i "PlayPlink" .01 59.99
e
</CsScore>
</CsoundSynthesizer>
