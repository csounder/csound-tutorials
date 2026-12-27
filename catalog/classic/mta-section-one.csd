<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mta-section-one.csd: Section One, Generative
; Gabriel Borin. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giChordsArr[] =         fillarray(46, 57, 62, 65, 51, 58, 62, 65, 50, 57, 60, 65, 55, 58, 63, 65, 46, 57, 62, 65, 51, \
                      58, 62, 65, 49, 56, 60, 65, 51, 58, 61, 66)

giKickSeq[] init      16
giSnrSeq[] init      16
giBassNotes[] init      4
giBassSeq[] init      4

giSine    =         ftgen(0, 0, 2^13, 10, 1)
gaKickSnd init      0
gaSnrSnd  init      0
gaBassSnd init      0
gaChordsSndL init      0
gaChordsSndR init      0

          instr     1     ; Section01_clock
kCnt      init      0
kMsrCnt   init      0
kProb     init      100
kBPM      =         (140/60)*4
          if metro(kBPM) == 1 then
          if kCnt % 4 == 0 then
kProb     =         100
          else
kProb     =         random:k(0, 100)
          endif
          ////////////////// SCORE STUFF ///////////////////////////
kRndVol   =         random:k(0.1, 0.9)
kRndGate  =         random:k(0.3, 1.1)
kRndSnrPitch =         rspline:k(180, 210, 1, 2)
kRndBassNote =         int(random:k(0, 4))
          if kCnt % 32 == 0 then
          schedulek(104, 0, 4, int(kCnt/32), 0.1)
          schedulek(107, 0, 4, int(kCnt/32))
          endif

          if giKickSeq[kCnt%16] == 1 && kProb < 75 then
          schedulek(101, 0, kRndGate, kRndVol)
          endif
          if giSnrSeq[kCnt%16] == 1 && kProb < 60 then
          schedulek(102, 0, kRndGate, kRndVol, kRndSnrPitch)
          endif
          if giBassSeq[kCnt%4] == 1 && kProb < 60 && int(kCnt/4) % 4 == 0 then
          schedulek(106, 0, 3.2, kRndBassNote)
          endif
          //////////////////////////////////////////////////////////
          if kCnt % 16 == 0 then
kMsrCnt   +=        1
          printsk("Measure = %d\n", kMsrCnt)
          endif
kCnt      +=        1
; printk2(kCnt)
          endif
          endin

          instr     101   ; KICK
iCFreq    =         55
aPitch    =         transeg:a(iCFreq*4, p3/30, -2, iCFreq)
aModAmt   =         10
aRatio    =         2.618
aModulator =         poscil:a(aModAmt, iCFreq/aRatio)
aCarrier  =         poscil:a(1, iCFreq+aModulator)
aCarrier  =         atone:a(aCarrier, 250)
aLPFEnv   =         transeg:a(10000, p3/20, -8, 1000)
aCarrier  =         tone:a(aCarrier, aLPFEnv)
aVCO      =         poscil:a(1.09, aPitch)
aVCO      =         clip:a(aVCO, 2, 1)
aOut      =         (aCarrier+aVCO)/2
aVCA      =         transeg:a(1, p3/4, -5, 0)
aOut      =         aOut*aVCA
          outall    (aOut*p4)

; Record
gaKickSnd =         gaKickSnd+(aOut*p4)
          endin

          instr     102   ; SNARE
iCFreq    =         p5
aPitch    =         transeg:a(iCFreq*6, p3/60, -8, iCFreq)
aModAmt   =         10
aRatio    =         2.618
aModulator =         poscil:a(aModAmt, iCFreq/aRatio)
aCarrier  =         poscil:a(1, iCFreq+aModulator)
aCarrier  =         atone:a(aCarrier, 250)
aVCO      =         poscil:a(2, aPitch)
aVCO      =         clip:a(aVCO*0.4, 2, 1)
aNoise    =         noise(0.6, -0.9)
aNoiseEnvL =         transeg:a(1, p3/4, -4, 0)
aNoiseEnvH =         transeg:a(1, p3/8, -8, 0)
aNoise    =         atone:a(aNoise*aNoiseEnvL, 200)
aNoise    =         tone:a(aNoise*aNoiseEnvH, 10000)
aOut      =         (aCarrier+aVCO+aNoise)/3
aVCA      =         transeg:a(1, p3/10, -8, 0)
aOut      =         aOut*aVCA
          outall    (aOut*0.5*p4)

; Record
gaSnrSnd  =         gaSnrSnd+(aOut*0.5*p4)
          endin

          instr     103   ; CHORDS
iNote     =         mtof:i(p4)
aCFreq    =         iNote
aRatio    =         3
aModAmp   =         rspline:a(10, 30, 1, 4)
aModFreq  =         aCFreq/aRatio
aModulator =         poscil:a(aModAmp, aModFreq)
aEnv      =         transeg:a(0, p3/8, 2, 1, p3/2, 0, 1, p3/3, 4, 0)
aLFO      =         poscil:a(0.4*aEnv, 1.5)
aCarrier  =         poscil:a(aEnv+aLFO, aCFreq + aModulator)
aCarrier  =         atone:a(aCarrier, 400)
aPan      =         rspline:a(0.3, 0.7, 0.02, 0.2)
aL, aR    pan2      aCarrier, aPan, 0
          outs      ((aL*0.5)*p5)*.77, ((aR*0.5)*p5)*.77

; Record
gaChordsSndL =         gaChordsSndL+((aL*0.5)*p5)
gaChordsSndR =         gaChordsSndR+((aR*0.5)*p5)
          endin

          instr     104   ; GENERATE CHORDS
iCnt      =         (p4%8)*4 // (Counter % Number of Chords) * Number of Notes in a Chord
iVolOut   =         p5
indx      init      0
iLength   =         lenarray(giChordsArr)
          while indx < 4 do
          schedule(103, 0, 3.8, giChordsArr[(indx+iCnt)%iLength], iVolOut)
indx      +=        1
          od
          endin

          instr     105   ; GENERATE STEP SEQUENCES
indx      =         0
icnt      =         0
iKickArraySize =         lenarray(giKickSeq)
iSnrArraySize =         lenarray(giSnrSeq)
          while icnt < 2 do
          while indx < iKickArraySize do
iKickValue =         int(random:i(0, 2))
          if (indx % 4) == 0 then
giKickSeq[indx] =         1
          else
giKickSeq[indx] =         iKickValue
          endif
indx      +=        1
          od
icnt      +=        1
indx      =         0
          while indx < iSnrArraySize do
iSnrValue =         int(random:i(0, 2))
giSnrSeq[indx] =         iSnrValue
indx      +=        1
          od
icnt      +=        1
          od
          printarray(giKickSeq)
          printarray(giSnrSeq)
          endin

          instr     106   ; BASS
iNote     =         mtof:i((giBassNotes[p4])-12)
aCarFreq  =         iNote
aEnv      =         transeg:a(0, p3/10, -2, 1, p3/3, -8, 0)
aFdbck    =         transeg:a(0.4, p3/2, -8, 0)
aFltEnv   =         transeg:a(700, p3/6, -4, 100)
aPhase    =         phasor:a(aCarFreq)
aCarrier  init      0
aCarrier  =         tablei:a(aPhase+(aCarrier*aFdbck), giSine, 1, 0, 1)
aOut      =         tonex:a(aCarrier*aEnv, aFltEnv)
          outall    (aOut*0.4)

gaBassSnd =         gaBassSnd+(aOut*0.4)
          endin

          instr     107   ; SEQUENCE BASS NOTES
iCnt      =         (p4%8)*4
indx      =         0
icnt      =         0
iBassArraySize =         lenarray(giBassNotes)
          while icnt < 2 do
          while indx < 4 do
iNote     =         giChordsArr[indx+iCnt]
giBassNotes[indx] =         iNote
indx      +=        1
          od
icnt      +=        1
indx      =         0
          while indx < iBassArraySize do
iBassValue =         int(random:i(0, 2))
          if indx == 0 then
giBassSeq[indx] =         1
          else
giBassSeq[indx] =         iBassValue
          endif
indx      +=        1
          od
icnt      +=        1
          od
          printarray(giBassNotes)
          printarray(giBassSeq)
          endin

          instr     200
          clear(gaKickSnd)
          clear(gaSnrSnd)
          clear(gaChordsSndL, gaChordsSndR)
          clear(gaBassSnd)
          endin

          schedule(1, 0, 3600)
          schedule(105, 0, 1)
          schedule(200, 0, 3600)

          //        0 ----- 0, 1, 2, 3
          //        1 ----- 4, 5, 6, 7
          //        2 ----- 8, 9, 10, 11
          //        3 ----- 12, 13, 14, 15

          instr     1999  ; the end
          event_i   "e", 0, 0
          endin
</CsInstruments>
<CsScore>
i 1999 40 1
i 101  0  4
e
</CsScore>
</CsoundSynthesizer>
