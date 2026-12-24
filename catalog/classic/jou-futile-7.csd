<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jou-futile-7.csd: Futile Movement on a Keyboard
; Iain McCurdy. From The Csound Catalog: The Csound Journal. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giAmpFn   ftgen     0, 0, 1024, 7, 0, 512, 1, 512, 0

          opcode    EndlessScaleMIDI, a, iiiiiiiip
iNoteNum, iStepSize, iCentre, iVel, iLayers, iIntvl, iInsNum, iAmpFn, iCount xin
iStep     =         (iNoteNum*iStepSize)%iIntvl          ; wrapped step value
iRange    =         iLayers * iIntvl                     ; range of entire texture
iBase     =         iCentre - (int(iLayers/2) * iIntvl)  ; base (lowest) note (number) of texture
iNote     wrap      iBase + ((iCount-1)*iIntvl) + iStep, iBase, iBase+(iLayers*iIntvl) ; note (number) for this layer

iAmp      table     (iNote-iBase)/(iLayers*iIntvl), iAmpFn, 1
aSig      subinstr  iInsNum, iNote, iAmp*iVel, iCount
          if iCount<iLayers then
aMix      EndlessScaleMIDI iNoteNum, iStepSize, iCentre, iVel, iLayers, iIntvl, iInsNum, iAmpFn, iCount+1
          endif
          xout      aSig + aMix
          endop

          instr     1
iNoteNum  =         p4                                   ; MIDI note number
iStepSize =         0.5                                  ; step size from note to note
iIntvl    =         7                                    ; interval between layers
iCentre   =         36                                   ; centre note (note number)
iVel      =         0+p5*(1-(0))/127                     ; MIDI note velocity
iLayers   =         12                                   ; number of layers
iInsNum   =         3                                    ; instrument number of instr to play a sound
aMix      EndlessScaleMIDI iNoteNum, iStepSize, iCentre, iVel, iLayers, iIntvl, iInsNum, giAmpFn
aEnv      expsegr   1, 0.1, 0.001                        ; anti click envelope
          outall    (aMix*aEnv)*1.8
          endin

          instr     3                                    ; a pluck sound
icps      =         440*2^((p4-69)/12)
iAmp      =         p5
aImpEnv   expseg    0.0001, 0.001, 1, 10/icps, 0.0001, 1, 0.0001
axcite    butlp     pinkish:a(aImpEnv*iAmp), limit:i(icps*2, 0, sr/2)
aSig      wguide1   axcite, icps, limit:i(icps*16, 0, sr/2), 0.999
aSig      dcblock2  aSig
          outall    aSig*1.8
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
