<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jean-cloud-cuckoo-land-modern.csd: Visiting Cloud Cuckoo Land
// Jeanette C. From The Csound Catalog: Jeanette C. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ksmps = 1

// SECT INCLUDE
// Include UDOs
// Sending and receiving audio

          opcode    m_sg_recv_m, a, Soo
Sname, iClear, iPreDelay xin

// Limit and round the clear input
iClear    =         limit:i(round:i(iClear), 0, 1)

// Initialisation and setup
aOut      init      0                           // output signal
aIn       init      0                           // audio signal read from the channel

// Create the channel name
Schannel  =         strcat(strcat("m_send.", Sname), ".Mono")

// Receive the audiio signal
aIn       =         chnget:a(Schannel)

// Delay if required
          if (iPreDelay == 0) then
aOut      =         aIn
          else
          if (iPreDelay <0) then                // delay time in samples
iPreDelay =         round:i(-iPreDelay) / sr
          endif
aOut      =         delay(aIn, iPreDelay)
          endif

// Optionally clear the channel
          if (iClear == 1) then
          chnclear(Schannel)
          endif

// Output the audio
          xout      aOut
          endop

          opcode    m_sg_recv_s, aa, Soo
Sname, iClear, iPreDelay xin

// Initialisation and setup
aInL      init      0                           // Left input read from the channel
aInR      init      0                           // Right input read from the channel
aOutL     init      0                           // Left audio output
aOutR     init      0                           // Right audio output

// Limit and round the clear input
iClear    =         limit:i(round:i(iClear), 0, 1)

// Create the channel names
SchannelL =         strcat(strcat("m_send.", Sname), ".Left")
SchannelR =         strcat(strcat("m_send.", Sname), ".Right")

// Receive the audiio signal
aInL      =         chnget:a(SchannelL)
aInR      =         chnget:a(SchannelR)

// Delay if necessary
          if (iPreDelay == 0) then              // no delay
aOutL     =         aInL
aOutR     =         aInR
          else                                  // pre delay
          if (iPreDelay <0) then
iPreDelay =         round:i(-iPreDelay) / sr
          endif
aOutL     =         delay(aInL, iPreDelay)
aOutR     =         delay(aInR, iPreDelay)
          endif

// Optionally clear the channels
          if (iClear == 1) then
          chnclear(SchannelL)
          chnclear(SchannelR)
          endif

// Output the audio
          xout      aOutL, aOutR
          endop

          opcode    m_sg_send_m, 0, aSp
aInput, Sname, iMix xin

// Round the mix input
iMix      =         limit:i(round:i(iMix), 0, 1)

// Create the channel name
Schannel  =         strcat(strcat("m_send.", Sname), ".Mono")

          if (iMix == 0) then                   // override
          chnset(aInput, Schannel)
          else                                  // mix the input into the channel
          chnmix(aInput, Schannel)
          endif
          endop

          opcode    m_sg_send_s, 0, aaSp
aInputL, aInputR, Sname, iMix xin

// Round the mix input
iMix      =         limit:i(round:i(iMix), 0, 1)

// Create the channel name
SchannelL =         strcat(strcat("m_send.", Sname), ".Left")
SchannelR =         strcat(strcat("m_send.", Sname), ".Right")

          if (iMix == 0) then                   // override
          chnset(aInputL, SchannelL)
          chnset(aInputR, SchannelR)
          else                                  // mix the input into the channel
          chnmix(aInputL, SchannelL)
          chnmix(aInputR, SchannelR)
          endif
          endop

// FX

          opcode    m_sg_reverb_s2s, aa, aakkPOOp
aInL, aInR, kPredelay, kFeedback, kMix, kHighDamp, kLowDamp, iModulation xin

// Initialisation and setup
aRevL     init      0                           // Left reverb output
aRevR     init      0                           // Right reverb output
aHpfL     init      0                           // Left highpass filter output
aHpfR     init      0                           // Right highpass filter output
aOutL     init      0                           // Left audio otput
aOutR     init      0                           // Right audio output
kRealFb   =         limit:k(kFeedback, .0001, 1)
kRealMix  =         limit:k(kMix, 0, 1)

// Set up high and low damp
          if (kHighDamp <50) then
kRealLpf  =         6000
          else
kRealLpf  =         limit:k(kHighDamp, 50, sr/2)
          endif

          if (kLowDamp <20) then
kRealHpf  =         80
          else
kRealHpf  =         limit:k(kLowDamp, 10, sr/2)
          endif

kHpFb     =         linlin:k(expcurve(kRealFb, 4), .5, 0) // Highpass filter feedback
aPredelay =         a(limit:k(kPredelay, 0, 1) * 1000)

// Reverberate and filter the input
aRevL, aRevR reverbsc  (butterhp(aInL, kRealHpf) + aHpfL * kHpFb), (butterhp(aInR, kRealHpf) + aHpfR * kHpFb), kRealFb, kRealLpf, sr, iModulation
aHpfL     =         butterhp(aRevL, kRealHpf)
aHpfR     =         butterhp(aRevR, kRealHpf)

// Mix, delay and output the audio
aMixL     =         ntrpol(aInL, aRevL*.43, kRealMix)
aMixR     =         ntrpol(aInR, aRevR*.6, kRealMix)
aOutL     =         vdelay(aMixL, aPredelay, 1001)
aOutR     =         vdelay(aMixR, aPredelay, 1001)
          xout      aOutL, aOutR
          endop

          opcode    m_sg_tennis_s, aa, aakikPOOO
aInL, aInR, kDelayTime, iMaxDelayTime, kFeedback, kMix, kHaas, kLfDamp, kHfDamp xin

// Initialisation and setup
// Limit the maximum delay time
          if (iMaxDelayTime <.001) then
iMaxDelayTime =         .001
          endif
// And now the actual delay time, make sure it doesn't change too abruptly
kDelayTime =         port(limit:k(kDelayTime, .001, iMaxDelayTime), .01)
kFeedback =         limit:k(kFeedback, -1, 1)   // limit to -1 to 1
kMix      =         limit:k(kMix, 0, 1)         // limit to 0-1 range
kHaas     =         port(limit:k(kHaas, 0, .025), .01)

// Set high and low frequency damping
kLfDamp   =         limit:k(kLfDamp, 20, (sr / 2))
          if (kHfDamp == 0) then                // set it to sr / 2, the default
kHfDamp   =         sr / 2
          else                                  // Limit the range to 20 to sr / 2
kHfDamp   =         limit:k(kHfDamp, 20, (sr / 2))
          endif

aOutL     init      0                           // Left audio output
aOutR     init      0                           // Right audio output
aDelayOutL init      0                          // The left delay output
aDelayOutR init      0                          // The right delay output
aFilterOutL init      0                         // Left output from the filters/damping
aFilterOutR init      0                         // Right output from the filters/damping
aHaasOutR init      0                           // output of the slightly shifted Haas delay

// Process the audio, i.e. run the delay
// NOTE: vdelay takes times in milliseconds
aDelayOutL =         vdelay((aInR + (aFilterOutR * kFeedback)), a(kDelayTime * 1000), (iMaxDelayTime * 1000))
aHassOutR =         vdelay(aInL, a(kHaas * 1000), 26)
aDelayOutR =         vdelay((aHassOutR + (aFilterOutL * kFeedback)), a(kDelayTime * 1000), (iMaxDelayTime * 1000))
aFilterOutL =         butterhp(butterlp(aDelayOutL, kHfDamp), kLfDamp)
aFilterOutR =         butterhp(butterlp(aDelayOutR, kHfDamp), kLfDamp)

// Mix the delay outputs and dry signal
aOutL     =         ntrpol:a(aInL, aFilterOutL, kMix)
aOutR     =         ntrpol:a(aInR, aFilterOutR, kMix)

// Output the audio
          xout      aOutL, aOutR
          endop

// The drum voices

          opcode    m_drum_rim, a, jooopp
iPitch, iRing, iNoiseMix, iNoiseDec, iBright, iDist xin

// Initialisation and setup
aOut      init      0                           // final audio output
aNoise    init      0                           // raw white noise output
iAmpDec   =         max:i((1 / kr), .001)
          if (iPitch <0) then
iPitch    init      1
          else
iPitch    =         bpf:i(limit:i(iPitch, 0, 1), 0, .5, .5, 1, 1, 3)
          endif

iNoiseMix =         linlin:i(limit:i(iNoiseMix, 0, 1), 0, .5)
iNoiseDec =         limit:i(iNoiseDec, .01, 1)
iBright   =         limit:i(iBright, 0, 1)

iDistComp =         bpf:i(iDist, 0, 1.48, .1, .94, .2, .78, .3, .74, .5, .71, .6, .70, 1, .7)
iDist     =         linlin:i(limit:i(iDist, 0, 1), .3, 10)

// Filter frequencies
iMFreq1   init      220 * iPitch
iMFreq2   init      500 * iPitch
iMFreq3   init      1000 * iPitch
iMQ       =         linlin:i(limit:i(iRing, 0, 1), 120, 40)
iHpf      =         max:i(iMFreq1, 200)

// Create the envelope
aAmpEnv   =         transeg(1, iAmpDec, -4, 0)

// Produce the noise
aNoise    =         noise:a(1, 0)

// Ping the mode filters
aModNoise =         aNoise * aAmpEnv * iDist
aModes    =         mode(aModNoise, iMFreq1, (iMFreq1 / iMQ))  + mode(aModNoise, iMFreq2, \
                      (iMFreq2 / iMQ))  + mode(aModNoise, iMFreq3, (iMFreq3 / iMQ)) * iBright

// Produce the bandpassed noise bands
iWidth    init      12
aBands    =         butterbp(aNoise, iMFreq1, (iMFreq1 / iWidth))  + butterbp(aNoise, iMFreq2, \
                      (iMFreq2 / iWidth))  + butterbp(aNoise, iMFreq3, (iMFreq3 / iWidth)) * iBright
aBands    *=        transeg:a(0, .01, 4, 1, iNoiseDec, -2, 0)

// Clip / distort the sound
aDist     =         atonex(clip(aModes, 0, .85, .85), iHpf, 2) * iDistComp

// Mix transient and noise
aOut      =         ntrpol:a(aDist, aBands, iNoiseMix)

// Output the audio
          xout      aOut
          endop

          opcode    m_drum_hihat, a, iojjjp
iAmpDec, iTimbre, iTone, iHeft, iBright, iDistortion xin

// Initialisation and setup
iAmpDec   =         limit:i(iAmpDec, .01, 1)
iTimbre   =         limit:i(iTimbre, 0, 2)

// Set the tone/pitch factor
          if (iTone <0) then
iTone     =         1
          else
iTone     =         bpf:i(limit:i(iTone, 0, 1), 0, .5, .5, 1, 1, 2)
          endif

          if (iBright <0) then
iBright   =         1
          else
iBright   =         bpf:i(limit:i(iBright, 0, 1), 0, .5, .5, 1, 1, 2)
          endif

// Set up the frequencies and amplitude for the oscillators
iFreq1    =         bpf:i(iTimbre, 0, 204, 1, 205, 2, 245) * iTone
iFreq2    =         bpf:i(iTimbre, 0, 298, 1, 254, 2, 306) * iTone
iFreq3    =         bpf:i(iTimbre, 0, 366, 1, 269, 2, 365) * iTone
iFreq4    =         bpf:i(iTimbre, 0, 514, 1, 304, 2, 415) * iTone
iFreq5    =         bpf:i(iTimbre, 0, 540, 1, 359, 2, 437) * iTone
iFreq6    =         bpf:i(iTimbre, 0, 800, 1, 422, 2, 619) * iTone
iOscAmp   =         bpf:i(limit:i(iDistortion, 0, 1), 0, .3, .5, 1, 1, 10)

// Filter frequenciies
iBpFreq1  init      2100 * iBright
iBpFreq2  init      3440 * iBright
          if (iHeft <0) then
iHpFreq   =         5000
          else
iHpFreq   =         bpf:i(limit:i(iHeft, 0, 1), 0, 1000, .5, 5000, 1, 9000)
          endif

// Create the envelopes
aAmpEnv   =         transeg(1, iAmpDec, 0, 0)

// Create the oscillators
aOsc      =         vco2(iOscAmp, iFreq1, 10) + vco2(iOscAmp, iFreq2, 10)  + vco2(iOscAmp, iFreq3, 10) + vco2(iOscAmp, \
                      iFreq4, 10)  + vco2(iOscAmp, iFreq5, 10)  + vco2(iOscAmp, iFreq6, 10)

// Apply the bandpass and highpass filters
aBandpass =         zdf_2pole(aOsc, iBpFreq1, 3, 2)  + zdf_2pole(aOsc, iBpFreq2, 3, 2)
aHipass   =         zdf_2pole(aBandpass, iHpFreq, 4, 1)

// Clip the signal
aDist     =         atonex(clip(aHipass, 2, .85, .85), 4000, 3)

// Output the audio
aOut      =         aDist * aAmpEnv
          xout      aOut
          endop

          opcode    m_drum_kick, a, iiiiooooo
iAmpDec, iPitch, iPitchMod, iPitchDec, iTone, iTransType, iTransColour, iDistortion, iDistType xin

// Initialisation and setup
// Limit and restrict the input parameters
iShortest init      4/kr                        // shortest decay time
iAmpDec   =         max:i(iAmpDec, iShortest)
iPitchDec =         max:i(iPitchDec, iShortest)
iPitch    =         limit:i(iPitch, 20, 600)
iPitchMod =         max:i(iPitchMod, 0)
iTone     =         limit:i(iTone, 0, 1)
iTransType =         limit:i(round:i(iTransType), 0, 2)
          if (iTransColour <= 0) then
iTransColour =         300
          else
iTransColour =         limit:i(iTransColour, 100, 3000)
          endif
iDistortion =         limit:i(iDistortion, 0, 1)
iDistType =         limit:i(round:i(iDistType), 0, 2)

// Set up the internal parameters
iSine     =         ftgenonce(0, 0, 32768, 10, 1) // A sine ftable
aPhasor   init      0                           // for reading the sine table
aOsc      init      0                           // oscillator output
aDistort  init      0                           // Distortion output
iFmAmount init      linlin:i(iTone, 0, .15)
iPreAmp   =         linlin:i(iDistortion, .4, 4) // pre-gain into clipping
aHi       init      0                           // Highpassed signal (distortion output)
aLo       init      0                           // Lowpassed signal (raw output)
aTrans    init      0                           // Transient output
aOut      init      0                           // Output of the kick drum
iPhaseOffset init      0                        // offset to the oscillator's phasor

// Extend duration of the current event/note, if it is too short to
// play the full sound
          if (p3 < iAmpDec) then
          xtratim   (iAmpDec - p3)
          endif

// Create the envelopes
aPreAmpEnv =         linseg:a(iPreAmp, iAmpDec, (iPreAmp / 2), (p3 - iAmpDec), (iPreAmp / 2))
aPostAmpEnv =         linseg:a(.95, iAmpDec, 0, (p3 - iAmpDec), 0)
kPitchEnv =         linlin:k(expcurve(linseg:k(1, iPitchDec, 0, (p3 - iPitchDec), 0), ((iPitchMod * 2) + 1)), 0, iPitchMod)
kFreq     =         iPitch + (iPitch * kPitchEnv)
kHpf      =         max:k((kFreq / 2), 20)

// Create the transient
          if (iTransType == 1) then             // sine
iPhaseOffset =         .25
aTransEnv =         linseg:a(.1, .001, 0, (p3 - .003), 0)
aTrans    =         oscil:a(aTransEnv, iTransColour, iSine, .25)
          elseif (iTransType == 2) then         // noise
iTransDec =         linlin:i(iTransColour, .1, .03, 100, 3000)
aTransEnv =         linseg:a(.01, iTransDec, 0, (p3 - iTransDec), 0)
aTrans    =         butterbp(noise(aTransEnv, 0), iTransColour, iTransColour)
          endif

// Create the oscillator
aPhasor   =         phasor:a(kFreq) + iPhaseOffset
aOsc      =         table:a((aPhasor + (aOsc * iFmAmount)), iSine, 1, 0, 1)

// Run the distortion and create a frequency split
aDistort  =         clip((aOsc * aPreAmpEnv + aTrans), iDistType, .5, .9)
aLo       =         tonex((aOsc + aTrans), (iPitch * 6), 4)
aHi       =         atonex(aDistort, (iPitch * 3), 4)

// Mix all components
aOut      =         (aLo + aHi) * aPostAmpEnv + aTrans

// Output the audio
          xout      aOut
          endop

          opcode    m_drum_rkick, a, iiiiooooo
iAmpDec, iPitch, iPitchMod, iPitchDec, iTone, iTransType, iTransColour, iDistortion, iDistType xin

// Initialisation and setup
// Limit and restrict the input parameters
iShortest init      4/kr                        // shortest decay time
iAmpDec   =         max:i(iAmpDec, iShortest)
          if iPitchDec > iAmpDec then
iPitchFac =         iPitchDec / iAmpDec
iPitchDec =         iAmpDec
          else
iPitchDec =         max:i(iPitchDec, iShortest)
iPitchFac init      1
          endif
iPitch    =         limit:i(iPitch, 20, 600)
iPitchMod =         max:i(iPitchMod, 0)
iTone     =         limit:i(iTone, 0, 1)
iTransType =         limit:i(round:i(iTransType), 0, 2)
          if (iTransColour <= 0) then
iTransColour =         300
          else
iTransColour =         limit:i(iTransColour, 100, 3000)
          endif
iDistortion =         limit:i(iDistortion, 0, 1)
iDistType =         limit:i(round:i(iDistType), 0, 2)

// Set up the internal parameters
iSine     =         ftgenonce(0, 0, 32768, 10, 1) // A sine ftable
aPhasor   init      0                           // for reading the sine table
aOsc      init      0                           // oscillator output
aDistort  init      0                           // Distortion output
iFmAmount init      linlin:i(iTone, 0, .15)
iPreAmp   =         linlin:i(iDistortion, .4, 4) // pre-gain into clipping
aHi       init      0                           // Highpassed signal (distortion output)
aLo       init      0                           // Lowpassed signal (raw output)
aTrans    init      0                           // Transient output
aOut      init      0                           // Output of the kick drum
iPhaseOffset init      0                        // offset to the oscillator's phasor

// Extend duration of the current event/note, if it is too short to
// play the full sound
          if (p3 < iAmpDec) then
          xtratim   (iAmpDec - p3)
          endif

// Create the envelopes
aPreAmpEnv =         linseg:a((iPreAmp / 2), (iAmpDec - .01), iPreAmp, .01, (iPreAmp / 2), (p3 - iAmpDec), (iPreAmp / 2))
aPostAmpEnv =         linseg:a(0, (iAmpDec - .01), .95, .01, 0, (p3 - iAmpDec), 0)
kPitchEnv =         linlin:k(expcurve(linseg:k(0, (iAmpDec - iPitchDec), 0, iPitchDec, 1, (p3 - iPitchDec), 1), \
                      ((iPitchMod * 2) + 1)), 0, iPitchMod)
kFreq     =         (iPitch * iPitchFac) + (iPitch * kPitchEnv - ((iPitchFac - 1)  * iPitch))
kHpf      =         max:k((kFreq / 2), 20)

// Create the transient
          if (iTransType == 1) then             // sine
iPhaseOffset =         .25
aTransEnv =         linseg:a(0, (iAmpDec - .001), 0, .001, .1, .001, 0, (p3 - .002 - iAmpDec), 0)
aTrans    =         oscil:a(aTransEnv, iTransColour, iSine, .25)
          elseif (iTransType == 2) then         // noise
iTransDec =         linlin:i(iTransColour, .1, .03, 100, 3000)
aTransEnv =         linseg:a(0, (iAmpDec - iTransDec), 0, iTransDec, .01, .001, 0, (p3 - iTransDec - .001 - iAmpDec), 0)
aTrans    =         butterbp(noise(aTransEnv, 0), iTransColour, iTransColour)
          endif

// Create the oscillator
aPhasor   =         phasor:a(kFreq) + iPhaseOffset
aOsc      =         table:a((aPhasor + (aOsc * iFmAmount)), iSine, 1, 0, 1)

// Run the distortion and create a frequency split
aDistort  =         clip((aOsc * aPreAmpEnv + aTrans), iDistType, .5, .9)
aLo       =         tonex((aOsc + aTrans), (iPitch * 6), 4)
aHi       =         atonex(aDistort, (iPitch * 3), 4)

// Mix all components
aOut      =         (aLo + aHi) * aPostAmpEnv + aTrans

// Output the audio
          xout      aOut
          endop

          opcode    m_drum_snare, a, iiiiiiiiiiioo
iToneAmpDec, iTonePitch1, iTonePitchFac, iToneColour, iToneMix, iTonePitchDec, iTonePitchMod, iNoiseDec, iNoiseFreq, \
                      iNoiseWidth, iSrcMix, iDist, iDistType xin

// Initialisation and setup
// Set up required audio signals
aOut      init      0                           // Overall audio output
aTone     init      0                           // Tonal component
atonePhs1 init      0                           // First tone phasor
aTonePhs2 init      0                           // Second tone phasor
aTone1    init      0                           // First tone output
aTone2    init      0                           // Second tone output
aNoise    init      0                           // Noise component
aDist     init      0                           // Distortion output
iSine     =         ftgenonce(0, 0, 32768, 10, 1) // internal sine shape

// Limit input parameters
          if (iToneAmpDec < (1 / kr)) then
iToneAmpDec =         1 / kr
          endif
          if (iTonePitch1 <= 60) then
iTonePitch1 =         200
          endif
          if (iTonePitchFac < 1) then
iTonePitchFac =         1.5
          else
iTonePitchFac =         limit:i(iTonePitchFac, 1, 4) // max 2 octaves up
          endif
iTonePitch2 =         iTonePitch1 * iTonePitchFac
iToneColour =         linlin:i(limit:i(iToneColour, 0, 1), 0, .15)
iToneMix  =         limit:i(iToneMix, 0, 1)
          if (iTonePitchDec < (1 / kr)) then
iTonePitchDec =         1 / kr
          endif
          if (iTonePitchMod <0) then
iTonePitchMod =         0
          endif
          if (iNoiseDec < (1 / kr)) then
iNoiseDec =         1 / kr
          endif
          if (iNoiseFreq <= 80) then
iNoiseFreq =         3000
          else
iNoiseFreq =         limit:i(iNoiseFreq, 80, 6000)
          endif
iNoiseWidth =         limit:i(iNoiseWidth, .1, 2)
iSrcMix   =         limit:i(iSrcMix, 0, 1)
iDistType =         limit:i(round:i(iDistType), 0, 2)
iDistComp =         bpf:i(iDist, 0, 1.2, .08, .75, .2, .69, .3, .69, .4, .67, .5, .67, .6, .66, .8, .66, .9, .65, 1, .66)
iPhsShift =         linlin:i(iDist, .02, .25)
iDist     =         linlin:i(limit:i(iDist, 0, 1), .8, 30)

// Set up envelopes
aToneEnv  =         transeg:a(1, iToneAmpDec, -4, 0)
kPitchEnv =         linlin:k(expcurve(linseg:k(1, iTonePitchDec, 0, (p3 - iTonePitchDec), 0), ((iTonePitchMod * 2) + 1)), 0, iTonePitchMod)
kFreq1    =         iTonePitch1 + iTonePitch1 * kPitchEnv
kFreq2    =         iTonePitch2 + iTonePitch2 * kPitchEnv
aNoiseEnv =         transeg:a(1, iNoiseDec, 0, 0)

// Produce tonal component
aTonePhs1 =         phasor:a(kFreq1) + (aTone1 * iToneColour) + iPhsShift
aTonePhs2 =         phasor:a(kFreq2) + (aTone2 * iToneColour) + iPhsShift
aTone1    =         table:a(aTonePhs1, iSine, 1, 0, 1)
aTone2    =         table:a(aTonePhs2, iSine, 1, 0, 1)
aTone     =         ntrpol:a(aTone1, aTone2, iToneMix)
aTone     *=        aToneEnv

// Produce the noise
aNoise    =         butterbp(noise(aNoiseEnv, 0), iNoiseFreq, (iNoiseFreq * iNoiseWidth))

// Distort the signal
aDist     =         atonex(clip((ntrpol:a(aTone, aNoise, iSrcMix) * iDist), iDistType, .9, .9), (iTonePitch1 / 2), 2)
aDist     *=        iDistComp                   // compensate for volume changes

// Output the audio
aOut      =         aDist
          xout      aOut
          endop

          opcode    m_drum_clave, a, iiooooo
iAmpDec, iTonePitch1, iTonePitchFac, iToneMix, iToneFm, iDistAmount, iDistType xin

// Setup and initialisation
iAmpDec   =         limit:i(iAmpDec, (1 / kr), .1)
          if (p3 < iAmpDec) then
          xtratim   (iAmpDec - p3)
          endif
iTonePitch1 =         limit:i(iTonePitch1, 200, 8000)
iTonePitchFac =         limit:i(iTonePitchFac, 0, ((16000 - iTonePitch1)  / iTonePitch1))
iTonePitch2 =         iTonePitch1 + (iTonePitch1 * iTonePitchFac)
iToneMix  =         limit:i(iToneMix, 0, 1)
iToneFm   =         limit:i(iToneFm, 0, 6)
iDistAmount =         linlin:i(limit:i(iDistAmount, 0, 1), .5, 10)
iDistType =         limit:i(round:i(iDistType), 0, 2)
iDistComp =         bpf:i(iDistAmount, 0, 1.2, .08, .75, .2, .69, .3, .69, .4, .67, .5, .67, .6, .66, .8, .66, .9, .65, 1, .66)

// Create the amp env
aAmpEnv   =         linseg:a(1, iAmpDec, 0, (p3 - iAmpDec), 0)

// Create and mix the oscillators
aTone2    =         oscil:a((aAmpEnv * aAmpEnv), iTonePitch2, -1, .5)
aTone1    =         oscil:a(aAmpEnv, (iTonePitch1 + (aTone2 * iTonePitch1  * iToneFm)), -1, .5)
aTone     =         ntrpol:a(aTone1, aTone2, iToneMix)

// Distort the audio
aDist     =         atonex(clip((aTone * iDistAmount), iDistType, .9, .9), (iTonePitch1 / 2), 2)
aDist     *=        iDistComp

// Output the audio
aOut      =         aDist
          xout      aOut
          endop

// The birds

// To find the actual UDOs to creating the bird calls, search for the all
// capital letters mark JBS

// Global ftables used throughout the m_aves library
// Sine wave
giSine    =         ftgen(0, 0, 32768, 10, 1)
// Table for harmonic number for additive synthesis, integers from 1
giHarmonics =         ftgen(0, 0, 128, -7, 1, 128, 129)

// Generic envelope shapes
giAvesRampUp =         ftgen(0, 0, 4096, 7, 0, 4096, 1)
giAvesRampDown =         ftgen(0, 0, 4096, 7, 1, 4096, 0)
giAvesMainAmp =         ftgen(0, 0, 4096, 7, 0, 1024, 1, 1434, .75, 614, 1.0, 1024, 0)
giAvesTap =         ftgen(0, 0, 4096, 7, 0, 41, 1, 4014, 1, 41, 0)
giAvesAmp =         ftgen(0, 0, 4096, 7, 0, 1024, 1, 2048, 1, 1024, 0)
          instr     1999                        // the end
          event_i   "e", 0, 45
          endin

          instr     +_Aves_oscbank
// Initialise internal variables from parameters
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

// Create a reading pointer into the envelope ftables
kReader   =         line(0, (iDuration * iRandomRead), 1)

// Create the frequency and amplitude envelope
kFreqEnv  =         table(kReader, iFreqEnvFt, 1, 0, 0)
kFreqEnv  *=        iFMScale
kAmpEnv   =         table(kReader, iAmpEnvFt, 1, 0, 0)
kAmpEnv   *=        iAmpScale

// Create the audio output from the additive oscillator bank
aOsc      =         adsynt(kAmpEnv, (iFreq + kFreqEnv), giSine, giHarmonics, iPartialsFt, iPartialCount)

// Output the audio
          chnmix(aOsc, SchannelName)
          endin

          instr     +_Aves_osc
// Initialise internal variables from parameters
SchannelName =         strget(p4)
iFreq     init      p5 * (1 - rnd31(.01, 0))
iFMScale  init      p6 * (1 - rnd31(.04, 0))
iAmpScale init      p7 * (1 - rnd31(.02, 0))
iFreqEnvFt init      p8
iAmpEnvFt init      p9
iDuration init      p3
iRandRead =         (1 - linrand(.01))

// Create a reading pointer into the envelope ftables
kReader   =         line(0, (iDuration * iRandRead), 1)

// Create and scale the frequency and amplitude envelopes
kFreqEnv  =         table(kReader, iFreqEnvFt, 1, 0, 0)
kFreqEnv  *=        iFMScale
kAmpEnv   =         table(kReader, iAmpEnvFt, 1, 0, 0)
kAmpEnv   *=        iAmpScale

// Create the audio with a simple sine oscillator
aOsc      =         oscil(kAmpEnv, (iFreq + kFreqEnv), giSine)

// Output the audio
          chnmix(aOsc, SchannelName)
          endin

// JBS Here are the actual UDOs to generate bird calls

// Cassins kingbird (Tyrannus vociferans)
// https://en.wikipedia.org/wiki/Cassin%27s_kingbird
// Habitat: rangeland and savanna
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - optional trigger for the bird, if omitted the bird call will be
// triggered once
          opcode    m_aves_cassins_kingbird, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// Cassins kingbird specific envelopes
iCassinsFirst =         ftgenonce(0, 0, -1000, 7, .3, 450, 1, 450, .1, 100, 0)
iCassinsSecond =         ftgenonce(0, 0, -1000, 7, 0, 20, .5, 20, 0, 20, .55, 20, .05, 20, .6, 20, .05, 20, .65, 20, \
                      .1, 20, .7, 20, .1, 20, .75, 20, .15, 20, .8, 20, .2, 20, .85, 20, .25, 20, .9, 20, .3, 20, .95, \
                      20, .4, 20, 1, 20, .5, 20, 1, 20, .45, 20, 1, 20, .5, 20, 1, 20, .4, 20, .95, 20, .4, 20, .9, \
                      20, .4, 20, .85, 20, .35, 20, .8, 20, .3, 20, .75, 20, .25, 20, .7, 20, .2, 20, .65, 20, .1, 20, \
                      .6, 20, 0, 20, .55, 20, 0, 20, .5, 20, 0, 20, .4)

// Create partial harmonic amp ftables
iCassinsHarmFirst =         ftgenonce(0, 0, 4, 2, 1, .5, 0, .2)
iCassinsHarmSecond =         ftgenonce(0, 0, 4, 2, 1, .01, 0, .1)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_cassins_kingbird-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_oscbank", 0, (.04 * iDurRand), SchannelName, (1700 * iFreqScale), (1200 * iFreqScale), .15, \
                      iCassinsFirst, giAvesMainAmp, iCassinsHarmFirst)
          schedulek("_Aves_oscbank", (.09 * iDurRand), (.18 * iDurRand), SchannelName, (1700 * iFreqScale), \
                      (900 * iFreqScale), .25, iCassinsSecond, giAvesMainAmp, iCassinsHarmSecond)
          endif

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// Orchard oriole (Icterus spurius)
// https://en.wikipedia.org/wiki/Orchard_oriole
// Habitat: semi-open land with deciduous trees
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_orchard_oriole, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
iOrioleUpDownA =         ftgenonce(0, 0, -1000, 7, 0, 600, 1, 400, .6)
iOrioleUpDownB =         ftgenonce(0, 0, -1000, 7, .5, 300, 1, 700, 0)
iOrioleEnv1 =         ftgenonce(0, 0, -1000, 7, .9, 150, 1, 250, .3, 200, .6, 250, 0, 150, 0)
iOrioleEnv2 =         ftgenonce(0, 0, -1000, 7, .3, 250, 0, 750, 1)
iOrioleMid =         ftgenonce(0, 0, -1000, 7, 1, 50, .5, 50, 1, 150, 0, 600, .5, 150, 0)
iOrioleAmp =         ftgenonce(0, 0, -1000, 7, 0, 100, 1, 900, 0)

// Create harmonic spectra
iOrioleHarm1 =         ftgenonce(0, 0, 4, 2, 1, .02, .05, 0)
iOrioleHarm2 =         ftgenonce(0, 0, 2, 2, 1, .05)
iOrioleHarm3 =         ftgenonce(0, 0, 2, 2, 1, .04)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_orchard_oriole-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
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
                      (22000 * iFreqScale), .15, iOrioleUpDownB, iOrioleAmp)
          schedulek("_Aves_oscbank", (1.54 * iDurRand), (.2 * iDurRand), SchannelName, (2400 * iFreqScale), \
                      (1200 * iFreqScale), .25, iOrioleEnv2, giAvesMainAmp, iOrioleHarm2)
          schedulek("_Aves_osc", (1.82 * iDurRand), (.02 * iDurRand), SchannelName, (2200 * iFreqScale), \
                      (3000 * iFreqScale), .04, giAvesRampUp, giAvesMainAmp)
          schedulek("_Aves_osc", (1.9 * iDurRand), (.02 * iDurRand), SchannelName, (2200 * iFreqScale), \
                      (3000 * iFreqScale), .04, giAvesRampUp, giAvesMainAmp)
          schedulek("_Aves_oscbank", (2.02 * iDurRand), (.17 * iDurRand), SchannelName, (2000 * iFreqScale), \
                      (1000 * iFreqScale), .2, iOrioleUpDownA, iOrioleAmp, iOrioleHarm3)
          endif

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// Chipping sparrow (Spizella passerina)
// https://en.wikipedia.org/wiki/Chipping_sparrow
// Habitat: mountains, dry land
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_chipping_sparrow, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
iChippingUp =         ftgenonce(0, 0, -1000, 7, .8, 150, 1, 600, .3, 250, 0)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_chipping_sparrow-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_osc", 0, (.05 * iDurRand), SchannelName, (4000 * iFreqScale), (2400 * iFreqScale), .2, iChippingUp, giAvesMainAmp)
          schedulek("_Aves_osc", (.06 * iDurRand), (.05 * iDurRand), SchannelName, (4000 * iFreqScale), \
                      (2400 * iFreqScale), .2, iChippingUp, giAvesMainAmp)
          schedulek("_Aves_osc", (.12 * iDurRand), (.05 * iDurRand), SchannelName, (4000 * iFreqScale), \
                      (2400 * iFreqScale), .2, iChippingUp, giAvesMainAmp)
          schedulek("_Aves_osc", (.18 * iDurRand), (.05 * iDurRand), SchannelName, (4000 * iFreqScale), \
                      (2400 * iFreqScale), .2, iChippingUp, giAvesMainAmp)
          schedulek("_Aves_osc", (.24 * iDurRand), (.05 * iDurRand), SchannelName, (4000 * iFreqScale), \
                      (2400 * iFreqScale), .2, iChippingUp, giAvesMainAmp)
          schedulek("_Aves_osc", (.3 * iDurRand), (.05 * iDurRand), SchannelName, (4000 * iFreqScale), \
                      (2400 * iFreqScale), .2, iChippingUp, giAvesMainAmp)
          schedulek("_Aves_osc", (.36 * iDurRand), (.05 * iDurRand), SchannelName, (4000 * iFreqScale), \
                      (2400 * iFreqScale), .2, iChippingUp, giAvesMainAmp)
          schedulek("_Aves_osc", (.42 * iDurRand), (.05 * iDurRand), SchannelName, (4000 * iFreqScale), \
                      (2400 * iFreqScale), .2, iChippingUp, giAvesMainAmp)
          schedulek("_Aves_osc", (.48 * iDurRand), (.05 * iDurRand), SchannelName, (4000 * iFreqScale), \
                      (2400 * iFreqScale), .2, iChippingUp, giAvesMainAmp)
          schedulek("_Aves_osc", (.54 * iDurRand), (.05 * iDurRand), SchannelName, (4000 * iFreqScale), \
                      (2400 * iFreqScale), .2, iChippingUp, giAvesMainAmp)
          schedulek("_Aves_osc", (.6 * iDurRand), (.05 * iDurRand), SchannelName, (4000 * iFreqScale), \
                      (2400 * iFreqScale), .2, iChippingUp, giAvesMainAmp)
          schedulek("_Aves_osc", (.66 * iDurRand), (.05 * iDurRand), SchannelName, (4000 * iFreqScale), \
                      (2400 * iFreqScale), .2, iChippingUp, giAvesMainAmp)
          schedulek("_Aves_osc", (.72 * iDurRand), (.05 * iDurRand), SchannelName, (4000 * iFreqScale), \
                      (2400 * iFreqScale), .2, iChippingUp, giAvesMainAmp)
          schedulek("_Aves_osc", (.78 * iDurRand), (.05 * iDurRand), SchannelName, (4000 * iFreqScale), \
                      (2400 * iFreqScale), .2, iChippingUp, giAvesMainAmp)
          schedulek("_Aves_osc", (.84 * iDurRand), (.05 * iDurRand), SchannelName, (4000 * iFreqScale), \
                      (2400 * iFreqScale), .2, iChippingUp, giAvesMainAmp)
          schedulek("_Aves_osc", (.9 * iDurRand), (.05 * iDurRand), SchannelName, (4000 * iFreqScale), \
                      (2400 * iFreqScale), .2, iChippingUp, giAvesMainAmp)
          schedulek("_Aves_osc", (.96 * iDurRand), (.05 * iDurRand), SchannelName, (4000 * iFreqScale), \
                      (2400 * iFreqScale), .2, iChippingUp, giAvesMainAmp)
          endif

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// Bobwhite (Colinus virginianus - or other subspecies)
// https://en.wikipedia.org/wiki/Colinus
// Habitat: grassland, open woodland, roadsides, wood edges
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_bobwhite, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
iBobwhiteUp1 =         ftgenonce(0, 0, -1000, 7, 0, 400, 1, 600, 1)
iBobwhiteUp2 =         ftgenonce(0, 0, -1000, 7, 0, 650, .5, 350, 1)

// Create partial harmonic amp ftables
iBobwhiteHarm =         ftgenonce(0, 0, 2, 2, 1, .02)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_bobwhite-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_oscbank", 0, (.2 * iDurRand), SchannelName, (1800 * iFreqScale), (200 * iFreqScale), .1, \
                      iBobwhiteUp1, giAvesMainAmp, iBobwhiteHarm)
          schedulek("_Aves_oscbank", (.6 * iDurRand), (.2 * iDurRand), SchannelName, (1800 * iFreqScale), \
                      (1200 * iFreqScale), .2, iBobwhiteUp2, giAvesMainAmp, iBobwhiteHarm)
          endif

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// Western meadowlark (Sturnella neglecta)
// https://en.wikipedia.org/wiki/Western_meadowlark
// Habitat: grasslands, prairies, pastures, abandoned fields
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_meadowlark, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
iMeadowlarkDown =         ftgenonce(0, 0, -1000, 7, 1, 400, .4, 600, 0)
iMeadowlarkLine =         ftgenonce(0, 0, 2, 2, 0, 0)

// Create partial harmonic amp ftables
iMeadowlarkHarm =         ftgenonce(0, 0, 2, 2, 1, .04)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_meadowlark-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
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

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// Scissor-tailed flycatcher (Tyrannus forficatus)
// https://en.wikipedia.org/wiki/Scissor-tailed_flycatcher
// Habitat: open shrubbery country with scattered trees
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_scissor_flycatcher, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// Species specific amp envelope
iScissorFlyEnv =         ftgenonce(0, 0, -1000, 7, 0, 400, 1, 200, 1, 400, 0)

// Create partial harmonic amp ftables
iScissorFlyHarm =         ftgenonce(0, 0, -5, 2, .5, 1, .5, .1, .01)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_scissor_flycatcher-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_oscbank", 0, (.05 * iDurRand), SchannelName, (1800 * iFreqScale), (1800 * iFreqScale), .2, \
                      iScissorFlyEnv, giAvesMainAmp, iScissorFlyHarm)
          endif

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// Great horned owl (Bubo virginianus)
// https://en.wikipedia.org/wiki/Great_horned_owl
// Habitat: trees bordering almost any landscape
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_great_horned_owl, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
iHornedOwlUp =         ftgenonce(0, 0, -1000, 7, 0, 300, 1, 700, 1)

// Create partial harmonic amp ftables
iHornedOwlHarm =         ftgenonce(0, 0, 8, 2, 1, 0, .02, 0, 0, 0, .01, 0)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_great_horned_owl-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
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

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// ck-throated gray warbler (Setophaga nigrescens)
// https://en.wikipedia.org/wiki/Black-throated_gray_warbler
// Habitat: various forests with underbrush and scrub lands
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_gray_warbler, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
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

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_gray_warbler-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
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

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// American yellow warbler (Setophaga petechia)
// https://en.wikipedia.org/wiki/American_yellow_warbler
// Habitat: near rivers and most other lands with many small trees
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_yellow_warbler, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
iYellowWarbler1 =         ftgenonce(0, 0, -1000, 7, 1, 50, 1, 550, 0, 20, .3, 20, .1)
iYellowWarbler2 =         ftgenonce(0, 0, -1000, 7, 0, 600, 1, 400, .5)
iYellowWarbler3 =         ftgenonce(0, 0, -1000, 7, 0, 300, .2, 500, .7, 200, .1)
iYellowWarblerAmp =         ftgenonce(0, 0, -1000, 7, 0, 900, 1, 100, 0)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_yellow_warbler-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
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

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// Black-necked stilt (Himantopus mexicanus)
// https://en.wikipedia.org/wiki/Black-necked_stilt
// Habitat: near rivers, lakes and in other wetlands
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_black_stilt, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
iBlackStiltAmp =         ftgenonce(0, 0, -1000, 7, 0, 900, 1, 100, 0)
iBlackStiltUp =         ftgenonce(0, 0, -1000, 7, 0, 500, 1, 500, .2)

// Create partial harmonic amp ftables
iBlackStiltHarm =         ftgenonce(0, 0, -5, 2, .5, 1, .75, .5, .1)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_black_stilt-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_oscbank", 0, (.1 * iDurRand), SchannelName, (900 * iFreqScale), (100 * iFreqScale), .2, \
                      iBlackStiltUp, iBlackStiltAmp, iBlackStiltHarm)
          schedulek("_Aves_oscbank", (.3 * iDurRand), (.1 * iDurRand), SchannelName, (900 * iFreqScale), \
                      (200 * iFreqScale), .2, iBlackStiltUp, iBlackStiltAmp, iBlackStiltHarm)
          schedulek("_Aves_oscbank", (.6 * iDurRand), (.1 * iDurRand), SchannelName, (900 * iFreqScale), \
                      (250 * iFreqScale), .2, iBlackStiltUp, iBlackStiltAmp, iBlackStiltHarm)
          endif

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// Chestnut-sided warbler (Setophaga pensylvanica)
// https://en.wikipedia.org/wiki/Chestnut-sided_warbler
// Habitat: forests (with scrubs and bushes)
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_chestnut_warbler, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
iChestnutWarblerY =         ftgenonce(0, 0, -1000, 7, 1, 300, .5, 300, 1, 200, .2, 200, 0)
iChestnutWarblerV =         ftgenonce(0, 0, -1000, 7, .2, 500, 1, 500, 0)
iChestnutWarblerW =         ftgenonce(0, 0, -1000, 7, .5, 150, 0, 300, .1, 150, 1, 100, .9, 300, .9)
iChestnutWarblerA =         ftgenonce(0, 0, -1000, 7, 0, 950, 1, 50, 1)
iChestnutWarblerB =         ftgenonce(0, 0, -1000, 7, 1, 250, .3, 350, .15, 400, 0)
iChestnutWarblerAmp1 =         ftgenonce(0, 0, -1000, 7, 0, 900, 1, 100, 0)
iChestnutWarblerAmp2 =         ftgenonce(0, 0, -1000, 7, 0, 100, 1, 300, .1, 100, .9, 100, .1, 100, 1, 300, 0)

// Create partial harmonic amp ftables
iChestnutWarblerHarm =         ftgenonce(0, 0, 2, 2, 1, .1)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_chestnut_warbler-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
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

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// Grasshopper sparrow (Ammodramus savannarum)
// https://en.wikipedia.org/wiki/Grasshopper_sparrow
// Habitat: open fields and prairie
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_grasshopper_sparrow, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
iGrasshopper1 =         ftgenonce(0, 0, -1000, 7, .5, 20, .8, 20, .3, 20, .8, 10, .1, 10, .9, 20, 0, 10, .9, 10, 0, \
                      10, .9, 10, .1, 10, 1, 10, .1, 10, 1, 10, .1, 10, 1, 10, .1, 10, 1, 10, .1, 10, 1, 10, .1, 10, \
                      1, 10, .1, 10, 1, 10, .1, 10, 1, 10, .1, 10, 1, 10, .1, 10, 1, 10, .1, 10, 1, 10, .1, 10, 1, 10, \
                      .1, 10, 1, 10, .1, 10, 1, 10, .1, 10, 1, 10, .1, 10, 1, 10, .1, 10, 1, 10, .1, 10, 1, 10, .1, \
                      10, 1, 10, .1, 10, 1, 10, .1, 10, 1, 10, .1, 10, 1, 10, .1, 10, 1, 10, .1, 10, 1, 10, .1, 10, 1, \
                      10, .1, 10, 1, 10, .1, 10, 1, 10, .1, 10, 1, 10, .1, 10, 1, 10, .1, 10, 1, 10, .1, 10, 1, 10, \
                      .1, 10, 1, 10, .1, 10, 1, 10, .1, 10, 1, 10, .1, 10, 1, 10, .1, 10, 1, 10, .1, 10, 1, 10, .1, \
                      10, 1, 10, .1, 10, 1, 10, .1, 10, 1, 10, .1, 10, 1, 10, .1, 10, 1, 10, .1, 20, 1)
iGrasshopper2 =         ftgenonce(0, 0, -1000, 7, 0, 100, 1, 100, 0, 100, 1, 100, 0, 100, 1, 100, 0, 100, 1, 100, 0, 100, 1, 100, 0)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_grasshopper_sparrow-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_osc", 0, (.01 * iDurRand), SchannelName, (8000 * iFreqScale), (100 * iFreqScale), .1, iGrasshopper2, giAvesMainAmp)
          schedulek("_Aves_osc", (.11 * iDurRand), (.01 * iDurRand), SchannelName, (5700 * iFreqScale), \
                      (300 * iFreqScale), .1, iGrasshopper2, giAvesMainAmp)
          schedulek("_Aves_osc", (.43 * iDurRand), (.01 * iDurRand), SchannelName, (3900 * iFreqScale), \
                      (100 * iFreqScale), .1, iGrasshopper2, giAvesMainAmp)
          schedulek("_Aves_osc", (.51 * iDurRand), (1.4 * iDurRand), SchannelName, (6000 * iFreqScale), \
                      (2500 * iFreqScale), .2, iGrasshopper1, giAvesMainAmp)
          endif

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// Swamp sparrow (Melospiza georgiana)
// https://en.wikipedia.org/wiki/Swamp_sparrow
// Habitat: marshes (including tidal marshes for one subspecies)
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_swamp_sparrow, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
iSwampUp  =         ftgenonce(0, 0, -1000, 7, 0, 600, .7, 300, 1)
iSwampDown =         ftgenonce(0, 0, -1000, 7, 1, 500, .5, 100, .6, 400, 0)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_swamp_sparrow-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
kIndex    init      0
          if (kPlay == 1) then
kIndex    =         0
          while (kIndex < 1) do
          schedulek("_Aves_osc", (kIndex * iDurRand), (.02 * iDurRand), SchannelName, (3900 * iFreqScale), \
                      (200 * iFreqScale), .3, iSwampUp, giAvesMainAmp)
          schedulek("_Aves_osc", ((.035 + kIndex) * iDurRand), (.035 * iDurRand), SchannelName, (3200 * iFreqScale), \
                      (3000 * iFreqScale), .1, iSwampDown, giAvesMainAmp)
          schedulek("_Aves_osc", ((.08 + kIndex) * iDurRand), (.025 * iDurRand), SchannelName, (3700 * iFreqScale), \
                      (0 * iFreqScale), .1, giAvesMainAmp, giAvesMainAmp)
kIndex    +=        .1
          od
          endif

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// Golden-crowned sparrow (Zonotrichia atricapilla)
// https://en.wikipedia.org/wiki/Golden-crowned_sparrow
// Habitat: brushy areas, shrubs
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_golden_sparrow, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
iGolden1  =         ftgenonce(0, 0, -1000, 7, 1, 250, .2, 750, 0)
iGolden2  =         ftgenonce(0, 0, -1000, 7, .9, 50, 1, 50, .4, 900, 0)
iGolden3  =         ftgenonce(0, 0, -1000, 7, .5, 100, 0, 100, 1, 100, 0, 100, 1, 100, 0, 100, 1, 100, 0, 100, 1, 100, 0, 100, .5)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_golden_sparrow-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_osc", 0, (.5 * iDurRand), SchannelName, (4300 * iFreqScale), (1000 * iFreqScale), .15, iGolden1, giAvesMainAmp)
          schedulek("_Aves_osc", (.7 * iDurRand), (.45 * iDurRand), SchannelName, (3300 * iFreqScale), \
                      (200 * iFreqScale), .15, iGolden1, giAvesMainAmp)
          schedulek("_Aves_osc", (1.15 * iDurRand), (.4 * iDurRand), SchannelName, (3800 * iFreqScale), \
                      (100 * iFreqScale), .15, iGolden2, giAvesMainAmp)
          schedulek("_Aves_osc", (1.6 * iDurRand), (.3 * iDurRand), SchannelName, (3800 * iFreqScale), \
                      (100 * iFreqScale), .1, iGolden2, giAvesMainAmp)
          endif

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// Indigo bunting (Passerina cyanea)
// https://en.wikipedia.org/wiki/Indigo_bunting
// Habitat: brushy forest edges, open deciduous woods, farmland
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_indigo_bunting, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
iBuntingV =         ftgenonce(0, 0, -1000, 7, 0, 500, 1, 500, 0)
iBuntingY =         ftgenonce(0, 0, -1000, 7, 1, 500, 0, 500, .9)
iBuntingN =         ftgenonce(0, 0, -1000, 7, .8, 300, 1, 400, .2, 300, 0)
iBuntingZ =         ftgenonce(0, 0, -1000, 7, 1, 100, .5, 150, .9, 750, 0)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_indigo_bunting-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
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

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// Hooded warbler (Setophaga citrina)
// https://en.wikipedia.org/wiki/Hooded_warbler
// Habitat: broadleaved woods with dense underbrush
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_hooded_warbler, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_hooded_warbler-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_osc", 0, (.03 * iDurRand), SchannelName, (3900 * iFreqScale), (1600 * iFreqScale), .05, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_osc", (.04 * iDurRand), (.03 * iDurRand), SchannelName, (3900 * iFreqScale), \
                      (1700 * iFreqScale), .05, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_osc", (.2 * iDurRand), (.03 * iDurRand), SchannelName, (3900 * iFreqScale), \
                      (2000 * iFreqScale), .1, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_osc", (.24 * iDurRand), (.03 * iDurRand), SchannelName, (3900 * iFreqScale), \
                      (2000 * iFreqScale), .1, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_osc", (.33 * iDurRand), (.03 * iDurRand), SchannelName, (3900 * iFreqScale), \
                      (2100 * iFreqScale), .15, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_osc", (.37 * iDurRand), (.03 * iDurRand), SchannelName, (3900 * iFreqScale), \
                      (2100 * iFreqScale), .15, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_osc", (.45 * iDurRand), (.03 * iDurRand), SchannelName, (3900 * iFreqScale), \
                      (2100 * iFreqScale), .05, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_osc", (.49 * iDurRand), (.03 * iDurRand), SchannelName, (3900 * iFreqScale), \
                      (2100 * iFreqScale), .2, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_osc", (.57 * iDurRand), (.03 * iDurRand), SchannelName, (3900 * iFreqScale), \
                      (2100 * iFreqScale), .2, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_osc", (.61 * iDurRand), (.03 * iDurRand), SchannelName, (3900 * iFreqScale), \
                      (2100 * iFreqScale), .2, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_osc", (.79 * iDurRand), (.03 * iDurRand), SchannelName, (3900 * iFreqScale), \
                      (2100 * iFreqScale), .2, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_osc", (.83 * iDurRand), (.03 * iDurRand), SchannelName, (3900 * iFreqScale), \
                      (2100 * iFreqScale), .2, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_osc", (.91 * iDurRand), (.03 * iDurRand), SchannelName, (3900 * iFreqScale), \
                      (2100 * iFreqScale), .2, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_osc", (.95 * iDurRand), (.03 * iDurRand), SchannelName, (3900 * iFreqScale), \
                      (2100 * iFreqScale), .2, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_osc", (1.03 * iDurRand), (.03 * iDurRand), SchannelName, (3900 * iFreqScale), \
                      (2100 * iFreqScale), .2, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_osc", (1.07 * iDurRand), (.03 * iDurRand), SchannelName, (3900 * iFreqScale), \
                      (2100 * iFreqScale), .2, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_osc", (1.15 * iDurRand), (.03 * iDurRand), SchannelName, (3900 * iFreqScale), \
                      (2100 * iFreqScale), .2, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_osc", (1.2 * iDurRand), (.03 * iDurRand), SchannelName, (3900 * iFreqScale), \
                      (2100 * iFreqScale), .2, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_osc", (1.3 * iDurRand), (.04 * iDurRand), SchannelName, (3000 * iFreqScale), \
                      (1000 * iFreqScale), .15, giAvesRampUp, giAvesMainAmp)
          schedulek("_Aves_osc", (1.38 * iDurRand), (.04 * iDurRand), SchannelName, (3000 * iFreqScale), \
                      (1000 * iFreqScale), .15, giAvesRampUp, giAvesMainAmp)
          schedulek("_Aves_osc", (1.45 * iDurRand), (.04 * iDurRand), SchannelName, (3000 * iFreqScale), \
                      (1000 * iFreqScale), .15, giAvesRampUp, giAvesMainAmp)
          schedulek("_Aves_osc", (1.53 * iDurRand), (.04 * iDurRand), SchannelName, (3000 * iFreqScale), \
                      (1000 * iFreqScale), .15, giAvesRampUp, giAvesMainAmp)
          schedulek("_Aves_osc", (1.61 * iDurRand), (.04 * iDurRand), SchannelName, (3000 * iFreqScale), \
                      (1000 * iFreqScale), .15, giAvesRampUp, giAvesMainAmp)
          schedulek("_Aves_osc", (1.69 * iDurRand), (.04 * iDurRand), SchannelName, (3000 * iFreqScale), \
                      (1000 * iFreqScale), .15, giAvesRampUp, giAvesMainAmp)
          schedulek("_Aves_osc", (1.77 * iDurRand), (.04 * iDurRand), SchannelName, (3000 * iFreqScale), \
                      (1000 * iFreqScale), .15, giAvesRampUp, giAvesMainAmp)
          schedulek("_Aves_osc", (1.85 * iDurRand), (.04 * iDurRand), SchannelName, (3000 * iFreqScale), \
                      (1000 * iFreqScale), .15, giAvesRampUp, giAvesMainAmp)
          endif

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// American Widgeon (Mareca americana)
// https://en.wikipedia.org/wiki/American_wigeon
// Habitat: wetlands, northern forests and arcitc river deltas
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_american_widgeon, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
iWidgeon1 =         ftgenonce(0, 0, -1000, 7, 0, 500, 1, 500, 0)

// Create partial harmonic amp ftables
iWidgeonHarm1 =         ftgenonce(0, 0, 2, 2, 1, .02)
iWidgeonHarm2 =         ftgenonce(0, 0, 4, 2, .7, 1, .02, 0)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_american_widgeon-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_oscbank", 0, (.07 * iDurRand), SchannelName, (1900 * iFreqScale), (300 * iFreqScale), .15, \
                      iWidgeon1, iWidgeon1, iWidgeonHarm1)
          schedulek("_Aves_oscbank", (.1 * iDurRand), (.11 * iDurRand), SchannelName, (1700 * iFreqScale), \
                      (1400 * iFreqScale), .25, iWidgeon1, iWidgeon1, iWidgeonHarm2)
          schedulek("_Aves_oscbank", (.25 * iDurRand), (.07 * iDurRand), SchannelName, (1900 * iFreqScale), \
                      (300 * iFreqScale), .15, iWidgeon1, iWidgeon1, iWidgeonHarm1)
          endif

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// Louisiana waterthrush (Parkesia motacilla)
// https://en.wikipedia.org/wiki/Louisiana_waterthrush
// Habitat: near streams
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_louisiana_waterthrush, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
iWaterthrush1 =         ftgenonce(0, 0, -1000, 7, .8, 350, .4, 100, .9, 50, 1, 250, 1, 250, .1)
iWaterthrush2 =         ftgenonce(0, 0, -1000, 7, 1, 400, 0, 200, .1, 400, .8)
iWaterthrush3 =         ftgenonce(0, 0, -1000, 7, 1, 950, 0, 50, 0)
iWaterthrushDamp =         ftgenonce(0, 0, -1000, 7, 0, 900, 1, 100, 0)
iWaterthrushAmp =         ftgenonce(0, 0, -1000, 7, 0, 350, 1, 150, .2, 400, 1, 100, 0)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_louisiana_waterthrush-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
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

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// (American) Robin (Turdus migratorius)
// https://en.wikipedia.org/wiki/American_robin
// Habitat: woodland, more open farmland, urban areas
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_robin, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
iRobin1   =         ftgenonce(0, 0, -1000, 7, 0, 120, .7, 180, 0, 500, 1, 200, .5)
iRobin2   =         ftgenonce(0, 0, -1000, 7, .1, 80, .7, 220, 0, 50, 1, 50, .3, 600, .3)
iRobin3   =         ftgenonce(0, 0, -1000, 7, 0, 100, 1, 100, .7, 150, .7, 300, .3, 50, .5, 100, 0, 100, .2, 100, 0)
iRobin4   =         ftgenonce(0, 0, -1000, 7, .2, 250, 1, 350, .7, 300, 0, 100, .1)
iRobin5   =         giAvesRampDown
iRobin6   =         ftgenonce(0, 0, -1000, 7, .5, 100, 0, 100, .1, 100, 0, 100, 1, 100, 0, 100, 1, 100, .5, 300, .2)

// Create partial harmonic amp ftables
iRobinHarm =         ftgenonce(0, 0, 2, 2, 1, .1)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_robin-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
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

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// Solitary viero, possibly plumbeous vereo (Vireo plumbeus)
// https://en.wikipedia.org/wiki/Plumbeous_vireo
// Habitat: open pine forests
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_solitary_vireo, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
iVireo1   =         ftgenonce(0, 0, -1000, 7, .2, 30, .3, 30, .1, 40, .5, 30, .4, 30, .8, 30, .5, 30, .9, 30, .6, 30, \
                      1, 30, .6, 30, 1, 30, .5, 40, .9, 40, .4, 40, .8, 20, .4, 30, .75, 30, .35, 30, .7, 30, .3, 30, \
                      .6, 30, .25, 30, .5, 30, .2, 30, .3, 40, .1, 30, .3, 30, .05, 30, .3, 30, 0, 10, .3, 40, 0, 10, \
                      .1)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_solitary_vireo-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_osc", 0, (.4 * iDurRand), SchannelName, (1800 * iFreqScale), (1200 * iFreqScale), .2, iVireo1, giAvesMainAmp)
          endif

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// Pigeon hawk, Merlin (Falco columbarius)
// https://en.wikipedia.org/wiki/Merlin_(bird)
// Habitat: varied, preference: mix of low and medium height vegetation with
// some trees, avoid dense forests
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_pigeon_hawk, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
iPigeonHawk1 =         ftgenonce(0, 0, -1000, 7, 0, 300, 1, 400, 1, 300, 0)

// Create partial harmonic amp ftables
iPigeonHawkHarm1 =         ftgenonce(0, 0, 2, 2, .7, 1)
iPigeonHawkHarm2 =         ftgenonce(0, 0, 2, 2, .5, 1)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_pigeon_hawk-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
kIndex    =         0
          if (kPlay == 1) then
          while (kIndex <14) do
          schedulek("_Aves_oscbank", (kIndex * .13 * iDurRand), (.1 * iDurRand), SchannelName, (1900 * iFreqScale), \
                      (200 * iFreqScale), .2, iPigeonHawk1, giAvesMainAmp, iPigeonHawkHarm1)
          schedulek("_Aves_oscbank", ((kIndex * .13 + .12) * iDurRand), (.01 * iDurRand), SchannelName, \
                      (2050 * iFreqScale), (0 * iFreqScale), .1, giAvesMainAmp, giAvesMainAmp, iPigeonHawkHarm2)
kIndex    +=        1
          od
          schedulek("_Aves_oscbank", (1.82 * iDurRand), (.1 * iDurRand), SchannelName, (1900 * iFreqScale), \
                      (200 * iFreqScale), .2, iPigeonHawk1, giAvesMainAmp, iPigeonHawkHarm1)
          endif

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// Cerulean warbler (Setophaga cerulea)
// https://en.wikipedia.org/wiki/Cerulean_warbler
// Habitat: mature decideous forest
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_cerulean_warbler, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
iCerulean1 =         ftgenonce(0, 0, -1000, 7, .8, 100, 1, 150, .5, 150, 1, 150, .5, 150, 1, 300, 0)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_cerulean_warbler-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_osc", 0, (.05 * iDurRand), SchannelName, (3000 * iFreqScale), (1000 * iFreqScale), .05, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_osc", (.06 * iDurRand), (.05 * iDurRand), SchannelName, (3000 * iFreqScale), \
                      (800 * iFreqScale), .075, giAvesRampUp, giAvesMainAmp)
          schedulek("_Aves_osc", (.14 * iDurRand), (.01 * iDurRand), SchannelName, (3200 * iFreqScale), \
                      (700 * iFreqScale), .07, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_osc", (.15 * iDurRand), (.01 * iDurRand), SchannelName, (3200 * iFreqScale), \
                      (700 * iFreqScale), .08, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_osc", (.16 * iDurRand), (.06 * iDurRand), SchannelName, (3200 * iFreqScale), \
                      (700 * iFreqScale), .09, giAvesRampDown, giAvesMainAmp)
          schedulek("_Aves_osc", (.24 * iDurRand), (.06 * iDurRand), SchannelName, (3200 * iFreqScale), \
                      (500 * iFreqScale), .1, giAvesRampUp, giAvesMainAmp)
          schedulek("_Aves_osc", (.33 * iDurRand), (.1 * iDurRand), SchannelName, (3000 * iFreqScale), \
                      (1200 * iFreqScale), .2, iCerulean1, giAvesMainAmp)
          schedulek("_Aves_osc", (.45 * iDurRand), (.05 * iDurRand), SchannelName, (3000 * iFreqScale), \
                      (800 * iFreqScale), .2, giAvesRampUp, giAvesMainAmp)
          schedulek("_Aves_osc", (.53 * iDurRand), (.1 * iDurRand), SchannelName, (3000 * iFreqScale), \
                      (1200 * iFreqScale), .2, iCerulean1, giAvesMainAmp)
          schedulek("_Aves_osc", (.65 * iDurRand), (.05 * iDurRand), SchannelName, (3000 * iFreqScale), \
                      (800 * iFreqScale), .2, giAvesRampUp, giAvesMainAmp)
          schedulek("_Aves_osc", (.73 * iDurRand), (.01 * iDurRand), SchannelName, (3900 * iFreqScale), \
                      (600 * iFreqScale), .1, giAvesRampUp, giAvesMainAmp)
          schedulek("_Aves_osc", (.74 * iDurRand), (.01 * iDurRand), SchannelName, (3910 * iFreqScale), \
                      (800 * iFreqScale), .1, giAvesRampUp, giAvesMainAmp)
          schedulek("_Aves_osc", (.75 * iDurRand), (.01 * iDurRand), SchannelName, (3940 * iFreqScale), \
                      (500 * iFreqScale), .1, giAvesRampUp, giAvesMainAmp)
          schedulek("_Aves_osc", (.76 * iDurRand), (.01 * iDurRand), SchannelName, (4000 * iFreqScale), \
                      (500 * iFreqScale), .1, giAvesRampUp, giAvesMainAmp)

// Looped part of the call
kIndex    =         0
          while (kIndex < 27) do
          schedulek("_Aves_osc", ((.77 + .01 * kIndex) * iDurRand), (.01 * iDurRand), SchannelName, \
                      (3900 * iFreqScale), (1400 * iFreqScale), .1, giAvesRampUp, giAvesMainAmp)
kIndex    +=        1
          od
          endif

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// Nashville warbler (Leiothlypis ruficapilla)
// https://en.wikipedia.org/wiki/Nashville_warbler
// Habitat: open mixed woods, bog habitats
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_nashville_warbler, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
iNashvilleBlip =         ftgenonce(0, 0, -1000, 7, .6, 350, 1, 650, 0)
iNashvilleDown =         ftgenonce(0, 0, -1000, 7, .9, 50, 1, 50, .9, 550, .5, 350, 0)
iNashvilleUp =         ftgenonce(0, 0, -1000, 7, 0, 150, .2, 100, .05, 650, .95, 50, 1)
iNashvilleAmp =         ftgenonce(0, 0, -1000, 7, 0, 800, 1, 200, 0)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_nashville_warbler-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_osc", 0, (.025 * iDurRand), SchannelName, (3900 * iFreqScale), (300 * iFreqScale), .3, iNashvilleBlip, giAvesMainAmp)
          schedulek("_Aves_osc", (.09 * iDurRand), (.16 * iDurRand), SchannelName, (4200 * iFreqScale), \
                      (3800 * iFreqScale), .15, iNashvilleDown, iNashvilleAmp)
          schedulek("_Aves_osc", (.27 * iDurRand), (.025 * iDurRand), SchannelName, (3900 * iFreqScale), \
                      (300 * iFreqScale), .3, iNashvilleBlip, giAvesMainAmp)
          schedulek("_Aves_osc", (.4 * iDurRand), (.14 * iDurRand), SchannelName, (4300 * iFreqScale), \
                      (3700 * iFreqScale), .15, iNashvilleDown, iNashvilleAmp)
          schedulek("_Aves_osc", (.6 * iDurRand), (.03 * iDurRand), SchannelName, (3950 * iFreqScale), \
                      (350 * iFreqScale), .3, iNashvilleBlip, giAvesMainAmp)
          schedulek("_Aves_osc", (.66 * iDurRand), (.17 * iDurRand), SchannelName, (4200 * iFreqScale), \
                      (3900 * iFreqScale), .175, iNashvilleDown, giAvesMainAmp)
          schedulek("_Aves_osc", (.85 * iDurRand), (.02 * iDurRand), SchannelName, (3800 * iFreqScale), \
                      (400 * iFreqScale), .25, iNashvilleBlip, giAvesMainAmp)
          schedulek("_Aves_osc", (.96 * iDurRand), (.14 * iDurRand), SchannelName, (4200 * iFreqScale), \
                      (3800 * iFreqScale), .165, iNashvilleDown, iNashvilleAmp)
          schedulek("_Aves_osc", (1.15 * iDurRand), (.03 * iDurRand), SchannelName, (3750 * iFreqScale), \
                      (300 * iFreqScale), .2, iNashvilleBlip, giAvesMainAmp)
          schedulek("_Aves_osc", (1.25 * iDurRand), (.11 * iDurRand), SchannelName, (4200 * iFreqScale), \
                      (3700 * iFreqScale), .1, iNashvilleDown, giAvesMainAmp)
          schedulek("_Aves_osc", (1.42 * iDurRand), (.1 * iDurRand), SchannelName, (3800 * iFreqScale), \
                      (2200 * iFreqScale), .1, iNashvilleUp, giAvesMainAmp)
          schedulek("_Aves_osc", (1.55 * iDurRand), (.1 * iDurRand), SchannelName, (3800 * iFreqScale), \
                      (2150 * iFreqScale), .125, iNashvilleUp, giAvesMainAmp)
          schedulek("_Aves_osc", (1.7 * iDurRand), (.075 * iDurRand), SchannelName, (3900 * iFreqScale), \
                      (1800 * iFreqScale), .1, iNashvilleUp, iNashvilleAmp)
          endif

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// Eastern phoebe (Sayornis phoebe)
// https://en.wikipedia.org/wiki/Eastern_phoebe
// Habitat: urban, woodlands, especially near streams, avoid open land
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_eastern_phoebe, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
iPhoebe1  =         ftgenonce(0, 0, -1000, 7, 0, 300, .3, 50, .5, 200, .4, 150, .8, 50, .7, 50, 1, 150, .9, 50, 0)
iPhoebe2  =         ftgenonce(0, 0, -1000, 7, 0, 50, 1, 950, 0)
iPhoebe3  =         ftgenonce(0, 0, -1000, 7, 0, 100, .4, 700, 1, 200, .1)
iPhoebe4  =         ftgenonce(0, 0, -1000, 7, 1, 50, .7, 950, 0)
iPhoebeAmp =         ftgenonce(0, 0, -1000, 7, 0, 100, 1, 900, 0)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_eastern_phoebe-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_osc", 0, (.225 * iDurRand), SchannelName, (3000 * iFreqScale), (1300 * iFreqScale), .3, iPhoebe1, giAvesMainAmp)
          schedulek("_Aves_osc", (.35 * iDurRand), (.12 * iDurRand), SchannelName, (3000 * iFreqScale), \
                      (500 * iFreqScale), .1, iPhoebe2, iPhoebeAmp)
          schedulek("_Aves_osc", (.4 * iDurRand), (.1 * iDurRand), SchannelName, (3000 * iFreqScale), (1500 * iFreqScale), .2, iPhoebe3, iPhoebeAmp)
          schedulek("_Aves_osc", (.55 * iDurRand), (.05 * iDurRand), SchannelName, (3000 * iFreqScale), \
                      (1400 * iFreqScale), .2, iPhoebe4, iPhoebeAmp)
          endif

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// Painted bunting (Passerina ciris)
// https://en.wikipedia.org/wiki/Painted_bunting
// Habitat: woodlands edges, thickets, brush/scrubs (near rivers)
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_painted_bunting, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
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

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_painted_bunting-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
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

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// Western flycatcher, either pacific-slope or cordilleran (Empidonax difficilis)
// https://en.wikipedia.org/wiki/Pacific-slope_flycatcher
// Habitat: woods and forests (coniferous or deciduous)
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_western_flycatcher, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
iFlycatcher1 =         ftgenonce(0, 0, -1000, 7, 0, 100, .1, 100, .4, 750, .1, 50, 0)
iFlycatcher2 =         ftgenonce(0, 0, -1000, 7, .5, 250, 1, 250, 0, 100, 0, 350, .3, 50, .6)
iFlycatcherAmp1 =         ftgenonce(0, 0, -1000, 7, 0, 100, .2, 100, .1, 100, 1, 600, 1, 100, 0)
iFlycatcherAmp2 =         ftgenonce(0, 0, -1000, 7, 0, 100, 1, 100, 1, 300, .1, 100, .1, 300, 1, 100, 0)

// Create partial harmonic amp ftables
iFlycatcherHarm =         ftgenonce(0, 0, 4, 2, 1, .02, .1, .01)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_western_flycatcher-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_oscbank", 0, (.2 * iDurRand), SchannelName, (2000 * iFreqScale), (2200 * iFreqScale), .2, \
                      iFlycatcher1, iFlycatcherAmp1, iFlycatcherHarm)
          schedulek("_Aves_oscbank", (.3 * iDurRand), (.2 * iDurRand), SchannelName, (2000 * iFreqScale), \
                      (1100 * iFreqScale), .2, iFlycatcher2, iFlycatcherAmp2, iFlycatcherHarm)
          endif

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// Bachman\s sparrow (Peucaea aestivalis)
// https://en.wikipedia.org/wiki/Bachman%27s_sparrow
// Habitat: areas with dense undergrowth, scrubs, open pine forests
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_bachmans_sparrow, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
iSparrow1 =         ftgenonce(0, 0, -1000, 7, 1, 100, .5, 800, .5, 100, 0)
iSparrowUp =         ftgenonce(0, 0, -1000, 7, .1, 350, 0, 650, 1)
iSparrowDown =         ftgenonce(0, 0, -1000, 7, 1, 400, .5, 600, 0)
iSparrowLast =         ftgenonce(0, 0, -1000, 7, 1, 250, 0, 500, .4, 250, .5)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_bachmans_sparrow-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_osc", 0, (.51 * iDurRand), SchannelName, (4900 * iFreqScale), (200 * iFreqScale), .3, iSparrow1, giAvesMainAmp)
          schedulek("_Aves_osc", (.52 * iDurRand), (.015 * iDurRand), SchannelName, (3800 * iFreqScale), \
                      (200 * iFreqScale), .1, iSparrowUp, giAvesMainAmp)
          schedulek("_Aves_osc", (.52 * iDurRand), (.015 * iDurRand), SchannelName, (3750 * iFreqScale), \
                      (250 * iFreqScale), .1, iSparrowUp, giAvesMainAmp)
          schedulek("_Aves_osc", (.54 * iDurRand), (.015 * iDurRand), SchannelName, (3600 * iFreqScale), \
                      (300 * iFreqScale), .1, iSparrowUp, giAvesMainAmp)
          schedulek("_Aves_osc", (.56 * iDurRand), (.015 * iDurRand), SchannelName, (3500 * iFreqScale), \
                      (250 * iFreqScale), .1, iSparrowUp, giAvesMainAmp)
          schedulek("_Aves_osc", (.58 * iDurRand), (.015 * iDurRand), SchannelName, (3400 * iFreqScale), \
                      (200 * iFreqScale), .1, iSparrowUp, giAvesMainAmp)
          schedulek("_Aves_osc", (.6 * iDurRand), (.015 * iDurRand), SchannelName, (3200 * iFreqScale), \
                      (200 * iFreqScale), .1, iSparrowUp, giAvesMainAmp)
          schedulek("_Aves_osc", (.62 * iDurRand), (.015 * iDurRand), SchannelName, (3800 * iFreqScale), \
                      (100 * iFreqScale), .1, iSparrowUp, giAvesMainAmp)

kIndex    =         0
          while (kIndex <7) do
          schedulek("_Aves_osc", ((.65 + kIndex * .15) * iDurRand), (.07 * iDurRand), SchannelName, \
                      (3000 * iFreqScale), (750 * iFreqScale), .2, iSparrowUp, giAvesMainAmp)
          schedulek("_Aves_osc", ((.73 + kIndex * .15) * iDurRand), (.03 * iDurRand), SchannelName, \
                      (5200 * iFreqScale), (1000 * iFreqScale), .1, iSparrowDown, giAvesMainAmp)
kIndex    +=        1
          od

kIndex    =         0
          while (kIndex <5) do
          schedulek("_Aves_osc", ((2.8 + .1 * kIndex) * iDurRand), (.06 * iDurRand), SchannelName, \
                      (4000 * iFreqScale), (1700 * iFreqScale), .1, giAvesRampUp, giAvesMainAmp)
          schedulek("_Aves_osc", ((2.87 + .1 * kIndex) * iDurRand), (.01 * iDurRand), SchannelName, \
                      (5200 * iFreqScale), (0 * iFreqScale), .2, giAvesRampUp, giAvesMainAmp)
kIndex    +=        1
          od

kIndex    =         0
          while (kIndex <6) do
          schedulek("_Aves_osc", ((3.4 + .2 * kIndex) * iDurRand), (.15 * iDurRand), SchannelName, \
                      (3000 * iFreqScale), (1000 * iFreqScale), .2, iSparrowLast, giAvesMainAmp)
kIndex    +=        1
          od
          endif

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// Cedar waxwing (Bombycilla cedrorum)
// https://en.wikipedia.org/wiki/Cedar_waxwing
// Habitat: edge of woods, open forest
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_cedar_waxwing, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
iCedar1   =         ftgenonce(0, 0, -1000, 7, 0, 250, .7, 450, 1, 200, 1, 100, .2)
iCedarAmp =         ftgenonce(0, 0, -1000, 7, 0, 200, 1, 200, 1, 600, 0)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_cedar_waxwing-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_osc", 0, (.5 * iDurRand), SchannelName, (6000 * iFreqScale), (800 * iFreqScale), .2, iCedar1, iCedarAmp)
          endif

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// Baird's sparrow (Centronyx bairdii)
// https://en.m.wikipedia.org/wiki/Baird%27s_sparrow
// Habitat: grassland, prairie
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_bairds_sparrow, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
iSparrowEnd =         ftgenonce(0, 0, -1000, 7, 0, 250, 1, 250, 0, 250, 1, 250, 0)
iSparrowStart =         ftgenonce(0, 0, -1000, 7, .5, 50, 1, 50, 0, 50, 1, 50, 0, 50, 1, 50, 0, 50, 1, 50, 0, 50, 1, \
                      50, 0, 50, 1, 50, 0, 50, 1, 50, 0, 50, 1, 50, 0, 50, 1, 50, 0, 50, 1, 50, 0)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_bairds_sparrow-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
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

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// Kentucky warbler (Geothlypis formosa)
// https://en.wikipedia.org/wiki/Kentucky_warbler
// Habitat: Deciduous forest
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_kentucky_warbler, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
iKentuckyStart =         ftgenonce(0, 0, -1000, 7, .3, 500, 1, 500, 0)
iKentuckyDown =         ftgenonce(0, 0, -1000, 7, .9, 100, 1, 900, 0)
iKentuckyTrill =         ftgenonce(0, 0, -1000, 7, 1, 250, 0, 250, 0, 250, 1, 250, 0)

// Create partial harmonic amp ftables
iKentuckyHarm0 =         ftgenonce(0, 0, 2, 2, 1, .03)
iKentuckyHarm1 =         ftgenonce(0, 0, 2, 2, 1, .01)
iKentuckyHarm2 =         ftgenonce(0, 0, 2, 2, 1, .1)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_kentucky_warbler-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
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

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// (eastern?) Rufous-sided towhee (Pipilo erythrophthalmus)
// https://en.wikipedia.org/wiki/Eastern_towhee
// Habitat: brushy areas
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_rufous_towhee, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
iTowhee1  =         ftgenonce(0, 0, -1000, 7, .1, 20, .05, 20, .15, 20, .05, 20, .2, 20, .04, 20, .25, 20, .03, 20, \
                      .3, 20, .02, 20, .35, 20, .01, 20, .4, 20, 0, 20, .45, 20, 0, 20, .5, 20, 0, 20, .5, 440, 1, \
                      200, 0)
iTowhee2  =         giAvesRampUp
iTowhee3  =         giAvesRampDown
iTowheeVol =         ftgenonce(0, 0, -10, -2, .1, .09, .1, .09, .08, .08, .07, .06, .05, .03)

// Create partial harmonic amp ftables
iTowheeHarm =         ftgenonce(0, 0, -3, 2, .03, 1, .03)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_rufous_towhee-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_oscbank", 0, (.13 * iDurRand), SchannelName, (1400 * iFreqScale), (1100 * iFreqScale), .2, \
                      iTowhee1, giAvesMainAmp, iTowheeHarm)
          schedulek("_Aves_oscbank", (.2 * iDurRand), (.13 * iDurRand), SchannelName, (1400 * iFreqScale), \
                      (1100 * iFreqScale), .2, iTowhee1, giAvesMainAmp, iTowheeHarm)
          schedulek("_Aves_oscbank", (.35 * iDurRand), (.13 * iDurRand), SchannelName, (1400 * iFreqScale), \
                      (1100 * iFreqScale), .2, iTowhee1, giAvesMainAmp, iTowheeHarm)
          schedulek("_Aves_oscbank", (.5 * iDurRand), (.1 * iDurRand), SchannelName, (1400 * iFreqScale), \
                      (1100 * iFreqScale), .2, iTowhee1, giAvesMainAmp, iTowheeHarm)

kIndex    =         0
          while (kIndex <10) do
          schedulek("_Aves_osc", ((.63 + .065 * kIndex) * iDurRand), (.01 * iDurRand), SchannelName, \
                      (5100 * iFreqScale), (2000 * iFreqScale), tab(kIndex, iTowheeVol, 0), iTowhee2, giAvesMainAmp)
          schedulek("_Aves_osc", ((.645 + .065 * kIndex) * iDurRand), (.01 * iDurRand), SchannelName, \
                      (5100 * iFreqScale), (1600 * iFreqScale), tab(kIndex, iTowheeVol, 0), iTowhee2, giAvesMainAmp)
          schedulek("_Aves_osc", ((.66 + .065 * kIndex) * iDurRand), (.01 * iDurRand), SchannelName, \
                      (5100 * iFreqScale), (1000 * iFreqScale), tab(kIndex, iTowheeVol, 0), iTowhee2, giAvesMainAmp)
          schedulek("_Aves_osc", ((.68 + .065 * kIndex) * iDurRand), (.01 * iDurRand), SchannelName, \
                      (3000 * iFreqScale), (1200 * iFreqScale), tab(kIndex, iTowheeVol, 0), iTowhee3, giAvesMainAmp)
kIndex    +=        1
          od
          endif

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// Prothonotary warbler (Protonotaria citrea)
// https://en.wikipedia.org/wiki/Prothonotary_warbler
// Habitat: deciduous forest (hardwood swamps)
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_prothonotary, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
iPro1     =         ftgenonce(0, 0, -1000, 7, .1, 200, 0, 800, 1)
iPro2     =         giAvesRampUp
iProAmp   =         ftgenonce(0, 0, -1000, 7, 0, 200, 1, 200, .5, 600, 0)

// default values
iFreq1    =         3000 * iFreqScale
iFreq2    =         4000 * iFreqScale
iFM1      =         3000 * iFreqScale
iFM2      =         2500 * iFreqScale
iDur1     =         .08 * iDurRand
iDur2     =         .05 * iDurRand

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_prothonotary-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_osc", 0, iDur1, SchannelName, iFreq1, iFM1, .05, iPro1, iProAmp)
          schedulek("_Aves_osc", (.09 * iDurRand), iDur2, SchannelName, iFreq2, iFM2, .06, iPro2, giAvesAmp)
          schedulek("_Aves_osc", (.2 * iDurRand), iDur1, SchannelName, iFreq1, iFM1, .1, iPro1, iProAmp)
          schedulek("_Aves_osc", (.3 * iDurRand), iDur2, SchannelName, iFreq2, iFM2, .1, iPro2, giAvesAmp)
          schedulek("_Aves_osc", (.5 * iDurRand), iDur1, SchannelName, iFreq1, iFM1, .15, iPro1, iProAmp)
          schedulek("_Aves_osc", (.59 * iDurRand), iDur2, SchannelName, iFreq2, iFM2, .16, iPro2, giAvesAmp)
          schedulek("_Aves_osc", (.78 * iDurRand), iDur1, SchannelName, iFreq1, iFM1, .2, iPro1, iProAmp)
          schedulek("_Aves_osc", (.87 * iDurRand), iDur2, SchannelName, iFreq2, iFM2, .19, iPro2, giAvesAmp)
          schedulek("_Aves_osc", (1.04 * iDurRand), iDur1, SchannelName, iFreq1, iFM1, .2, iPro1, iProAmp)
          schedulek("_Aves_osc", (1.13 * iDurRand), iDur2, SchannelName, iFreq2, iFM2, .16, iPro2, giAvesAmp)
          schedulek("_Aves_osc", (1.27 * iDurRand), iDur1, SchannelName, iFreq1, iFM1, .15, iPro1, iProAmp)
          schedulek("_Aves_osc", (1.36 * iDurRand), iDur2, SchannelName, iFreq2, iFM2, .1, iPro2, giAvesAmp)
          schedulek("_Aves_osc", (1.54 * iDurRand), iDur1, SchannelName, iFreq1, iFM1, .1, iPro1, iProAmp)
          schedulek("_Aves_osc", (1.63 * iDurRand), iDur2, SchannelName, iFreq2, iFM2, .06, iPro2, giAvesAmp)
          endif

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// Audubon's warbler (Setophaga auduboni)
// https://en.wikipedia.org/wiki/Audubon%27s_warbler
// Habitat: Coniferous and mixed woodland
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_audubons_warbler, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
iAudubon1 =         ftgenonce(0, 0, -1000, 7, .1, 500, 1, 500, 0)
iAudubonEnd =         ftgenonce(0, 0, -1000, 7, 0, 150, 1, 300, .9, 50, 0, 50, 1, 450, .9, 100, .1)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_audubons_warbler-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_osc", 0, (.04 * iDurRand), SchannelName, (2400 * iFreqScale), (200 * iFreqScale), .05, giAvesRampDown, giAvesAmp)
          schedulek("_Aves_osc", (.08 * iDurRand), (.03 * iDurRand), SchannelName, (3200 * iFreqScale), \
                      (200 * iFreqScale), .1, giAvesRampUp, giAvesAmp)
          schedulek("_Aves_osc", (.15 * iDurRand), (.04 * iDurRand), SchannelName, (2500 * iFreqScale), \
                      (300 * iFreqScale), .15, giAvesRampUp, giAvesAmp)
          schedulek("_Aves_osc", (.22 * iDurRand), (.04 * iDurRand), SchannelName, (2300 * iFreqScale), \
                      (600 * iFreqScale), .15, giAvesRampDown, giAvesAmp)
          schedulek("_Aves_osc", (.27 * iDurRand), (.03 * iDurRand), SchannelName, (3500 * iFreqScale), \
                      (400 * iFreqScale), .2, giAvesRampUp, giAvesAmp)
          schedulek("_Aves_osc", (.31 * iDurRand), (.04 * iDurRand), SchannelName, (2300 * iFreqScale), \
                      (1200 * iFreqScale), .1, giAvesRampUp, giAvesAmp)
          schedulek("_Aves_osc", (.38 * iDurRand), (.05 * iDurRand), SchannelName, (2300 * iFreqScale), \
                      (1200 * iFreqScale), .15, giAvesRampDown, giAvesAmp)
          schedulek("_Aves_osc", (.47 * iDurRand), (.02 * iDurRand), SchannelName, (3200 * iFreqScale), \
                      (800 * iFreqScale), .25, giAvesRampUp, giAvesAmp)
          schedulek("_Aves_osc", (.5 * iDurRand), (.08 * iDurRand), SchannelName, (2400 * iFreqScale), (600 * iFreqScale), .2, iAudubon1, giAvesAmp)
          schedulek("_Aves_osc", (.6 * iDurRand), (.02 * iDurRand), SchannelName, (2200 * iFreqScale), \
                      (400 * iFreqScale), .1, giAvesRampUp, giAvesAmp)
          schedulek("_Aves_osc", (.63 * iDurRand), (.07 * iDurRand), SchannelName, (2400 * iFreqScale), \
                      (1400 * iFreqScale), .15, giAvesRampDown, giAvesAmp)
          schedulek("_Aves_osc", (.72 * iDurRand), (.03 * iDurRand), SchannelName, (3000 * iFreqScale), \
                      (800 * iFreqScale), .2, giAvesRampUp, giAvesAmp)
          schedulek("_Aves_osc", (.75 * iDurRand), (.03 * iDurRand), SchannelName, (2500 * iFreqScale), \
                      (400 * iFreqScale), .1, iAudubon1, giAvesAmp)
          schedulek("_Aves_osc", (.8 * iDurRand), (.01 * iDurRand), SchannelName, (2300 * iFreqScale), \
                      (100 * iFreqScale), .05, giAvesRampUp, giAvesAmp)
          schedulek("_Aves_osc", (.81 * iDurRand), (.06 * iDurRand), SchannelName, (2200 * iFreqScale), \
                      (1400 * iFreqScale), .15, giAvesRampDown, giAvesAmp)
          schedulek("_Aves_osc", (.9 * iDurRand), (.03 * iDurRand), SchannelName, (3100 * iFreqScale), \
                      (800 * iFreqScale), .1, giAvesRampUp, giAvesAmp)
          schedulek("_Aves_osc", (.95 * iDurRand), (.07 * iDurRand), SchannelName, (2800 * iFreqScale), \
                      (800 * iFreqScale), .15, iAudubon1, giAvesAmp)
          schedulek("_Aves_osc", (1.04 * iDurRand), (.06 * iDurRand), SchannelName, (2400 * iFreqScale), \
                      (1000 * iFreqScale), .1, giAvesRampDown, giAvesAmp)
          schedulek("_Aves_osc", (1.11 * iDurRand), (.14 * iDurRand), SchannelName, (3100 * iFreqScale), \
                      (900 * iFreqScale), .25, iAudubonEnd, giAvesAmp)
          schedulek("_Aves_osc", (1.27 * iDurRand), (.12 * iDurRand), SchannelName, (3200 * iFreqScale), \
                      (800 * iFreqScale), .2, iAudubonEnd, giAvesAmp)
          endif

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// Lark bunting (Calamospiza melanocorys)
// https://en.wikipedia.org/wiki/Lark_bunting
// Habitat: grassland, prairie
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_lark_bunting, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
iBunting1 =         ftgenonce(0, 0, -1000, 7, 0, 60, .8, 60, 0, 60, .85, 60, .05, 120, .9, 60, .1, 60, .95, 60, .2, \
                      60, 1, 60, .2, 60, 1, 60, .2, 60, 1, 60, .2, 100, 1)
iBunting2 =         ftgenonce(0, 0, -1000, 7, 0, 50, .8, 50, 0, 50, .85, 50, 0, 50, .9, 50, 0, 50, .95, 50, 0, 50, 1, \
                      50, 0, 50, 1, 50, 0, 50, 1, 50, 0, 50, 1, 50, 0, 50, 1, 50, 0, 50, 1, 50, 0)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_lark_bunting-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_osc", 0, (.03 * iDurRand), SchannelName, (1800 * iFreqScale), (100 * iFreqScale), .1, giAvesRampUp, giAvesAmp)
          schedulek("_Aves_osc", (.1 * iDurRand), (.12 * iDurRand), SchannelName, (1700 * iFreqScale), \
                      (400 * iFreqScale), .2, giAvesRampUp, giAvesAmp)

kIndex    =         0
          while (kIndex <7) do
          schedulek("_Aves_osc", ((.3 + .2 * kIndex) * iDurRand), (.03 * iDurRand), SchannelName, (4100 * iFreqScale), \
                      (500 * iFreqScale), .15, giAvesRampDown, giAvesAmp)
          schedulek("_Aves_osc", ((.35 + .2 * kIndex) * iDurRand), (.05 * iDurRand), SchannelName, \
                      (2000 * iFreqScale), (400 * iFreqScale), .2, giAvesRampDown, giAvesAmp)
          schedulek("_Aves_osc", ((.41 + .2 * kIndex) * iDurRand), (.03 * iDurRand), SchannelName, \
                      (1800 * iFreqScale), (100 * iFreqScale), .1, giAvesRampUp, giAvesAmp)
kIndex    +=        1
          od

          schedulek("_Aves_osc", (1.67 * iDurRand), (.23 * iDurRand), SchannelName, (6000 * iFreqScale), \
                      (600 * iFreqScale), .15, iBunting1, giAvesAmp)
          schedulek("_Aves_osc", (1.995 * iDurRand), (.28 * iDurRand), SchannelName, (6000 * iFreqScale), \
                      (600 * iFreqScale), .15, iBunting2, giAvesAmp)
          endif

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// Eastern bluebird (Sialia sialis)
// https://en.wikipedia.org/wiki/Eastern_bluebird
// Habitat: open country near trees, sparse ground cover
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_eastern_bluebird, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
iBluebird1 =         ftgenonce(0, 0, -1000, 7, .6, 100, 1, 100, 0, 50, 1, 50, 0, 50, 1, 50, 0, 50, 1, 50, 0, 250, 1, 250, 0)
iBluebird2 =         ftgenonce(0, 0, -1000, 7, 0, 500, 1, 500, 0)
iBluebird3 =         ftgenonce(0, 0, -1000, 7, .5, 100, 1, 100, 0, 150, 1, 150, 0, 150, 1, 150, 0, 150, 1, 50, .5)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_eastern_bluebird-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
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

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// Chuck-will's-widow (Antrostomus carolinensis)
// https://en.wikipedia.org/wiki/Chuck-will%27s-widow
// Habitat: near swamps, rocky uplands and pine woods
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_wills_widow, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
iWidow1   =         ftgenonce(0, 0, -1000, 7, 0, 100, .1, 150, 1, 250, .3, 300, .7, 200, 0)
iWidow2   =         ftgenonce(0, 0, -1000, 7, .2, 300, 1, 200, .3, 100, .7, 300, .1, 100, 0)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_wills_widow-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_osc", 0, (.03 * iDurRand), SchannelName, (1000 * iFreqScale), (800 * iFreqScale), .1, giAvesRampDown, giAvesAmp)
          schedulek("_Aves_osc", (.27 * iDurRand), (.2 * iDurRand), SchannelName, (1000 * iFreqScale), (1000 * iFreqScale), .2, iWidow1, giAvesAmp)
          schedulek("_Aves_osc", (.51 * iDurRand), (.29 * iDurRand), SchannelName, (900 * iFreqScale), (1100 * iFreqScale), .2, iWidow2, giAvesAmp)
          endif

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// Blue gray gnatcatcher (Polioptila caerulea)
// https://en.wikipedia.org/wiki/Blue-gray_gnatcatcher
// Habitat: open deciduous woods, shrubland
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_blue_gray_gnatcatcher, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
iGnat1    =         ftgenonce(0, 0, -1000, 7, 0, 150, 1, 600, .8, 150, 1, 100, .7)
iGnat2    =         ftgenonce(0, 0, -1000, 7, 0, 250, 1, 500, .7, 250, 0)

// Create partial harmonic amp ftables
iGnatHarm1 =         ftgenonce(0, 0, -3, 2, .4, 1, .1)
iGnatHarm2 =         ftgenonce(0, 0, -3, 2, .4, 1, .2)
iGnatHarm3 =         ftgenonce(0, 0, -3, 2, .4, 1, .3)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_blue_gray_gnatcatcher-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_oscbank", 0, (.2 * iDurRand), SchannelName, (4000 * iFreqScale), (1000 * iFreqScale), .2, iGnat1, giAvesAmp, iGnatHarm1)
          schedulek("_Aves_oscbank", (.3 * iDurRand), (.13 * iDurRand), SchannelName, (4000 * iFreqScale), \
                      (800 * iFreqScale), .2, iGnat2, giAvesAmp, iGnatHarm2)
          schedulek("_Aves_oscbank", (.9 * iDurRand), (.25 * iDurRand), SchannelName, (4000 * iFreqScale), \
                      (800 * iFreqScale), .2, iGnat2, giAvesAmp, iGnatHarm3)
          schedulek("_Aves_oscbank", (1.3 * iDurRand), (.17 * iDurRand), SchannelName, (4000 * iFreqScale), \
                      (900 * iFreqScale), .2, iGnat1, giAvesAmp, iGnatHarm3)
          schedulek("_Aves_oscbank", (1.5 * iDurRand), (.17 * iDurRand), SchannelName, (4000 * iFreqScale), \
                      (700 * iFreqScale), .2, iGnat1, giAvesAmp, iGnatHarm3)
          schedulek("_Aves_oscbank", (1.7 * iDurRand), (.17 * iDurRand), SchannelName, (4000 * iFreqScale), \
                      (800 * iFreqScale), .2, iGnat2, giAvesAmp, iGnatHarm3)
          endif

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// Black-throated sparrow (Amphispiza bilineata)
// https://en.wikipedia.org/wiki/Black-throated_sparrow
// Habitat: arid desert hillsides, scrubland
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_black_throated_sparrow, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
iBlack1   =         ftgenonce(0, 0, -1000, 7, 0, 30, .7, 30, 0, 30, .75, 30, 0, 30, .8, 30, .05, 30, .85, 30, .1, 30, \
                      .9, 30, .1, 30, 1, 30, .1, 30, 1, 30, .1, 30, 1, 30, .1, 30, 1, 30, .1, 30, 1, 30, .1, 30, 1, \
                      30, .1, 30, 1, 30, .1, 30, 1, 30, .1, 30, 1, 30, .1, 30, 1, 30, 0, 30, .95, 30, 0, 40, .9)
iBlack2   =         ftgenonce(0, 0, -1000, 7, 0, 500, 1, 500, .2)
iBlackAmp1 =         ftgenonce(0, 0, -1000, 7, 0, 50, 1, 950, 0)
iBlackAmp2 =         ftgenonce(0, 0, -1000, 7, 0, 750, 1, 250, 0)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_black_throated_sparrow-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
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

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// Black-chinned sparrow (Spizella atrogularis)
// https://en.wikipedia.org/wiki/Black-chinned_sparrow
// Habitat: pine-juniper woodlands, other shrubland
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_black_chinned_sparrow, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
iChinUp1  =         giAvesRampUp
iChinUp2  =         ftgenonce(0, 0, -1000, 7, 0, 300, .2, 700, 1)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_black_chinned_sparrow-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_osc", 0, (.2 * iDurRand), SchannelName, (4200 * iFreqScale), (1000 * iFreqScale), .1, iChinUp1, giAvesAmp)
          schedulek("_Aves_osc", (.4 * iDurRand), (.09 * iDurRand), SchannelName, (3800 * iFreqScale), (2000 * iFreqScale), .1, iChinUp2, giAvesAmp)
          schedulek("_Aves_osc", (.65 * iDurRand), (.08 * iDurRand), SchannelName, (3900 * iFreqScale), \
                      (1700 * iFreqScale), .12, iChinUp2, giAvesAmp)
          schedulek("_Aves_osc", (.8 * iDurRand), (.08 * iDurRand), SchannelName, (3600 * iFreqScale), \
                      (2300 * iFreqScale), .13, iChinUp1, giAvesAmp)
          schedulek("_Aves_osc", (.9 * iDurRand), (.11 * iDurRand), SchannelName, (3100 * iFreqScale), \
                      (2800 * iFreqScale), .14, iChinUp1, giAvesAmp)
          schedulek("_Aves_osc", (1.05 * iDurRand), (.07 * iDurRand), SchannelName, (2900 * iFreqScale), \
                      (2700 * iFreqScale), .15, iChinUp1, giAvesAmp)
          schedulek("_Aves_osc", (1.14 * iDurRand), (.07 * iDurRand), SchannelName, (2900 * iFreqScale), \
                      (2700 * iFreqScale), .15, iChinUp1, giAvesAmp)
          schedulek("_Aves_osc", (1.22 * iDurRand), (.07 * iDurRand), SchannelName, (3000 * iFreqScale), \
                      (2300 * iFreqScale), .13, iChinUp1, giAvesAmp)
          schedulek("_Aves_osc", (1.29 * iDurRand), (.07 * iDurRand), SchannelName, (3200 * iFreqScale), \
                      (2000 * iFreqScale), .1, iChinUp1, giAvesAmp)
          schedulek("_Aves_osc", (1.37 * iDurRand), (.05 * iDurRand), SchannelName, (3200 * iFreqScale), \
                      (1500 * iFreqScale), .1, iChinUp1, giAvesAmp)
          schedulek("_Aves_osc", (1.44 * iDurRand), (.04 * iDurRand), SchannelName, (3400 * iFreqScale), \
                      (1000 * iFreqScale), .07, iChinUp1, giAvesAmp)
          schedulek("_Aves_osc", (1.5 * iDurRand), (.03 * iDurRand), SchannelName, (3600 * iFreqScale), \
                      (700 * iFreqScale), .05, iChinUp1, giAvesAmp)
          schedulek("_Aves_osc", (1.55 * iDurRand), (.03 * iDurRand), SchannelName, (3800 * iFreqScale), \
                      (300 * iFreqScale), .05, iChinUp1, giAvesAmp)
          schedulek("_Aves_osc", (1.59 * iDurRand), (.02 * iDurRand), SchannelName, (3900 * iFreqScale), \
                      (100 * iFreqScale), .03, iChinUp1, giAvesAmp)
          schedulek("_Aves_osc", (1.62 * iDurRand), (.01 * iDurRand), SchannelName, (3900 * iFreqScale), \
                      (100 * iFreqScale), .01, iChinUp1, giAvesAmp)
          schedulek("_Aves_osc", (1.64 * iDurRand), (.01 * iDurRand), SchannelName, (3900 * iFreqScale), \
                      (100 * iFreqScale), .01, iChinUp1, giAvesAmp)
          endif

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

// Gull colony
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
          opcode    m_aves_gull_colony, a, pJ
iAge, kTrig xin

// Create an internal trigger
          if (kTrig == -1) then
kPlay     init      1
          else
kPlay     =         kTrig
          endif

// Translate age to a frequency factor
iFreqScale init      linlin:i(iAge, 1.5, 1)

// duration randomness
iDurRand  init      (1 - rnd31(.01, 0))

// specific envelopes
iGullStart =         ftgenonce(0, 0, -1000, 7, 0, 100, 1, 100, .5, 200, .6, 200, .5, 400, 0)
iGullEnd  =         ftgenonce(0, 0, -1000, 7, 0, 50, 1, 50, .5, 800, .4, 100, 0)
iGull1    =         ftgenonce(0, 0, -1000, 7, 0, 100, 1, 200, .5, 500, .5, 200, 0)

// Create partial harmonic amp ftables
iGullHarm =         ftgenonce(0, 0, -7, 2, .1, 1, .1, .01, .09, .01, .01)

// Create the channel name for this bird
iUniqueID =         rnd31(32768, 0) + 32768
SchannelName =         strcat("m_aves_gull_colony-", sprintf("%f", iUniqueID))
          chn_a(SchannelName, 3)

// Schedule the audio generating instruments
          if (kPlay == 1) then
          schedulek("_Aves_oscbank", 0, (.8 * iDurRand), SchannelName, (1180 * iFreqScale), (1180 * iFreqScale), .08, \
                      iGullEnd, giAvesAmp, iGullHarm)
          schedulek("_Aves_oscbank", (1.25 * iDurRand), (.9 * iDurRand), SchannelName, (1180 * iFreqScale), \
                      (1180 * iFreqScale), .07, iGullEnd, giAvesAmp, iGullHarm)
          schedulek("_Aves_oscbank", (2.5 * iDurRand), (1.0 * iDurRand), SchannelName, (1050 * iFreqScale), \
                      (1050 * iFreqScale), .08, iGullEnd, giAvesAmp, iGullHarm)
          schedulek("_Aves_oscbank", (4.55 * iDurRand), (.05 * iDurRand), SchannelName, (1180 * iFreqScale), \
                      (1180 * iFreqScale), .06, iGullStart, giAvesAmp, iGullHarm)
          schedulek("_Aves_oscbank", (4.7 * iDurRand), (.1 * iDurRand), SchannelName, (1180 * iFreqScale), \
                      (1180 * iFreqScale), .08, iGullStart, giAvesAmp, iGullHarm)
          schedulek("_Aves_oscbank", (4.9 * iDurRand), (.1 * iDurRand), SchannelName, (1180 * iFreqScale), \
                      (1180 * iFreqScale), .09, iGullStart, giAvesAmp, iGullHarm)
          schedulek("_Aves_oscbank", (5.1 * iDurRand), (.1 * iDurRand), SchannelName, (1180 * iFreqScale), \
                      (1180 * iFreqScale), .1, iGull1, giAvesAmp, iGullHarm)
          schedulek("_Aves_oscbank", (5.2 * iDurRand), (.4 * iDurRand), SchannelName, (1050 * iFreqScale), \
                      (1050 * iFreqScale), .1, iGullEnd, giAvesAmp, iGullHarm)
          schedulek("_Aves_oscbank", (6.0 * iDurRand), (.8 * iDurRand), SchannelName, (1050 * iFreqScale), \
                      (1050 * iFreqScale), .1, iGullEnd, giAvesAmp, iGullHarm)
          schedulek("_Aves_oscbank", (7.2 * iDurRand), (1.8 * iDurRand), SchannelName, (1050 * iFreqScale), \
                      (1050 * iFreqScale), .1, iGullEnd, giAvesAmp, iGullHarm)
          endif

// Read and output the audio
aOut      =         chnget:a(SchannelName)
          chnclear(SchannelName)
          xout      aOut
kPlay     =         0
          endop

          instr     Play_birds
kKlick    init      1
aOut[]    init      40
kTrig[]   init      40
kTrig[1]  =         kKlick
kTrig[0]  =         delayk(kKlick, 3)
kTrig[2]  =         delayk(kKlick, 6)
kTrig[3]  =         delayk(kKlick, 9)
kTrig[4]  =         delayk(kKlick, 12)
kTrig[5]  =         delayk(kKlick, 15)
kTrig[6]  =         delayk(kKlick, 18)
kTrig[7]  =         delayk(kKlick, 21)
kTrig[8]  =         delayk(kKlick, 24)
kTrig[9]  =         delayk(kKlick, 27)
kTrig[10] =         delayk(kKlick, 30)
kTrig[11] =         delayk(kKlick, 33)
kTrig[12] =         delayk(kKlick, 36)
kTrig[13] =         delayk(kKlick, 39)
kTrig[14] =         delayk(kKlick, 42)
kTrig[15] =         delayk(kKlick, 45)
kTrig[16] =         delayk(kKlick, 48)
kTrig[17] =         delayk(kKlick, 51)
kTrig[18] =         delayk(kKlick, 54)
kTrig[19] =         delayk(kKlick, 57)
kTrig[20] =         delayk(kKlick, 61)
kTrig[21] =         delayk(kKlick, 64)
kTrig[22] =         delayk(kKlick, 67)
kTrig[23] =         delayk(kKlick, 70)
kTrig[24] =         delayk(kKlick, 73)
kTrig[25] =         delayk(kKlick, 76)
kTrig[26] =         delayk(kKlick, 79)
kTrig[27] =         delayk(kKlick, 82)
kTrig[28] =         delayk(kKlick, 85)
kTrig[29] =         delayk(kKlick, 88)
kTrig[30] =         delayk(kKlick, 91)
kTrig[31] =         delayk(kKlick, 94)
kTrig[32] =         delayk(kKlick, 97)
kTrig[33] =         delayk(kKlick, 100)
kTrig[34] =         delayk(kKlick, 103)
kTrig[35] =         delayk(kKlick, 106)
kTrig[36] =         delayk(kKlick, 109)
kTrig[37] =         delayk(kKlick, 112)
kTrig[38] =         delayk(kKlick, 115)
kTrig[39] =         delayk(kKlick, 118)

aOut[0]   =         m_aves_cassins_kingbird(1, kTrig[0])
aOut[1]   =         m_aves_orchard_oriole(1, kTrig[1])
aOut[2]   =         m_aves_chipping_sparrow(1, kTrig[2])
aOut[3]   =         m_aves_bobwhite(1, kTrig[3])
aOut[4]   =         m_aves_meadowlark(1, kTrig[4])
aOut[5]   =         m_aves_scissor_flycatcher(1, kTrig[5])
aOut[6]   =         m_aves_great_horned_owl(1, kTrig[6])
aOut[7]   =         m_aves_gray_warbler(1, kTrig[7])
aOut[8]   =         m_aves_yellow_warbler(1, kTrig[8])
aOut[9]   =         m_aves_black_stilt(1, kTrig[9])
aOut[10]  =         m_aves_chestnut_warbler(1, kTrig[10])
aOut[11]  =         m_aves_grasshopper_sparrow(1, kTrig[11])
aOut[12]  =         m_aves_swamp_sparrow(1, kTrig[12])
aOut[13]  =         m_aves_golden_sparrow(1, kTrig[13])
aOut[14]  =         m_aves_indigo_bunting(1, kTrig[14])
aOut[15]  =         m_aves_hooded_warbler(1, kTrig[15])
aOut[16]  =         m_aves_american_widgeon(1, kTrig[16])
aOut[17]  =         m_aves_louisiana_waterthrush(1, kTrig[17])
aOut[18]  =         m_aves_robin(1, kTrig[18])
aOut[19]  =         m_aves_solitary_vireo(1, kTrig[19])
aOut[20]  =         m_aves_pigeon_hawk(1, kTrig[20])
aOut[21]  =         m_aves_cerulean_warbler(1, kTrig[21])
aOut[22]  =         m_aves_nashville_warbler(1, kTrig[22])
aOut[23]  =         m_aves_eastern_phoebe(1, kTrig[23])
aOut[24]  =         m_aves_painted_bunting(1, kTrig[24])
aOut[25]  =         m_aves_western_flycatcher(1, kTrig[25])
aOut[26]  =         m_aves_bachmans_sparrow(1, kTrig[26])
aOut[27]  =         m_aves_cedar_waxwing(1, kTrig[27])
aOut[28]  =         m_aves_bairds_sparrow(1, kTrig[28])
aOut[29]  =         m_aves_kentucky_warbler(1, kTrig[29])
aOut[30]  =         m_aves_rufous_towhee(1, kTrig[30])
aOut[31]  =         m_aves_prothonotary(1, kTrig[31])
aOut[32]  =         m_aves_audubons_warbler(1, kTrig[32])
aOut[33]  =         m_aves_lark_bunting(1, kTrig[33])
aOut[34]  =         m_aves_eastern_bluebird(1, kTrig[34])
aOut[35]  =         m_aves_wills_widow(1, kTrig[35])
aOut[36]  =         m_aves_blue_gray_gnatcatcher(1, kTrig[36])
aOut[37]  =         m_aves_black_throated_sparrow(1, kTrig[37])
aOut[38]  =         m_aves_black_chinned_sparrow(1, kTrig[38])
aOut[39]  =         m_aves_gull_colony(1, kTrig[39])

// Sum the output and play
aPlay     =         aOut[0] + aOut[1] + aOut[2] + aOut[3] + aOut[4] + aOut[5] + aOut[6]  + aOut[7] + aOut[8] + aOut[9] + aOut[10] + aOut[11] + aOut[12] + aOut[13]  + aOut[14] + aOut[15] + aOut[16] + aOut[17] + aOut[18] + aOut[19]  + aOut[20] + aOut[21] + aOut[22] + aOut[23] + aOut[24] + aOut[25]  + aOut[26] + aOut[27] + aOut[28] + aOut[29] + aOut[30] + aOut[31]  + aOut[32] + aOut[33] + aOut[34] + aOut[35] + aOut[36] + aOut[37]  + aOut[38] + aOut[39]
          outs      aPlay*18, aPlay*18
kKlick    =         0
          endin

// SECT MAIN
// Control instrument, automating single instruments
          instr     Ctrl
          seed      0
// Set up the general control names
Span      =         ".Pan"
Svol      =         ".Volume"
Sreverb   =         ".Reverb"
Sdelay    =         ".Delay"
Sfx       =         ".Fx"
SrevSend  =         ".RevSend"
SdelSend  =         ".DelSend"
SfxSend   =         ".FxSend"

// Get global values
iQuarter  =         chnget:i("Global.Quarter")
iBar      =         iQuarter * 4
iPattern  =         chnget:i("Global.Pattern")
iSect     init      iBar * 18

// Strings control
kStringsVol init      1
          chnset(kStringsVol, "Strings.Volume")

// Mandolins control
kMandolinsVol init      1.5
          chnset(kMandolinsVol, "Mandolins.Volume")

// Bass controls
kBassVol  =         linseg:k(0, (20 * iQuarter + iSect * 3.4), 0, (iSect * .2), 1, (iSect * 2.4), 1)
          chnset(kBassVol, strcat("bass", Svol))

// Flute controls
// Set the FX channels
          chnset("Room", strcat("Flute", Sreverb))
          chnset("Dummy", strcat("Flute", Sdelay))
          chnset("Small", strcat("Flute", Sfx))
// Create the macro controls
kFluteWidth =         linseg:k(0, (20 * iQuarter + iSect * 4), 0, (iSect * .75), 1, (iSect * 1.75), 1, (iSect * .5), 0)
kFluteDepth =         linseg:k(0, (20 * iQuarter + iSect * 3.5), 0, (iSect * .5), 1, (iSect * 2.5), 1, (iSect * .5), 0)
kFluteVol =         linseg:k(1, (20 * iQuarter + iSect * 5.9), 1, (iSect * .2), .6, (iSect * .2), .3, (iSect * .2), 0)
// Set the controls
kFlute1Vol =         kFluteDepth * kFluteVol
kFlute2Vol =         1 * kFluteVol
kFlute3Vol =         kFluteDepth * kFluteVol
kFlute4Vol =         1 * kFluteVol
kFlute1Pan =         linlin:k(kFluteWidth, .5, 1)
kFlute2Pan =         linlin:k(kFluteWidth, .5, 0)
kFlute3Pan =         linlin:k(kFluteWidth, .5, 1)
kFlute4Pan =         linlin:k(kFluteWidth, .5, 0)
kFluteRev =         linlin:k(kFluteWidth, .3, .7)
kFluteDel init      0
kFluteFx  =         linlin:k(kFluteWidth, .2, .6)
// Send the controls
          chnset(kFlute1Vol, strcat("Flute1", Svol))
          chnset(kFlute2Vol, strcat("Flute2", Svol))
          chnset(kFlute3Vol, strcat("Flute3", Svol))
          chnset(kFlute4Vol, strcat("Flute4", Svol))
          chnset(kFlute1Pan, strcat("Flute1", Span))
          chnset(kFlute2Pan, strcat("Flute2", Span))
          chnset(kFlute3Pan, strcat("Flute3", Span))
          chnset(kFlute4Pan, strcat("Flute4", Span))
          chnset(kFluteRev, strcat("Flute1", SrevSend))
          chnset(kFluteRev, strcat("Flute2", SrevSend))
          chnset(kFluteRev, strcat("Flute3", SrevSend))
          chnset(kFluteRev, strcat("Flute4", SrevSend))
          chnset(kFluteDel, strcat("Flute1", SdelSend))
          chnset(kFluteDel, strcat("Flute2", SdelSend))
          chnset(kFluteDel, strcat("Flute3", SdelSend))
          chnset(kFluteDel, strcat("Flute4", SdelSend))
          chnset(kFluteFx, strcat("Flute1", SfxSend))
          chnset(kFluteFx, strcat("Flute2", SfxSend))
          chnset(kFluteFx, strcat("Flute3", SfxSend))
          chnset(kFluteFx, strcat("Flute4", SfxSend))

// Arp controls
// Set the FX channels
          chnset("Small", strcat("Arp", Sreverb))
          chnset("Delay", strcat("Arp", Sdelay))
          chnset("Dummy", strcat("Arp", Sfx))
// Set the macro controls
kArpVol   init      1                           // FIX
kArpWidth init      1
// Set the controls
kArp1Pan  =         linlin:k(kArpWidth, .5, 0)
kArp2Pan  =         linlin:k(kArpWidth, .5, 1)
kArpDelSend =         linlin:k(kArpWidth, .05, .25)
kArpRevSend =         linlin:k(kArpWidth, .1, .33)
kArpFxSend init      0
// Send the controls
          chnset(kArpVol, strcat("Arp1", Svol))
          chnset(kArpVol, strcat("Arp2", Svol))
          chnset(kArp1Pan, strcat("Arp1", Span))
          chnset(kArp2Pan, strcat("Arp2", Span))
          chnset(kArpRevSend, strcat("Arp1", SrevSend))
          chnset(kArpRevSend, strcat("Arp2", SrevSend))
          chnset(kArpDelSend, strcat("Arp1", SdelSend))
          chnset(kArpDelSend, strcat("Arp2", SdelSend))
          chnset(kArpFxSend, strcat("Arp1", SfxSend))
          chnset(kArpFxSend, strcat("Arp2", SfxSend))

// Drum controls
// set the fx channels
          chnset("Dummy", strcat("Rkick", Sreverb))
          chnset("Room", strcat("Kick", Sreverb))
          chnset("Small", strcat("Rim", Sreverb))
          chnset("Room", strcat("snare", Sreverb))
          chnset("Room", strcat("Hihat", Sreverb))
          chnset("Room", strcat("Click", Sreverb))
          chnset("Hall", strcat("Clave", Sreverb))
          chnset("Dummy", strcat("Rkick", Sdelay))
          chnset("Dummy", strcat("Kick", Sdelay))
          chnset("DoubleDly", strcat("Rim", Sdelay))
          chnset("DoubleDly", strcat("snare", Sdelay))
          chnset("Dummy", strcat("Hihat", Sdelay))
          chnset("Delay", strcat("Click", Sdelay))
          chnset("Dummy", strcat("Clave", Sdelay))
          chnset("Dummy", strcat("Rkick", Sfx))
          chnset("Dummy", strcat("Kick", Sfx))
          chnset("Dummy", strcat("Rim", Sfx))
          chnset("Small", strcat("snare", Sfx))
          chnset("Dummy", strcat("Hihat", Sfx))
          chnset("Dummy", strcat("Click", Sfx))
          chnset("Small", strcat("Clave", Sfx))
// Set macros
kDrumsDepth =         linseg:k(0, (20 * iQuarter + iSect * 4.5), 0, (iSect * .5), 1, (iSect * 1.5), 1, (iSect * .5), 0)
// Set controls
kFilter   =         kDrumsDepth
kDrumVol  init      1
kRimVol   =         linlin:k(kDrumsDepth, .5, 1)
kClickVol =         linlin:k(kDrumsDepth, .2, 1)
kHatVol   =         linlin:k(kDrumsDepth, .5, 1)
kRimRev   init      .1
kSnareRev init      .3
kHatRev   init      .5
kClickRev init      .1
kClaveRev =         linlin:k(kDrumsDepth, .02, .5)
kRimDel   =         linlin:k(kDrumsDepth, .3, .2)
kSnareDel init      .3
kClickDel init      .2
kSnareFx  init      .3
kClaveFx  =         linlin:k(kDrumsDepth, .6, .1)
// Send controls
          chnset(kFilter, "Drums.Filter")
          chnset(.5, strcat("Rkick", Span))
          chnset(.5, strcat("Kick", Span))
          chnset(.65, strcat("Rim", Span))
          chnset(.5, strcat("snare", Span))
          chnset(.7, strcat("Hihat", Span))
          chnset(randomh:k(.2, .8, (.5 / iQuarter)), strcat("Click", Span))
          chnset(.2, strcat("Clave", Span))
          chnset(kDrumVol, strcat("Rkick", Svol))
          chnset(kDrumVol, strcat("Kick", Svol))
          chnset(kRimVol, strcat("Rim", Svol))
          chnset(kDrumVol, strcat("snare", Svol))
          chnset(kHatVol, strcat("Hihat", Svol))
          chnset(kClickVol, strcat("Click", Svol))
          chnset(kDrumVol, strcat("Clave", Svol))
          chnset(0, strcat("Rkick", SrevSend))
          chnset(0, strcat("Kick", SrevSend))
          chnset(kRimRev, strcat("Rim", SrevSend))
          chnset(kSnareRev, strcat("snare", SrevSend))
          chnset(kHatRev, strcat("Hihat", SrevSend))
          chnset(kClickRev, strcat("Click", SrevSend))
          chnset(kClaveRev, strcat("Clave", SrevSend))
          chnset(0, strcat("Rkick", SdelSend))
          chnset(0, strcat("Kick", SdelSend))
          chnset(kRimDel, strcat("Rim", SdelSend))
          chnset(kSnareDel, strcat("snare", SdelSend))
          chnset(0, strcat("Hihat", SdelSend))
          chnset(kClickDel, strcat("Click", SdelSend))
          chnset(0, strcat("Clave", SdelSend))
          chnset(0, strcat("Rkick", SfxSend))
          chnset(0, strcat("Kick", SfxSend))
          chnset(0, strcat("Rim", SfxSend))
          chnset(kSnareFx, strcat("snare", SfxSend))
          chnset(0, strcat("Hihat", SfxSend))
          chnset(0, strcat("Click", SfxSend))
          chnset(kClaveFx, strcat("Clave", SfxSend))

// Wah controls
kWahVol   =         linseg:k(0, (20 * iQuarter + iSect * 2), 0, (iSect * .75), 1, (iSect * .25), 1, (iSect * 3.25), 1, (iSect * .75), 0)
          chnset(kWahVol, strcat("Wah", Svol))

// Pulse controls
kPulseVol =         linseg:k(0, (20 * iQuarter + iSect * 2), 0, (iSect * .5), 1, (iSect * 2.75), 1, (iSect * .75), 0)
          chnset(kPulseVol, strcat("Pulse", Svol))

// Brass controls
kBrassVol =         linseg:k(1, (20 * iQuarter + iSect * 5.75), 1, (iSect * .75), 0)
          chnset(kBrassVol, strcat("Brass", Svol))
          endin

// SECT MASTER and FX
// Master output instrument
          instr     Master
// Receive the audio
aInL, aInR m_sg_recv_s "Master", 1

// Output the audio
aOutL     =         aInL
aOutR     =         aInR
          outs      aOutL*18, aOutR*18
          endin

// Receive audio from one channel, pan it and send it
// p4 = StrackName p5 SinStrument
          instr     Receiver
// Read the instrument parameters
Strack    =         strget(p4)
Sinstrument =         strget(p5)

// Get the reverb, delay and fx channels
Sreverb   =         chnget:S(strcat(Sinstrument, ".Reverb"))
Sdelay    =         chnget:S(strcat(Sinstrument, ".Delay"))
Sfx       =         chnget:S(strcat(Sinstrument, ".Fx"))

// Create the tracks channels
Span      =         strcat(Strack, ".Pan")
Svol      =         strcat(Strack, ".Volume")
SrevSend  =         strcat(Strack, ".RevSend")
SdelSend  =         strcat(Strack, ".DelSend")
SfxSend   =         strcat(Strack, ".FxSend")
          chn_k(Span, 3)
          chn_k(Svol, 3)
          chn_k(SrevSend, 3)
          chn_k(SdelSend, 3)
          chn_k(SfxSend, 3)
kPan      =         chnget:k(Span)

// Receive and pan the audio
kVol      =         chnget:k(Svol)
aIn       =         m_sg_recv_m(Strack, 1)
aPanL, aPanR pan2      (aIn * kVol), kPan

// Now send the audio
kRevSend  =         chnget:k(SrevSend)
kDelSend  =         chnget:k(SdelSend)
kFxSend   =         chnget:k(SfxSend)
          m_sg_send_s((aPanL * kRevSend), (aPanR * kRevSend), Sreverb, 1)
          m_sg_send_s((aPanL * kDelSend), (aPanR * kDelSend), Sdelay, 1)
          m_sg_send_s((aPanL * kFxSend), (aPanR * kFxSend), Sfx, 1)

// Output the raw panned audio
          m_sg_send_s(aPanL, aPanR, "Master", 1)
          endin

// Dummy send instrument
          instr     Dummy
aInL, aInR m_sg_recv_s "Dummy", 1
          endin

// Long reverb
          instr     Hall
// Get the audio inputs
aInL, aInR m_sg_recv_s "Hall", 1
          denorm    aInL, aInR

// Set up the reverb
iPreDel   init      .04
iFeedback init      .98
iMix      init      1
iHighDamp init      5000
iLowDamp  init      200
iMod      init      1.3
aOutL, aOutR m_sg_reverb_s2s aInL, aInR, iPreDel, iFeedback, iMix, iHighDamp, iLowDamp, iMod

// Send the output
          m_sg_send_s(aOutL, aOutR, "Master", 1)
          endin

// Short room like reverb
          instr     Room
// Get the audio inputs
aInL, aInR m_sg_recv_s "Room", 1
          denorm    aInL, aInR

// Set up the reverb
iPreDel   init      .02
iFeedback init      .43
iMix      init      1
iHighDamp init      8000
iLowDamp  init      200
iMod      init      1.3
aOutL, aOutR m_sg_reverb_s2s aInL, aInR, iPreDel, iFeedback, iMix, iHighDamp, iLowDamp, iMod

// Send the output
          m_sg_send_s(aOutL, aOutR, "Master", 1)
          endin

// Small hall
          instr     Small
// Read the audio input
aInL, aInR m_sg_recv_s "Small", 1
          denorm    aInL, aInR

// Set up the reverb
iPreDel   init      .001
iFeedback init      .7
iMix      init      1
iHighDamp init      8000
iLowDamp  init      600
iMod      init      1.1
aOutL, aOutR m_sg_reverb_s2s aInL, aInR, iPreDel, iFeedback, iMix, iHighDamp, iLowDamp, iMod

// Output the audio
          m_sg_send_s(aOutL, aOutR, "Master", 1)
          endin

// Stereo delay
          instr     Delay
// Read the input
aInL, aInR m_sg_recv_s "Delay", 1

// Set up the delay
iQuarter  =         chnget:i("Global.Quarter")  // Length of quarter note
iDelTime  init      iQuarter * .75
iMaxDel   init      iQuarter
iFeedback init      .7
iMix      init      1
iHaas     init      .02
iLowDamp  init      900
iHighDamp init      12000
aOutL, aOutR m_sg_tennis_s aInL, aInR, iDelTime, iMaxDel, iFeedback, iMix, iHaas, iLowDamp, iHighDamp

// Output the delay
          m_sg_send_s(aOutL, aOutR, "Master", 1)
          endin

// Short doubler-like delay
          instr     DoubleDly
// Read the audio inputs
aInL, aInR m_sg_recv_s "DoubleDly", 1

// Setup the delay
iDelTime  init      .053
iMaxDel   init      .067
iFeedback init      .2
iMix      init      1
iHaas     init      .013
iLowDamp  init      200
iHighDamp init      3000
aOutL, aOutR m_sg_tennis_s aInL, aInR, iDelTime, iMaxDel, iFeedback, iMix, iHaas, iLowDamp, iHighDamp

// Output the audio
          m_sg_send_s(aOutL, aOutR, "Master", 1)
          endin

// SECT SEQUENCER
// Play a sequence to a given instrument
// p4 = Sinstrument p5 = StrackName p6 = SsequencerTable p7 = iBars
          instr     Player
          seed      0
// Read the instrument parameters
Sinstrument =         strget(p4)
Strack    =         strget(p5)
Stable    =         strget(p6)
iBars     init      p7
kTicks    init      iBars * chnget:i("Global.TicksPerBar")

// Start the receiver
          schedule("Receiver", 0, p3, Strack, Sinstrument)

// Set up the sequence table
          if filevalid(Stable) != 1 then
          exitnow
          endif
iSequence =         ftgenonce(0, 0, 0, -23, Stable)
iSeqLen   =         ftlen(iSequence) / 3 -1

// Now read the metronome and schedule events
kTickCount init      0
kSeqCount init      0
kFreq     init      0
kStart    init      0
kDur      init      0
kRandStart init      0
kRandDur  init      0
kTick     =         chnget:k("Global.Clock")
          if kTick != 0 then
// Reset the sequence
          if (kTickCount % kTicks) == 0 then
kTickCount =         0
kSeqCount =         0
kFreq     =         cpsmidinn:k(tab:k((kSeqCount * 3), iSequence, 0))
kStart    =         tab(((kSeqCount * 3) + 1), iSequence, 0)
kDur      =         tab(((kSeqCount * 3) + 2), iSequence, 0)
          endif

// Play an event
          if kSeqCount <= iSeqLen then
          if kStart == kTickCount then
kRandStart =         random:k(0, (chnget:i("Global.Tick") * .5))
kRandDur  =         ((kDur * chnget:i("Global.Tick")) - kRandStart - (random:k(0, chnget:i("Global.Tick") * .5)))
          schedulek(Sinstrument, kRandStart, kRandDur, Strack, kFreq)
kSeqCount +=        1
          if kSeqCount <= iSeqLen then
kFreq     =         cpsmidinn:k(tab:k((kSeqCount * 3), iSequence, 0))
kStart    =         tab(((kSeqCount * 3) + 1), iSequence, 0)
kDur      =         tab(((kSeqCount * 3) + 2), iSequence, 0)
          endif
          endif
          endif
kTickCount +=        1
          endif
          endin

// Play a drum sequence
// p4 = SinstrumentName p5 = StrackName p6 = SsequenceTable p7 = iBars
          instr     DrumSeq
// Read the instrument parameters
Sins      =         strget(p4)
Strack    =         strget(p5)
Sseq      =         strget(p6)
iBars     init      round:i(p7)

// Start the receiver
          schedule("Receiver", 0, p3, Strack, Strack)
// Length setup
iQuarter  =         chnget:i("Global.Quarter")
iPattern  init      iQuarter * 4 * iBars
iTicks    init      iBars * chnget:i("Global.TicksPerBar")
iLen      init      p3
iNumPatterns =         floor:i(iLen / iPattern)

// Set up the sequence
          if filevalid(Sseq) != 1 then
          exitnow
          endif
iSequence =         ftgenonce(0, 0, 0, -23, Sseq)
iSeqLen   =         ftlen(iSequence) / 3 -1

// Now read the metronome and schedule events
kTickCount init      0
kSeqCount init      0
kTotalCount init      0
kVel      init      0
kStart    init      0
kDur      init      0
kTick     =         chnget:k("Global.Clock")
          if kTick != 0 then
// Reset the sequence
          if (kTickCount % k(iTicks)) == 0 then
kTickCount =         0
kSeqCount =         0
kVel      =         tab:k(0, iSequence, 0)
kStart    =         tab:k(1, iSequence, 0)
kDur      =         tab:k(2, iSequence, 0)
kTotalCount +=        1
          if kTotalCount >k(iNumPatterns) then
          turnoff
          endif
          endif

// Play an event
          if kSeqCount <= iSeqLen then
          if kStart == kTickCount then
          schedulek(Sins, 0, (kDur * chnget:i("Global.Tick")), Strack, kVel)
kSeqCount +=        1
          if kSeqCount <= iSeqLen then
kVel      =         tab:k((kSeqCount * 3), iSequence, 0)
kStart    =         tab:k(((kSeqCount * 3) + 1), iSequence, 0)
kDur      =         tab:k(((kSeqCount * 3) + 2), iSequence, 0)
          endif
          endif
          endif
kTickCount +=        1
          endif
          endin

// Play a brass track
// p4 = SseqTable
          instr     BrassPlayer
          seed      0
// Read the instrument parameters
Stable    =         strget(p4)
iBars     init      chnget:i("Global.Pattern")
iTicks    init      iBars * chnget:i("Global.TicksPerBar")

// Set up the sequence table
          if filevalid(Stable) != 1 then
          exitnow
          endif
iSequence =         ftgenonce(0, 0, 0, -23, Stable)
iSeqLen   =         ftlen(iSequence) / 3 -1

// Now read the metronome and schedule events
kTickCount init      0
kSeqCount init      0
kFreq     init      0
kStart    init      0
kDur      init      0
kRandStart init      0
kRandDur  init      0
kTick     =         chnget:k("Global.Clock")
          if kTick != 0 then
// Reset the sequence
          if (kTickCount % k(iTicks)) == 0 then
kTickCount =         0
kSeqCount =         0
kFreq     =         tab:k(0, iSequence, 0)
kStart    =         tab:k(1, iSequence, 0)
kDur      =         tab:k(2, iSequence, 0)
          endif

// Play an event
          if kSeqCount <= iSeqLen then
          if kStart == kTickCount then
kRandStart =         random:k(0, (chnget:i("Global.Tick") * .5))
kRandDur  =         ((kDur * chnget:i("Global.Tick")) - kRandStart - (random:k(0, chnget:i("Global.Tick") * .5)))
          schedulek("Brasses", kRandStart, kRandDur, kFreq, 3)
kSeqCount +=        1
          if kSeqCount <= iSeqLen then
kFreq     =         tab:k((kSeqCount * 3), iSequence, 0)
kStart    =         tab:k(((kSeqCount * 3) + 1), iSequence, 0)
kDur      =         tab:k(((kSeqCount * 3) + 2), iSequence, 0)
          endif
          endif
          endif
kTickCount +=        1
          endif
          endin

// Play the xylophon
          instr     XyloPlay
// Get the timing info
kTick     =         chnget:k("Global.Clock")
iStepLen  init      6                           // 12 ticks per step
iTicksPerPattern init      iStepLen * 12

// The table of notes
iNotes    =         ftgenonce(0, 0, -6, -2, 60, 63, 65, 67, 70, 72)
iNumNotes =         ftlen(iNotes)
iLen      init      chnget:i("Global.Quarter") * .75

// Play the events
kTickCount init      0
kNoteIndex init      0
kNote     init      0
          if kTick != 0 then
          if kTickCount == iTicksPerPattern then
kTickCount =         0
          endif

          if (kTickCount % iStepLen) == 0 then
kNoteIndex =         (kNoteIndex + round:k(random:k(1, 3.9))) % iNumNotes
kNote     =         tab:k(kNoteIndex, iNotes, 0)
          schedulek("Xylo", 0, iLen, kNote)
          endif
kTickCount +=        1
          endif
          endin

// SECT INSTRUMENTS
// The quiet flute sound for the main line
// p4 = Strack p5 = iFreq
          instr     Flute
          seed      0
// Read the instrument parameters
Strack    =         strget(p4)
iFreq     init      p5

// Set up the envelopes and modulations
iAttack   init      random:i(.01, .03)
kAmpEnv   =         linseg:k(0, iAttack, 1, (p3 - iAttack - .03), 1, .03, 0) * .15
kLFOEnv   =         linseg:k(0, .3, 0, .4, 1, (p3 - .72), 1, .02, 0)
iLFOAmp   init      random:i(.005, .014)
kLFOFreq  =         rspline:k(5.5, 6.5, .2, .3)
iLFOPhase init      random:i(0, 1)
kVibLFO   =         oscil:k((iLFOAmp * kLFOEnv), kLFOFreq, -1, iLFOPhase) + 1

// Oscillators
aOsc1     =         mvclpf2(vco2((kAmpEnv * 4), (iFreq * kVibLFO), 0, .5, iLFOPhase), iFreq, 0)
aOsc2     =         oscil:a((kAmpEnv * .125), (iFreq * 2 * kVibLFO), -1, iLFOPhase)
aOscMix   =         aOsc1 + aOsc2

// Noise modulation
aNoise    =         butterlp(butterbp(noise(.3, 0), (iFreq * 1.5), iFreq), (iFreq * 1.5)) + 1
aOut      =         butterhp((aOscMix * aNoise), iFreq)
          m_sg_send_m(aOut, Strack, 1)
          endin

// Launch all flutes
          instr     LaunchFlutes
// Start the flutes
Splay     init      "Player"
Sins      =         "Flute"
iPattern  =         chnget:i("Global.Pattern")
          schedule(Splay, 0, p3, Sins, "Flute1", "main.3", iPattern)
          schedule(Splay, 0, p3, Sins, "Flute2", "main.2", iPattern)
          schedule(Splay, 0, p3, Sins, "Flute3", "main.1", iPattern)
          schedule(Splay, 0, p3, Sins, "Flute4", "main.0", iPattern)
          endin

// Play the long flute note
          instr     LongFlute
// Start the receivers again
Srec      =         "Receiver"
Sins      =         "Flute"
          schedule(Srec, 0, p3, "Flute1", Sins)
          schedule(Srec, 0, p3, "Flute2", Sins)
          schedule(Srec, 0, p3, "Flute3", Sins)
          schedule(Srec, 0, p3, "Flute4", Sins)

// Play the notes:
iLo       init      cpsmidinn(75)
iHi       init      cpsmidinn(84)
          schedule(Sins, 0, p3, "Flute1", iHi)
          schedule(Sins, .03, (p3 - .03), "Flute2", iLo)
          schedule(Sins, .05, (p3 - .05), "Flute3", iHi)
          schedule(Sins, .08, (p3 - .08), "Flute4", iLo)
          endin

// Soft brass for arpeggio
// p4 = Strack p5 = iFreq
          instr     Arp
          seed      0
// Read the instrument parameters
Strack    =         strget(p4)
iFreq     init      p5
iQuarter  =         chnget:i("Global.Quarter")  // Length of quarter note

// Create envelopes and modulations
iAttack   init      random:i(.02, .05)
kAmpEnv   =         linseg:k(0, iAttack, 1, (p3 - iAttack - .02), 1, .02, 0) * .04
kFilEnv   =         adsr:k(iAttack, (iQuarter * .5), 0, .02)

// Oscillators
iOscPhase init      random:i(0, 1)
aOsc1     =         vco2(kAmpEnv, iFreq, 0, .5, iOscPhase)
aOsc2     =         vco2((kAmpEnv * .8), (iFreq * 4), 4, .3)
aOscMix   =         aOsc1 + aOsc2

// Filter the audio
iLpfMin   =         limit:i(iFreq, 100, 300)
kCutoff   =         linlin:k(kFilEnv, iLpfMin, 4000)
aLpf      =         mvclpf3(aOscMix, kCutoff, .2)

// Output the audio
aOut      =         aLpf
          m_sg_send_m(aOut, Strack, 1)
          endin

// Launch all arps
          instr     LaunchArps
// Start all arp instruments
Splay     =         "Player"
Sins      =         "Arp"
iPattern  =         chnget:i("Global.Pattern")
          schedule(Splay, 0, p3, Sins, "Arp1", "arp.0", iPattern)
          schedule(Splay, 0, p3, Sins, "Arp2", "arp.1", iPattern)
          endin

// Single mandolin instrument
// p4 = Strack p5 = iFreq p6 = iPluckRate (note duration 1/8, 3/16, ...)
// p7 = iPan p8 = iRevSend p9 = iDelSend p10 = Svol
          instr     Mandolin
          seed      0
// Read the instrument parameters
Strack    init      p4
iFreq     init      p5 * random:i(.98, 1.02)
iPluckRate init      p6 * 4 * chnget:i("Global.Quarter") * random:i(.95, 1.05)
iPan      init      p7
iRevSend  init      p8
iDelSend  init      p9
SvolChannel =         strget(p10)
          chnset(1, strcat(Strack, ".Volume"))

// Envelope and modulation sources
iQuarter  =         chnget:i("Global.Quarter")
kVolFac   =         chnget:k(SvolChannel)
kAmpEnv   =         linseg:k(0, (iQuarter * 8), 1, (p3 - (iQuarter * 16)), 1, (iQuarter * 8), 0) * .03 * kVolFac
iExcPhase init      random:i(0, .3)
kExcFreq  =         (2 / iPluckRate) * (oscil:k(.01, .1, -1, iExcPhase) + 1)
kExcEnv   =         loopseg(kExcFreq, 0, 0, 0, .01, 1, .01, 0, .52, 0, .01, .75, .01, 0, .44, 0) * .3

// Exciter and waveguide
kGuideLpf =         linlin:k(kExcEnv, 12000, 18000)
iGuideFb  init      .97
aExc      =         noise(kExcEnv, 0)
aGuide    =         dcblock2(wguide1(aExc, iFreq, kGuideLpf, iGuideFb))

// Send the audio signal
iLpf      init      iFreq * 7
kHpf      =         rspline((iFreq * 2), (iFreq * 4), 1/(iQuarter * 8), 1/(iQuarter * 5))
aOut      =         butterhp(butterlp((aGuide * kAmpEnv), iLpf), kHpf)
          chnset(iPan, strcat(Strack, ".Pan"))
          chnset(iRevSend, strcat(Strack, ".RevSend"))
          chnset(iDelSend, strcat(Strack, ".DelSend"))
          chnset(0, strcat(Strack, ".FxSend"))
          m_sg_send_m(aOut, Strack, 1)
          endin

// Mandolin ensemble
// p4 = iMIDINote p5 iPluckRate p6 = iNumberOfVoices, p7 = Svol
          instr     Mandolins
          seed      0
// Read the instrument parameters
iFreq     init      cpsmidinn(p4)
iPluckRate init      p5
iNumVoices init      p6
Svol      =         strget(p7)

// Set up reverb and delay
iRevSend  init      2
iDelSend  init      .5
          chnset("Hall", "Mandolin.Reverb")
          chnset("Delay", "Mandolin.Delay")
          chnset("Dummy", "Mandolin.Fx")
iPanStep  init      1 / (iNumVoices - 1)
iPan      init      0
iIndex    init      0
          while iIndex < iNumVoices do
iOffset   =         random:i(0, .05)
Strack    =         sprintf("%s%d", "Mandolin", (iIndex + 1))
          schedule("Receiver", 0, p3, Strack, "Mandolin")
          schedule("Mandolin", iOffset, (p3 - iOffset), Strack, iFreq,  iPluckRate, iPan, iRevSend, iDelSend, Svol)
iPan      +=        iPanStep
iIndex    +=        1
          od
          endin

// Launch all mandolins
          instr     LaunchMandolins
// Basic setup
iQuarter  =         chnget:i("Global.Quarter")

// Set up volume envelopes
iLoopFreq init      1 / chnget:i("Global.Pattern")
iLow      init      .2
iMid      init      .5
iHigh     init      .8
kVol1     =         loopseg(iLoopFreq, 0, 0, iLow, 1, iMid, 5, iMid, 1, iHigh, 1, iHigh, 1, iMid, 7, iMid, 1, iLow, 1, iLow)
kVol2     =         loopseg(iLoopFreq, 0, 0, iHigh, 1, iMid, 5, iMid, 1, iLow, 1, iLow, 1, iMid, 7, iMid, 1, iHigh, 1, iHigh)
kVolFac   =         chnget:k("Mandolins.Volume")
          chnset((kVolFac * kVol1), "Mandolins.Vol1")
          chnset((kVolFac * kVol2), "Mandolins.Vol2")

// Start the mandolins
iPluckRate init      .125
iNumVoices init      8
          schedule("Mandolins", 0, p3, 72, .125, iNumVoices, "Mandolins.Vol1")
          schedule("Mandolins", 0, p3, 79, .125, iNumVoices, "Mandolins.Vol2")
          endin

// String instrument for droning
// p4 = iMIDINote p5 = Strack p6 = iPan
          instr     String
          seed      0
// Read the instrument parameters
iFreq     init      cpsmidinn(p4) * random:i(.99, 1.01)
Strack    =         strget(p5)
iPan      init      p6
iQuarter  init      chnget:i("Global.Quarter")

// Envelopes and modulations
Svol      =         strcat(Strack, ".Volume")
kVolFac   =         chnget:k(Svol)
kAmpEnv   =         linseg:k(0, (iQuarter * 8), 1, (p3 - (iQuarter * 12)), 1, (iQuarter * 4), 0) * .02 * kVolFac
kLFOFreq  =         rspline(1/(iQuarter * 6), 1/(iQuarter * 3), .08, .12)
kLFO      =         oscil:k(.5, kLFOFreq, -1) + .5
iMinVib   init      random:i(4, 5)
iMaxVib   init      random:i(6.5, 7.7)
iVibAmount init      random:i(.002, .004)
kVibFreq  =         rspline(iMinVib, iMaxVib, .06, .09)
kVibLFO   =         oscil:k(iVibAmount, kVibFreq, -1) + 1
kFiltLFO  =         oscil:k(.5, 1 / (iQuarter * 32), -1) + .5

// Waveguide
aExc      =         butterhp(butterlp((pinker() * kAmpEnv), 3000), iFreq)
kFreq     =         iFreq * kVibLFO
kGuideLpf =         linlin:k(kLFO, 1500, 2200)
iGuideFb  init      .98
aGuide    =         dcblock2(wguide1(aExc, kFreq, kGuideLpf, iGuideFb))

// Filtering
kFreq     =         linlin:k(kFiltLFO, 400, 4000)
kLevel    init      1
kQ        init      2
kS        init      1
iMode     init      6
aFilt     =         rbjeq(aGuide, kFreq, kLevel, kQ, kS, iMode)

// Pan and output the audio
aOut      =         aFilt
aOutL, aOutR pan2      aOut, iPan
          m_sg_send_s(aOutL, aOutR, "Master", 1)
iRevSend  init      .9
          m_sg_send_s((aOutL * iRevSend), (aOutR * iRevSend), "Hall", 1)
          endin

// Play a string ensembel
// p4 = iMIDINote p5 = Strack p7 = iNumberOfVoices
          instr     Strings
// Read the instrument parameters
iNote     init      p4
Strack    =         strget(p5)
iNumVoices init      p6

// Start the strings
iPan      init      0
iPanStep  =         1 / (iNumVoices - 1)
iIndex    init      0
          while iIndex < iNumVoices do
          schedule("String", 0, p3, iNote, Strack, iPan)
iPan      +=        iPanStep
iIndex    +=        1
          od
          endin

// Launch all the strings
          instr     LaunchStrings
// Create the volume automation
iQuarter  =         chnget:i("Global.Quarter")
iLoopFreq init      1 / chnget:i("Global.Pattern")
iLow      init      1/8
iMid      init      1/3
iHigh     init      3/4
kVol1     =         loopseg(iLoopFreq, 0, 0, iLow, 1, iMid, 2, iMid, .5, iLow, .5, iMid, 2, iMid, 1, iHigh, 1, iHigh, \
                      1, iMid, 2, iMid, 1, iLow, 1, iLow, 1, iMid, 2, iMid, 1, iLow, 1, iLow)
kVol2     =         loopseg(iLoopFreq, 0, 0, iMid, 1, iMid, 2, iMid, .5, iLow, .5, iLow, 2, iMid, 1, iLow, 1, iLow, 1, \
                      iMid, 2, iMid, 1, iHigh, 1, iHigh, 1, iMid, 2, iMid, 1, iMid, 1, iMid)
kVol3     =         loopseg(iLoopFreq, 0, 0, iHigh, 1, iMid, 2, iMid, .5, iHigh, .5, iMid, 2, iMid, 1, iMid, 1, iMid, \
                      1, iMid, 2, iMid, 1, iLow, 1, iLow, 1, iMid, 2, iMid, 1, iHigh, 1, iHigh)
kVolFac   =         chnget:k("Strings.Volume")
          chnset((kVolFac * kVol1), "Strings1.Volume")
          chnset((kVolFac * kVol2), "Strings2.Volume")
          chnset((kVolFac * kVol3), "Strings3.Volume")
          chnset((kVolFac * .2), "Strings4.Volume")

// Schedule the strings
iNumVoices init      6
          schedule("Strings", 0, p3, 60, "Strings1", iNumVoices)
          schedule("Strings", 0, p3, 55, "Strings2", iNumVoices)
          schedule("Strings", 0, p3, 65, "Strings3", iNumVoices)
          schedule("Strings", 0, p3, 36, "Strings4", (iNumVoices -2))
          endin

// The wah bubble drone
// p4 = iMIDINote
          instr     Wah
          seed      0
// Read the instrument parameters
iFreq     init      cpsmidinn(p4)

// Create envelopes and modulations
kVol      =         chnget:k("Wah.Volume")
iQuarter  init      chnget:i("Global.Quarter")
iLFOFreq  init      2 / iQuarter
iLFOWave  =         ftgenonce(0, 0, 4096, 7, 0, 3, 1, 3181, 1, 400, 0, 512, 0)
kLFO      =         expcurve(oscil:k(1, iLFOFreq, iLFOWave), 4)
iFiltWave =         ftgenonce(0, 0, 4096, 7, 0, 256, 1, 3840, 0)
kFiltLFO  =         oscil:k(1, iLFOFreq, iFiltWave)
kLpfFreq  =         randomh:k((iFreq * .5), (iFreq * 3), (2 / iQuarter))
kLpf      =         kLpfFreq + (kFiltLFO * kLpfFreq)
kDrive    =         randomh:k(.4, .85, (2 / iQuarter))

// Audio sources
aOsc1     =         vco2((kLFO), iFreq, 0)
aOsc2     =         vco2((kLFO * .7), (iFreq * 1.5), 0)
aOscMix   =         (aOsc1 + aOsc2) * kDrive

// Filtering and processing
iFold     init      .5
aLpf      =         mvclpf3(aOscMix, kLpf, .8)
aFold     =         butterhp(mirror:a(aLpf, -iFold, iFold), (iFreq * 3)) * .2 * kVol

// Output the audio
iDelSend  init      .2
iRevSend  init      .3
aOutL, aOutR hilbert   aFold
          m_sg_send_s((aOutL * iDelSend), (aOutR * iDelSend), "DoubleDly", 1)
          m_sg_send_s(aOutL, aOutR, "Master", 1)
          m_sg_send_s((aOutL * iRevSend), (aOutR * iRevSend), "Room", 1)
          endin

// Repeating pulse
// p4 = iMIDINote
          instr     Pulse
// Read the instrument parameters
iFreq     init      cpsmidinn(p4)

// Envelopes and modulation
kVol      =         chnget:k("Pulse.Volume")
iQuarter  init      chnget:i("Global.Quarter")
iLoopFreq init      1 / (iQuarter * 1.5)
kAmpEnv   =         loopseg(iLoopFreq, 0, 0, 0, .01, 1, .2, 1, .01, 0, .78, 0)

// Oscillators
aOsc1     =         oscil:a(kAmpEnv, iFreq, -1)
aOsc2     =         oscil:a((kAmpEnv * .7), (iFreq * 1.5), -1)
aOscMix   =         (aOsc1 + aOsc2) * .02 * kVol

// Pan and output the audio
aOutL, aOutR pan2      aOscMix, .6
          m_sg_send_s(aOutL, aOutR, "Master", 1)
          endin

// Bass instrument
// p4 = Strack p5 = iFreq
          instr     Bass
// Read the instrument parameters
Strack    =         strget(p4)
iFreq     init      p5 / 2
kVol      =         chnget:k("Bass.Volume")

// Create envelopes and modulations
kAmpEnv   =         expcurve(madsr:k(.0001, 1, 0, .1), 4)
kFiltEnv  =         expcurve(adsr:k(.0001, 1, 0, .05), 3)
kCutoff   =         linlin:k(kFiltEnv, (iFreq * 2), (iFreq * 9))
kPw       =         linlin:k(kAmpEnv, .92, .95)

// Oscillatoors
aOsc1     =         vco2(kAmpEnv, iFreq, 2, kPw, 0)
aOsc2     =         oscil:a(kAmpEnv, iFreq, -1)

// Filter and process
kFold     =         linlin:k(kAmpEnv, .1, .6)
aFilt     =         mvclpf3(aOsc1, kCutoff, .1)
aFold     =         mirror:a(aFilt, -kFold, kFold)

// Output the audio
aOut      =         (aFold + aOsc2 * .7) * .3 * kVol
          m_sg_send_s(aOut, aOut, "Master", 1)
          endin

// Bubble/drop sound
// p3 should be between .03 and .6
          instr     Bubble
          seed      0
// Limit playback time
p3        =         limit:i(p3, .03, .6)
iLen      =         linlin:i(p3, 0, 1, .03, .6)

// Set frequencies
iLoLo     =         linlin:i(iLen, 600, 150)
iLoHi     =         linlin:i(iLen, 1000, 250)
iLoFreq   init      random:i(iLoLo, iLoHi)
iFacLo    =         linlin:i(iLen, 2.3, 1.7)
iFacHi    =         linlin:i(iLen, 3.7, 2.3)
iHiFreq   =         iLoFreq * random:i(iFacLo, iFacHi)
kFreqEnv  =         line:k(iLoFreq, p3, iHiFreq)

// Create the amp env and oscillator
kAmpEnv   =         linseg:k(0, .001, 1, (p3 - .002), 1, .001, 0)
iVol      init      linlin:i(iLen, .027, .037)
aOsc      =         butterhp(oscil:a((kAmpEnv *iVol), kFreqEnv, -1), (iLoFreq * 1.5))

// Pan and output the audio
aOutL, aOutR pan2      aOsc, random:i(.3, .7)
          m_sg_send_s(aOutL, aOutR, "Hall", 1)
          endin

// The birds
          instr     Birds
          seed      0
// Randomise the age and the bird to play
iAge      init      betarand:i(1, .7, .7)
iBird     init      floor:i(linrand:i(4.9))
aBird     init      0
          if iBird == 0 then
aBird     =         m_aves_cassins_kingbird(iAge)
          elseif iBird == 1 then
aBird     =         m_aves_bobwhite(iAge)
          elseif iBird == 2 then
aBird     =         m_aves_scissor_flycatcher(iAge)
          elseif iBird == 3 then
aBird     =         m_aves_gray_warbler(iAge)
          elseif iBird == 4 then
aBird     =         m_aves_swamp_sparrow(iAge)
          endif

// Pan and output the audio
iVol      init      random:i(.04, .08)
iPan      init      betarand:i(1, .7, .7)
iSendChoice init      random:i(0, 1)
          if iSendChoice <.6 then
iHallSend =         1
          else
iHallSend =         0
          endif
iSmallSend =         (1 - iHallSend)
aOutL, aOutR pan2      (aBird * iVol), iPan
          m_sg_send_s((aOutL * iHallSend), (aOutR * iHallSend), "Hall", 1)
          m_sg_send_s((aOutL * iSmallSend), (aOutR * iSmallSend), "Small", 1)
          endin

// Produce a whistling crackling
          instr     Crackle
// Envelopes and modulation
iAmpAtt   init      random:i(.07, .13)
iAmpRel   init      random:i(.1, .2)
iVol      init      random:i(.08, .12)
kAmpEnv   =         linseg:k(0, iAmpAtt, 1, (p3 - iAmpAtt - iAmpRel), 1, iAmpRel, 0) * iVol
kLFO      =         rspline:k(.9, 1.1, .1, .2)
kDens     =         linseg:k(8000, p3/3, 6000, p3/3, 3000, p3/6, 2000, p3/6, 300) * kLFO

// Create the noise
aNoise    =         dust:a(kAmpEnv, kDens)

// Filter the noise
iFreq     init      random:i(300, 500)
iFreqFac  init      betarand:i(.4, .7, .7) + .8
kFreq     =         line:k(iFreq, p3, (iFreq * iFreqFac))
iQ        init      .3
iOrd      init      8
iMode     init      1
iSep      init      1.1
iFb       init      .5
aPhase    =         phaser2(aNoise, kFreq, iQ, iOrd, iMode, iSep, iFb)
kBw       =         kFreq
aBpf      =         butterbp(aPhase, (kFreq * 2), kBw)

// Output the audio
iRev      init      betarand:i(.8, .7, .7) + .1
aOutL     =         aBpf
aOutR     =         aBpf
          m_sg_send_s(aOutL, aOutR, "Master", 1)
          m_sg_send_s((aOutL * iRev), (aOutR * iRev), "Small", 1)
          endin

// Launch the incidental sounds
          instr     LaunchFx
// Get length info
iQuarter  init      chnget:i("Global.Quarter")
iTrigFreq init      1 / (12 * iQuarter)
kTrig     =         metro(iTrigFreq)
kSectCount init      0
kSeqCount init      0
kProb     init      0
kStart    init      0
kDur      init      0

// Run the sounds
kCrack    init      2
          if kTrig != 0 then
kProb     =         random:k(0, 1)
kStart    =         random:k(1.1, (1 / (6 * iQuarter)))

          if kProb >.5 then
          if (kSectCount % 2) == 0 then
kDur      =         random:k(.03, .6)
          schedulek("Bubble", kStart, kDur)
          else
          schedulek("Birds", kStart, 3)
          endif
          endif
kSectCount +=        1
          if kSectCount == 6 then
kSectCount =         0
kSeqCount +=        1
          if (kSeqCount % 2) == 1 then
kCrack    =         random:k(2.5, 3.3)
          schedulek("Crackle", (iQuarter * 10), (iQuarter * kCrack))
          endif
          endif
          endif
          endin

// p4 = Strack p5 = iFreq p6 = iPan
          instr     Brass
// Read the instrument parameters
Strack    =         strget(p4)
iFreq     init      p5 * 2 * random:i(.995, 1.005)
iPan      init      p6

// Create the envelopes and modulations
kVol      =         chnget:k(strcat(Strack, ".Volume"))
iModIndex init      random:i(.2, .3)
iVol      init      random:i(.03, .06)
iAmpAtt   init      random:i(.02, .04)
iModAtt   init      random:i(.02, .05)
iModDec   init      random:i(.12, .18)
iModSus   init      random:i(.2, .3)
kAmpEnv   =         madsr:k(iAmpAtt, .1, 1, .08) * iVol
aModEnv   =         madsr:a(iModAtt, iModDec, iModSus, .05) * iModIndex

// Create the oscillators
iSine     =         ftgenonce(0, 0, 32768, 10, 1)
aMod      init      0
aCar      init      0
aPhsMod   =         phasor:a(iFreq * .5)
aPhsCar   =         phasor:a(iFreq)
aMod      =         table:a((aPhsMod), iSine, 1, 0, 1) * aModEnv
aCar      =         table:a((aPhsCar + aMod + aCar * aModEnv * .1), iSine, 1, 0, 1)

// Output the audio
iRevSend  init      1.8
iDrySend  init      .2
aOutL, aOutR pan2      (aCar * kAmpEnv * kVol), iPan
aRevL, aRevR pan2      butterlp((aCar * kAmpEnv * kVol), 1300), iPan
          m_sg_send_s((aOutL * iDrySend), (aOutR * iDrySend), "Master", 1)
          m_sg_send_s((aRevL * iRevSend), (aRevR * iRevSend), "Small", 1)
          endin

// p4 = iMIDINote p6 = iNumVoices
          instr     Brasses
iFreq     =         cpsmidinn(p4)
iNumVoices init      p5

// Set up the voices
iPanStep  init      1 / (iNumVoices - 1)
iPan      init      0
iIndex    init      0
iStart    init      0
          while iIndex < iNumVoices do
iStart    =         random:i(0, .08)
          schedule("Brass", iStart, p3, "Brass", iFreq, iPan)
iPan      +=        iPanStep
iIndex    +=        1
          od
          endin

// Launch all brasses
          instr     LaunchBrass
          schedule("BrassPlayer", 0, p3, "brass.0")
          schedule("BrassPlayer", 0, p3, "brass.1")
          endin

// Bell/xylophon like arp
// p4 = iMIDINote
          instr     Xylo
// Read the instrument parameter
iFreq     init      cpsmidinn(p4)

// Envelopes and modulations
kAmpEnv   =         linseg:k(1, p3, 0)

// Audio sources
iAmp      init      bpf:i(p4, 0, 1, 36, 1, 48, .5, 60, .53, 72, .3, 84, .3, 91, .1, 96, .2)
iHard     init      random:i(.03, .2)
iPos      init      random:i(.2, .4)
iMp       init      ftgenonce(0, 0, 0, -1, "stick.wav", 0, 0, 0)
iVFreq    init      6
iVAmp     init      .1
iVFn      init      ftgenonce(0, 0, 4096, 10, 1)
iDec      init      linlin:i(p4, .7, .1, 0, 96)
aMar      =         marimba(iAmp, iFreq, iHard, iPos, iMp, iVFreq, iVAmp, iVFn, iDec, .01, .0001)
aDc       =         dcblock2(aMar) * 10

// Add the resonance
iQ        init      1.8
iOrd      init      6
iMode     init      2
iSep      init      1.37
iFb       init      .99
aPhaser   =         phaser2(aDc, iFreq, iQ, iOrd, iMode, iSep, iFb) * .5

// Filter the audio
iLpf      init      linlin:i(p4, 500, 2000, 24, 96)
aLpf      =         butterlp((aDc + aPhaser), iLpf) * kAmpEnv
aLpf2     =         butterlp((aDc + aPhaser), (iLpf / 2)) * kAmpEnv

// output the audio
iPan      init      betarand:i(.9, .6, .6) + .05
iDry      init      1.1
iRev      init      .6
aOutL, aOutR pan2      aLpf2, iPan
aRevL, aRevR pan2      aLpf, iPan
          m_sg_send_s((aOutL * iDry), (aOutR * iDry), "Master", 1)
          m_sg_send_s((aRevL * iRev), (aRevR * iRev), "Hall", 1)
          endin

// The sine intro
// p4 = iFreq p5 = iVol
          instr     Sine
iFreq     init      p4
iVol      init      p5 * .007

// The envelopes and modulations sources
kAmpEnv   =         linseg:k(0, .001, 1, (p3 * .75 - .001), 1, (p3/4), 0)
kFreqEnv  =         linseg:k(0, (p3 / 8), 0, (p3 / 8), .3, (p3 / 2), 1, (p3 / 4), 1)
kFreq1    =         linlin:k(kFreqEnv, 1, .995) * iFreq
kFreq2    =         linlin:k(kFreqEnv, 1, 1.005) * iFreq
kLFO1     =         chnget:k("Sine.LFO1")
kLFO2     =         chnget:k("Sine.LFO2")

// Create the oscillators
aOsc1     =         oscil:a(kAmpEnv, iFreq, -1) * .5
aOsc2     =         oscil:a(kAmpEnv, kFreq1, -1)
aOsc3     =         oscil:a(kAmpEnv, kFreq2, -1)

// Pan the oscillators
kPan1     =         linlin:k(kFreqEnv, .5, 0)
kPan2     =         linlin:k(kFreqEnv, .5, 1)
aOsc2L, aOsc2R pan2      aOsc2, kPan1
aOsc3L, aOsc3R pan2      aOsc3, kPan2
aOscL     =         (aOsc1 + aOsc2L + aOsc3L) * iVol * kLFO1
aOscR     =         (aOsc1 + aOsc2R + aOsc3R) * iVol * kLFO2

// Output the audio
kRev      =         linseg:k(.1, (p3 / 4), .4, (p3 / 2), .75, (p3 / 4), .95)
kDry      =         linseg:k(1, (p3 /4), .6, (p3 / 2), .3, (p3 / 4), .2)
          m_sg_send_s((aOscL * kDry), (aOscR * kDry), "Master", 1)
          m_sg_send_s((aOscL * kRev), (aOscR * kRev), "Hall", 1)
          endin

// Launch the sines
          instr     LaunchSines
// Initialise basic values
iBaseFreq init      cpsmidinn(60)
iQuarter  init      chnget:i("Global.Quarter")

// Set up the LFOs
kFreq     =         linseg:k(1, (p3 * 2/3), 1, (p3/3), 18)
kDepth    =         linseg:k(0, (p3/3), 0, (p3/3), 1, (p3/3), 1) * .5
kLFO1     =         oscil:k(kDepth, kFreq, -1, 0) + 1
kLFO2     =         oscil:k(kDepth, kFreq, -1, .5) + 1
          chnset(kLFO1, "Sine.LFO1")
          chnset(kLFO2, "Sine.LFO2")

// Schedule the sines
          schedule("Sine", 0, (iQuarter * 16), iBaseFreq, 1)
          schedule("Sine", (iQuarter * 4), (iQuarter * 16), (iBaseFreq * 2), .9)
          schedule("Sine", (iQuarter * 6), (iQuarter * 15), (iBaseFreq * 3), .6)
          schedule("Sine", (iQuarter * 8), (iQuarter * 12), (iBaseFreq / 2), .3)
          schedule("Sine", (iQuarter * 10), (iQuarter * 14), (iBaseFreq * 4), .5)
          schedule("Sine", (iQuarter * 12), (iQuarter * 11), (iBaseFreq * 5), .3)
          schedule("Sine", (iQuarter * 14), (iQuarter * 9.5), (iBaseFreq * 6), .2)
          schedule("Sine", (iQuarter * 16), (iQuarter * 7), (iBaseFreq * 7), .1)
          schedule("Sine", (iQuarter * 18), (iQuarter * 6), (iBaseFreq * 8), .4)
          endin

// SECT DRUMS
// Kick drum
// p4 = Strack p5 = iVel
          instr     Kick
// Read instrument parameters
Strack    =         strget(p4)
iVel      init      p5 / 127

// Set up the kick drum
iAmpDecay init      linlin:i(iVel, .5, .8)
p3        =         iAmpDecay
iPitch    init      42
iPitchMod init      linlin:i(iVel, 2, 4)
iPitchDecay init      linlin:i(iVel, .08, .16)
iTone     init      linlin:i(iVel, 0, .3)
iTransType init      2
iTransColour init      1046
iDistAmount init      linlin:i(iVel, 0, .07)
iDistType init      2
iVol      init      linlin:i(iVel, .1, .8)
aKick     =         m_drum_kick(iAmpDecay, iPitch, iPitchMod, iPitchDecay, iTone, iTransType, iTransColour, iDistAmount, iDistType)

// Output the audio
aOut      =         butterlp((aKick * iVol), 200)
          m_sg_send_m(aOut, Strack, 1)
          endin

// Reverse kick drum
          instr     Rkick
// Read the instrument parameters
Strack    =         strget(p4)
iVel      init      p5 / 127
iQuarter  =         chnget:i("Global.Quarter")

// Set up the reverse kick
iVol      init      linlin:i(iVel, .1, .4)
iAmpDecay init      iQuarter
iPitch    init      55
iPitchMod init      linlin:i(iVel, .8, 1.3)
iPitchDecay init      iQuarter * .5
iTone     init      .1
iTransType init      0
iTransColour init      400
iDistAmount init      linlin:i(iVel, 0, .05)
iDistType init      1
aKick     =         m_drum_rkick(iAmpDecay, iPitch, iPitchMod, iPitchDecay, iTone, iTransType, iTransColour, iDistAmount, iDistType)
// Output the audio
aOut      =         butterlp((aKick * iVol), 200)
          m_sg_send_m(aOut, Strack, 1)
          endin

// Snare
          instr     Snare
          seed      0
// Read the instrument parameters
Strack    =         strget(p4)
iVel      init      p5 / 127

// Read filter value
kFilter   =         chnget:k("Drums.Filter")
kCutoff   =         linlin:k(expcurve(kFilter, 9), 400, 20000)
kQ        =         linlin:k(kFilter, .8, 0)
iCutoff   =         i(kCutoff)
iLpfDepth =         linlin:i(i(kFilter), 1.5, 1)
iAtt      =         random:i(.03, .06)
kLpfEnv   =         linseg:k(iCutoff, iAtt, (iCutoff * iLpfDepth), (p3 - iAtt), iCutoff)
kLpfEnv   =         limit:k(kLpfEnv, iCutoff, 22000)

// Set up the drum
iVol      init      linlin:i(iVel, .02, .2)
iToneDec  init      linlin:i(iVel, .04, .11)
iTonePitch1 init      250
iTonePitchFac init      1.71
iToneColour init      .6
iToneMix  init      linlin:i(iVel, .7, .3)
iTonePitchDec init      linlin:i(iVel, .01, .03)
iTonePitchMod init      linlin:i(iVel, .5, 1.2)
iNoiseDec init      linlin:i(iVel, .02, .4)
iNoiseFreq init      1500
iNoiseWidth init      linlin:i(iVel, .2, 1)
iSrcMix   init      .6
iDistAmount init      .3
iDistType init      2
p3        =         iNoiseDec
aSnare    =         m_drum_snare(iToneDec, iTonePitch1, iTonePitchFac, iToneColour, iToneMix, iTonePitchDec, \
                      iTonePitchMod, iNoiseDec, iNoiseFreq, iNoiseWidth, iSrcMix, iDistAmount, iDistType)

// Output the audio
aOut      =         mvclpf3((aSnare * iVol), kLpfEnv, kQ)
          m_sg_send_m(aOut, Strack, 1)
          endin

// Open hihat
          instr     OpenHat
// Read the instrument parameters
Strack    =         strget(p4)
iVel      init      p5 / 127

// Get the filter
kFilter   =         chnget:k("Drums.Filter")
kCutoff   =         linlin:k(expcurve(kFilter, 7), 1500, 20000)
kQ        =         linlin:k(expcurve(kFilter, 2), .8, 0)

// Set up the hihat
iVol      init      linlin:i(iVel, .05, .15)
p3        =         limit:i(p3, .5, .8)
iAmpDec   init      p3 * linlin:i(iVel, .3, 1)
iTone     init      2
iPitch    init      .5
iHeft     init      linlin:i(iVel, .5, .3)
iBright   init      linlin:i(iVel, 1, .7)
iDistAmount init      linlin:i(iVel, .2, 1)
aHat      =         m_drum_hihat(iAmpDec, iTone, iPitch, iHeft, iBright, iDistAmount)

// Output the audio
aOut      =         mvclpf3((aHat * iVol), kCutoff, kQ)
          m_sg_send_m(aOut, Strack, 1)
          endin

// Closed hihat
          instr     ClosedHat
// Read the instrument parameters
Strack    =         strget(p4)
iVel      init      p5 / 127

// Get the filter automation
kFilter   =         chnget:k("Drums.Filter")
kCutoff   =         linlin:k(expcurve(kFilter, 7), 1500, 20000)
kQ        =         linlin:k(expcurve(kFilter, 2), .8, 0)

// Set up the hihat
iVol      init      linlin:i(iVel, .05, .15)
iAmpDec   init      linlin:i(iVel, .02, .04)
iTone     init      2
iPitch    init      .5
iHeft     init      linlin:i(iVel, .4, .3)
iBright   init      linlin:i(iVel, 1, .7)
iDistAmount init      linlin:i(iVel, .2, 1)
aHat      =         m_drum_hihat(iAmpDec, iTone, iPitch, iHeft, iBright, iDistAmount)

// Output the audio
aOut      =         mvclpf3((aHat * iVol), kCutoff, kQ)
          m_sg_send_m(aOut, Strack, 1)
          endin

// clave
          instr     Clave
// Read the instrument parameters
Strack    =         strget(p4)
iVel      init      p5 / 127

// Get the filter automation
kFilter   =         chnget:k("Drums.Filter")
kCutoff   =         linlin:k(expcurve(kFilter, 7), 1000, 20000)
kQ        =         linlin:k(expcurve(kFilter, 2), .8, 0)

// Setup the clave
iVol      init      linlin:i(iVel, .1, .6)
iToneDec  init      linlin:i(iVel, .03, .004)
iTonePitch1 init      2500
aClave    =         m_drum_clave(iToneDec, iTonePitch1)

// Output the audio
aOut      =         butterhp(mvclpf3((aClave * iVol), kCutoff, kQ), 400)
          m_sg_send_m(aOut, Strack, 1)
          endin

// Rimshot
          instr     Rim
          seed      0
// Read the instrument parameters
Strack    =         strget(p4)
iVel      init      p5 / 127

// Get the filter automation
kFilter   =         chnget:k("Drums.Filter")
kCutoff   =         linlin:k(expcurve(kFilter, 7), 400, 20000)
kQ        =         linlin:k(logcurve(kFilter, 2), .9, 0)
kLpfEnv   =         linseg:k(i(kCutoff), .05, (i(kCutoff) * 1.5), (p3 - .05), i(kCutoff))
kLpfEnv   =         limit:k(kLpfEnv, kCutoff, 22000)

// Set up the sound
iVol      init      linlin:i((iVel * iVel), .1, .7)
iPitch    init      random:i(.58, .62)
iRing     init      .6
iNoiseMix init      .7
iNoiseDec init      .3
p3        =         iNoiseDec
iBright   init      .4
iDistAmount init      1
aRim      =         m_drum_rim(iPitch, iRing, iNoiseMix, iNoiseDec, iBright, iDistAmount)

// Output the audio
aOut      =         mvclpf3(butterhp((aRim * iVol), 200), kLpfEnv, kQ)
          m_sg_send_m(aOut, Strack, 1)
          endin

// Short noise click
          instr     Click
// Read the instrument parameters
Strack    =         strget(p4)
iVel      init      p5 / 127

// Get the filter automation
kFilter   =         chnget:k("Drums.Filter")
kCutoff   =         linlin:k(expcurve(kFilter, 5), 1500, 20000)
kQ        =         linlin:k(expcurve(kFilter, 2), .9, 0)

// Set up the click sound
iVol      init      linlin:i((iVel * iVel), .1, .6)
iCutoff   init      linlin:i(iVel, 800, 10000)
iDec      init      .0002

// Envelope
aAmpEnv   =         linseg:a(1, iDec, 0, (p3 - iDec), 0)

// Create the noise
aNoise    =         clip(noise(aAmpEnv, -.8), 2, .3, .5) * 2
aFilt     =         butterhp(butterlp(aNoise, iCutoff), 3000)

// Output the audio
aOut      =         mvclpf3((aFilt * iVol), kCutoff, kQ)
          m_sg_send_m(aOut, Strack, 1)
          endin

// Launch all drums
          instr     LaunchDrums
// Schedule all drum tracks
Sins      =         "DrumSeq"
iPattern  =         chnget:i("Global.Pattern")
          schedule(Sins, 0, p3, "Rkick", "Rkick", "rtm.47", iPattern)
          schedule(Sins, 0, p3, "Kick", "Kick", "rtm.48", iPattern)
          schedule(Sins, 0, p3, "Rim", "Rim", "rtm.49", iPattern)
          schedule(Sins, 0, p3, "snare", "snare", "rtm.50", iPattern)
          schedule(Sins, 0, p3, "ClosedHat", "Hihat", "rtm.54", iPattern)
          schedule(Sins, 0, p3, "Click", "Click", "rtm.56", iPattern)
          schedule(Sins, 0, p3, "OpenHat", "Hihat", "rtm.58", iPattern)
          schedule(Sins, 0, p3, "Clave", "Clave", "rtm.88", iPattern)
          endin

// SECT GLOBAL LAUNCH
// Start all instruments
// mark LAUNCH
          instr     Launcher
// Basic setup - tempo, note and pattern related values
iTempoBPM init      100
iPPQN     init      24

// Set up tempo related values
iQuarter  init      60 / iTempoBPM
iTick     init      iQuarter / iPPQN
iTempoFreq init      1 / iTick
iTicksPerBar init      iPPQN * 4
iNumBars  init      18
iPattern  init      iQuarter * 4 * iNumBars     // 18 bars

// Send these fixed values to global channels
          chnset(iQuarter, "Global.Quarter")
          chnset(iTick, "Global.Tick")
          chnset(iTempoFreq, "Global.Tempo")
          chnset(iTicksPerBar, "Global.TicksPerBar")
          chnset(iNumBars, "Global.Pattern")

// Run the master metronome
kTick     =         metro(iTempoFreq)
          chnset(kTick, "Global.Clock")

// Set length and starting offset
iStart    init      .01
iTotalLen init      p3 - iStart

// Calculate the number of patterns and remainedr of time
iEndLen   =         iTotalLen % iPattern
          if iEndLen < 10 then
iEndLen   +=        iPattern
iNumPatterns =         floor:i(iTotalLen / iPattern) - 1
          else
iNumPatterns =         floor:i(iTotalLen / iPattern)
          endif
iSourceLen init      iNumPatterns * iPattern

// Start the master output and effects
          schedule("Master", iStart, iTotalLen)
          schedule("Ctrl", iStart, iTotalLen)
          schedule("Dummy", iStart, iTotalLen)
          schedule("Small", iStart, iTotalLen)
          schedule("Room", iStart, iTotalLen)
          schedule("Hall", iStart, iTotalLen)
          schedule("Delay", iStart, iTotalLen)
          schedule("DoubleDly", iStart, iTotalLen)

// Start the audio sources
          schedule("LaunchSines", iStart, (iQuarter * 24))
iStart    =         iQuarter * 20               // 24q
          schedule("LaunchStrings", iStart, (iPattern * 4))
iStart    +=        iPattern                    // 24q + 1p
          schedule("LaunchMandolins", iStart, (iPattern * 2))
          schedule("LaunchFx", iStart, (iPattern * 2))
iStart    +=        iPattern                    // 24q + 2p
          schedule("Wah", iStart, (iPattern * 5), 48)
          schedule("Pulse", iStart, (iPattern * 4), 48)
iStart    +=        iPattern                    // 24q + 3p
          schedule("LaunchFlutes", iStart, (iPattern * 3))
          schedule("Player", iStart, (iPattern * 4), "bass", "bass", "bass.0", iNumBars)
iStart    +=        iPattern                    // 24q + 4p
          schedule("LaunchBrass", iStart, (iPattern * 3))
          schedule("LaunchDrums", iStart, (iPattern * 3))
iStart    +=        iPattern                    // 24q + 5p
          schedule("LaunchArps", iStart, (iPattern * 2))
iStart    +=        iPattern                    // 24q + 6p
          schedule("LaunchMandolins", iStart, (iPattern * 2))
          schedule("LaunchFx", iStart, (iPattern * 1.75))
          schedule("LongFlute", iStart, (iPattern * 1))
          schedule("XyloPlay", iStart, (iPattern * 2))
iStart    +=        iPattern                    // 24q + 7p
          schedule("LaunchStrings", iStart, (iPattern * .6))
          endin
</CsInstruments>
<CsScore>
i 1999 0 45  // stops after 45 seconds
// SECT SCORE
// Basic values

// Start the piece
i "Launcher" 0 60
</CsScore>
</CsoundSynthesizer>
