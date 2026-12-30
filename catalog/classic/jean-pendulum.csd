<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jean-pendulum.csd: Pendulum
; Jeanette C. From The Csound Catalog: Jeanette C. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giHit     =         ftgen(0, 0, 0, -1, "marmstk1.wav", 0, 0, 0)

gkLastPan init      0
          instr     1999  ; the end
          event_i   "e", 0, 16
          endin

          instr     Marimba
; Basic parameters
iFreq     init      cpsmidinn(p4)
iVel      init      p5
iPos      =         (.7+p5*( .85-(.7))/127)
iHrd      =         (.05+p5*( .15-(.05))/127)
iLpf      =         (iFreq*2+p5*( iFreq*9-(iFreq*2))/127)
iPan      =         limit:i(linlin:i(p4, 0, 1, 36, 84), 0, 1)
iSine     =         ftgenonce(0, 0, 4096, 10, 1)
kEnv      =         madsr(.0001, .1, 1, .55)

; Marimba model
aMar      =         marimba(iVel, iFreq, iHrd, iPos, giHit, 6, .1, iSine, .5, .0001, .0001)
aGuide    =         wguide1(aMar, iFreq, iFreq*16, .95)

; Noise component
kNEnv     =         expcurve(madsr(.01, .4, 0, .4), 6)
iNVol     =         linlin:i(iVel, .01, .05)
aNoise    =         wguide1(noise(iNVol*kNEnv, 0), iFreq*1.47, 20000, .6)
aBand1    =         butterbp(aNoise, iFreq*2.572, iFreq/2.94)
aBand2    =         butterbp(aNoise, iFreq*4.644, iFreq*1.47)
aBand3    =         butterbp(aNoise, iFreq*6.984, iFreq/2.09)
aBand4    =         butterbp(aNoise, iFreq*9.723, iFreq)

; Lowpass filter the mmix of marimba and noise
aMix      =         aGuide + butterhp((aBand1 + aBand2 + aBand3 + aBand4), iFreq*5)
aLpf      =         butterlp(aMix*kEnv*4, iLpf)

; Audio output
aLeft, aRight pan2      aLpf, iPan
iOutVol   init      .5
          outs      aLeft*iOutVol, aRight*iOutVol
          chnmix(aLeft, "Left")
          chnmix(aRight, "Right")
          endin

          instr     Bell
iSine     =         ftgenonce(0, 0, 32768, 10, 1)
          if (p3 < 3) then
          xtratim   (3 - p3)
          endif

kEnv      =         logcurve(line(1, 3, 0), 4) * .1
iModDepth init      4
iVol      init      .2
aMod      =         oscil:a((kEnv * iModDepth), (cpsmidinn(72) * 3.5), iSine)
aPhasor   =         phasor:a(cpsmidinn(72))
aOut      =         table:a((aPhasor + aMod), iSine, 1, 0, 1)
aOut      *=        kEnv * .1
          outs      aOut*iVol, aOut*iVol
          chnset(aOut, "Long")
          endin

          instr     Room
; Get the audio
aLeft     =         chnget:a("Left")
aRight    =         chnget:a("Right")
iVol      init      1
aLeft     *=        iVol
aRight    *=        iVol

; Reverb
kFb       init      .4
kCutoff   init      4000
aOutL, aOutR reverbsc  aLeft, aRight, kFb, kCutoff, sr, 1.3
          outs      aOutL, aOutR
          chnclear("Left")
          chnclear("Right")
          endin

          instr     Long
aIn       =         chnget:a("Long")
aIn       *=        .8
aInL, aInR hilbert   aIn

; Reverb
kFb       init      .98
kCutoff   init      6000
aOutL, aOutR reverbsc  aInL, aInR, kFb, kCutoff, sr, 1.1

; Output
          outs      aOutL, aOutR
          chnclear("Long")
          endin

          instr     Play
iNotes[]  =         fillarray(39, 43, 48, 50, 51, 55, 60, 62, 63, 67, 72, 74, 75, 79, 84)
kTrig[]   init      15
kTrig[0]  =         metro(60 / 60)
kTrig[1]  =         metro(60.2 / 60)
kTrig[2]  =         metro(60.4 / 60)
kTrig[3]  =         metro(60.6 / 60)
kTrig[4]  =         metro(60.8 / 60)
kTrig[5]  =         metro(61 / 60)
kTrig[6]  =         metro(61.2 / 60)
kTrig[7]  =         metro(61.4 / 60)
kTrig[8]  =         metro(61.6 / 60)
kTrig[9]  =         metro(61.8 / 60)
kTrig[10] =         metro(62 / 60)
kTrig[11] =         metro(62.2 / 60)
kTrig[12] =         metro(62.4 / 60)
kTrig[13] =         metro(62.6 / 60)
kTrig[14] =         metro(62.8 / 60)

kCounter  =         0
kMasterCount init      0

          if (kTrig[0] == 1) then
kVel      =         random:k(.5, .7)
kCounter  +=        1
          schedulek("Marimba", 0, 1, iNotes[0], kVel)
          endif

          if (kTrig[1] == 1) then
kVel      =         random:k(.5, .7)
kCounter  +=        1
          schedulek("Marimba", 0, 1, iNotes[1], kVel)
          endif

          if (kTrig[2] == 1) then
kVel      =         random:k(.5, .7)
kCounter  +=        1
          schedulek("Marimba", 0, 1, iNotes[2], kVel)
          endif

          if (kTrig[3] == 1) then
kVel      =         random:k(.5, .7)
kCounter  +=        1
          schedulek("Marimba", 0, 1, iNotes[3], kVel)
          endif

          if (kTrig[4] == 1) then
kVel      =         random:k(.5, .7)
kCounter  +=        1
          schedulek("Marimba", 0, 1, iNotes[4], kVel)
          endif

          if (kTrig[5] == 1) then
kVel      =         random:k(.5, .7)
kCounter  +=        1
          schedulek("Marimba", 0, 1, iNotes[5], kVel)
          endif

          if (kTrig[6] == 1) then
kVel      =         random:k(.5, .7)
kCounter  +=        1
          schedulek("Marimba", 0, 1, iNotes[6], kVel)
          endif

          if (kTrig[7] == 1) then
kVel      =         random:k(.5, .7)
kCounter  +=        1
          schedulek("Marimba", 0, 1, iNotes[7], kVel)
          endif

          if (kTrig[8] == 1) then
kVel      =         random:k(.5, .7)
kCounter  +=        1
          schedulek("Marimba", 0, 1, iNotes[8], kVel)
          endif

          if (kTrig[9] == 1) then
kVel      =         random:k(.5, .7)
kCounter  +=        1
          schedulek("Marimba", 0, 1, iNotes[9], kVel)
          endif

          if (kTrig[10] == 1) then
kVel      =         random:k(.5, .7)
kCounter  +=        1
          schedulek("Marimba", 0, 1, iNotes[10], kVel)
          endif

          if (kTrig[11] == 1) then
kVel      =         random:k(.5, .7)
kCounter  +=        1
          schedulek("Marimba", 0, 1, iNotes[11], kVel)
          endif

          if (kTrig[12] == 1) then
kVel      =         random:k(.5, .7)
kCounter  +=        1
          schedulek("Marimba", 0, 1, iNotes[12], kVel)
          endif

          if (kTrig[13] == 1) then
kVel      =         random:k(.5, .7)
kCounter  +=        1
          schedulek("Marimba", 0, 1, iNotes[13], kVel)
          endif

          if (kTrig[14] == 1) then
kVel      =         random:k(.5, .7)
kCounter  +=        1
          schedulek("Marimba", 0, 1, iNotes[14], kVel)
          endif

          if (kCounter >= 6) then
kMasterCount +=        1

          schedulek("Bell", 0, 3)
          endif
          endin
</CsInstruments>
<CsScore>
i 1999 0 16  ; stops after 16 seconds
; f0 z
i "Play" 0 360
i "Room" 0 365
i "Long" 0 380
</CsScore>
</CsoundSynthesizer>
