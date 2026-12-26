<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-harp-filter.csd: A Harp That Rings by Itself
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

giTriDist ftgen     0, 0, 1024, 21, 3, 1

gkFilterType init      1

; A RECURSIVE UDO IS USED TO CREATE THE STACK OF WGUIDE1S
          opcode    filterstack, a, akkkkkkkkii           ; OPCODE DEFINITION
ain, kfreq, kRndFactor, kcutoff, kLowCut, kfeedback, kint, kPortTime, ktype, icount, imax xin ; INPUT ARG NAMES
amix      =         0
iRnd      trirand   1
kRnd      =         iRnd * kRndFactor
          if ktype==0 then                                ; IF GEOMETRIC MODE HAS BEEN CHOSEN...
kfreq2    =         kfreq*semitone(kint*(icount-1) + kRnd) ; DEFINE FREQUENCY FOR THIS WGUIDE1 ACCORDING TO THE BASE FREQUENCY, INTERVAL AND THE COUNTER (LOCATION IN SERIES)
          else                                            ; OTHERWISE MUST BE ARITHMETIC MODE
kfreq2    =         (kfreq+(kfreq*(icount-1)*kint)) * semitone(kRnd) ; DEFINE FREQUENCY FOR THIS WGUIDE1 ACCORDING TO THE BASE FREQUENCY, INTERVAL AND THE COUNTER (LOCATION IN SERIES)
          endif                                           ; END OF CONDITIONAL
          if abs(kfreq2)>sr/3||abs(kfreq2)<20 then        ; IF FREQUENCY IS OUTSIDE OF A SENSIBLE RANGE JUMP THE CREATION OF THE WGUIDE1 ALTOGETHER
asig      =         0
          else
kramp     linseg    0, 0.001, 1
kfreq2    portk     kfreq2, kPortTime*kramp
          if gkFilterType==1 then
asig      wguide1   ain, kfreq2, kcutoff, kfeedback       ; CREATE THE WGUIDE1 SIGNAL
          else
asig      streson   ain, kfreq2, kfeedback
; asig butlp asig,a(kcutoff)
asig      clfilt    asig, kcutoff, 0, 2
          endif
          if kLowCut==1 then
asig      buthp     asig, kfreq2
asig      buthp     asig, kfreq2
          endif
          endif
          if icount<imax then                             ; IF THERE ARE STILL MORE WGUIDES TO CREATE IN THE STACK...
amix      filterstack ain, kfreq, kRndFactor, kcutoff, kLowCut, kfeedback, kint, kPortTime, ktype, icount+1, imax ; CALL THE UDO AGAIN
          endif                                           ; END OF CONDITIONAL
skip:                                                     ; LABEL - SKIP TO HERE IF THE FREQUENCY WAS OUT OF RANGE
          xout      asig + amix                           ; SEND MIX OF ALL AUDIO BACK TO CALLER INSTRUMENT
          endop                                           ; END OF UDO

          instr     1
gkInSigMode init      1                                   ; Audio input, 1 to 4: Live | Dust | P.Noise | W.Noise
gkinput   init      1                                     ; Frequency input, 1 to 3: Freq. | Note Number | Keyboard

          if gkInSigMode==1 then
gasigL    diskin2   "fox.wav", 1, 0, 1                    ; the live input
gasigR    =         gasigL
          elseif gkInSigMode==2 then                      ; &&gkinput!=1(temporaraily shelved) ; don't generate dust if 'keyboard' input is selected. It will be generated in instr 2.
gasigL    dust2     0.5, 10*randomh:k(0.5, 2, 4)
gasigR    dust2     0.5, 10*randomh:k(0.5, 2, 4)
gasigL    tone      gasigL, cpsoct(randomh:k(4, 14, 50))
gasigR    tone      gasigR, cpsoct(randomh:k(4, 14, 50))
          elseif gkInSigMode==3 then
gasigL    =         pinker()*0.2
gasigR    =         pinker()*0.2
          else
gasigL    noise     0.2, 0
gasigR    noise     0.2, 0
          endif

kporttime linseg    0, 0.001, 0.03

gkfreq    init      150                                   ; Frequency, 1 to 5000
gkNoteNumber init      50                                 ; Note number, 10 to 110
; gkfreq  portk  gkfreq,kporttime
gkCutoffMode init      1                                  ; Filter: Cutoff, 1 to 2: Fixed | Ratio
gkcutoff  =         8000                                  ; Hertz, 20 to 22000
gkcutoff  portk     gkcutoff, kporttime
gkCutoffRatio init      21                                ; Ratio, 1 to 60
gkfeedback =         0.99                                 ; Feedback, -0.99999 to 0.99999
gkfeedback portk     gkfeedback, kporttime
gkinterval init      0.25                                 ; Interval, -12 to 12
; gkinterval portk  gkinterval,kporttime
gkmax     init      11                                    ; Number, 1 to 100
gkmin     init      1                                     ; Lowest, 1 to 100
ktype     init      2                                     ; Spacing, 1 to 2: Geometric | Arithmetic

gktype    =         ktype - 1                             ; COMBOBOX TO 0-1
gkAtt     init      0.05                                  ; Envelope: Attack, 0.05 to 10
gkDec     init      0.05                                  ; Envelope: Decay, 0.05 to 2
gkRel     init      15                                    ; Envelope: Release, 0.05 to 20
gkMix     init      1                                     ; Mix, 0 to 1
gkamp     init      0.7                                   ; Level, 0 to 2
gkPortamento init      0.1                                ; Portamento, 0.1 to 99
gkdual    init      0                                     ; Reflect
gkLowCut  init      0                                     ; Low cut
gkStWidth init      0                                     ; Width, -0.5 to 0.5
gkRndFactor init      0                                   ; Random, 0 to 5
gkTune    =         0                                     ; Tune, -100 to 100
gkTune    *=        0.01                                  ; CONVERT FROM CENTS TO SEMITONES
gkLDiff   =         semitone(-gkStWidth+gkTune)
gkRDiff   =         semitone(gkStWidth+gkTune)
gkIterations init      1                                  ; Strength, 1 to 4: Single | Double | Triple | Quadruple
gkFilterType init      1                                  ; Filter: Type, 1 to 2: wguide1 | streson
          if changed(gkCutoffMode)==1 then
          if gkCutoffMode==1 then
          chnset    "visible(1)", "cutoff_ident"
          chnset    "visible(0)", "CutoffRatio_ident"
          else
          chnset    "visible(0)", "cutoff_ident"
          chnset    "visible(1)", "CutoffRatio_ident"
          endif
          endif

          if changed(gkinput)==1 then
          if gkinput==1 then                              ; frequency
          chnset    "visible(1)", "freqID0"
          chnset    "visible(1)", "freqID1"
          chnset    "visible(1)", "freqID2"
          chnset    "visible(0)", "NNID0"
          chnset    "visible(0)", "NNID1"
          chnset    "visible(0)", "NNID2"
          elseif gkinput==2 then                          ; note number
          chnset    "visible(0)", "freqID0"
          chnset    "visible(0)", "freqID1"
          chnset    "visible(0)", "freqID2"
          chnset    "visible(1)", "NNID0"
          chnset    "visible(1)", "NNID1"
          chnset    "visible(1)", "NNID2"
          else                                            ; keyboard
          chnset    "visible(0)", "freqID0"
          chnset    "visible(0)", "freqID1"
          chnset    "visible(0)", "freqID2"
          chnset    "visible(0)", "NNID0"
          chnset    "visible(0)", "NNID1"
          chnset    "visible(0)", "NNID2"
          endif
          endif

          event_i   "i", 2, 0.001, -1                     ; start instr 2 at startup

          if changed(gkinput)==1 then                     ;
          if gkinput<3 then
          event     "i", 2, 0, -1
          endif
          endif
          endin

          instr     2
; MIDI AND GUI INTEROPERABILITY
iMIDIflag =         0                                     ; IF MIDI ACTIVATED = 1, NON-MIDI = 0
          mididefault 1, iMIDIflag                        ; IF NOTE IS MIDI ACTIVATED REPLACE iMIDIflag WITH '1'

          if iMIDIflag==1 then                            ; IF THIS IS A MIDI ACTIVATED NOTE...
inum      =         p4
ivel      =         0+p5*(1-(0))/127
p1        =         p1 + (rnd(1000)*0.0001)
          if gkinput<3 then
          turnoff
          endif
icps      =         cpsmidinn(p4)                         ; READ MIDI PITCH VALUES - THIS VALUE CAN BE MAPPED TO GRAIN DENSITY AND/OR PITCH DEPENDING ON THE SETTING OF THE MIDI MAPPING SWITCHES
kfreq     init      icps
          else
          if gkinput==1 then                              ; frequency input
kfreq     =         gkfreq
          elseif gkinput==2 then                          ; note number input
kfreq     =         cpsmidinn(gkNoteNumber)
          endif
          endif                                           ; END OF THIS CONDITIONAL BRANCH

          if trigger:k(gkinput,2.5,0)==1&&iMIDIflag==0 then ; turnoff non-midi notes if keyboard mode is selected
          turnoff
          endif

kRelease  release

; INPUT SIGNAL ENVELOPE
aenv      linsegr   0, i(gkAtt), 1, i(gkDec), 0

; generating asig within MIDI instrument seems unreliable so is shelved in the meantime...

asigL     =         gasigL * aenv
asigR     =         gasigR * aenv

; DERIVE LOWPASS FILETR CUTOFF DEPENDING UPON MODE SELECTION
          if gkCutoffMode==2 then
kcutoff   limit     gkCutoffRatio*kfreq, 20, sr/2
          else
kcutoff   =         gkcutoff
          endif

; PORTAMENTO TIME FUNCTION
kPortTime linseg    0, 0.001, 1
kPortTime *=        gkPortamento

kchange   changed   gkmax, gkmin, gkIterations, gkdual, gkFilterType, gkLowCut ; reiniting can also smooths interruptions and prevent very loud clicks
          if kchange==1 then                              ; IF NUMBER OF WGUIDE1S NEEDED OR THE START POINT IN THE SERIES HAS CHANGED...
          reinit    update                                ; REINITIALISE THE STACK CREATION
          endif
update:                                                   ; REINIT FROM HERE
; CALL THE UDO. (ONCE FOR EACH CHANNEL.)
aresL     filterstack asigL, kfreq*gkLDiff, gkRndFactor, kcutoff, gkLowCut, gkfeedback, gkinterval, kPortTime, gktype, i(gkmin), i(gkmax)+i(gkmin)-1
aresR     filterstack asigR, kfreq*gkRDiff, gkRndFactor, kcutoff, gkLowCut, gkfeedback, gkinterval, kPortTime, gktype, i(gkmin), i(gkmax)+i(gkmin)-1
          if i(gkIterations)>1 then
aresL     filterstack aresL*0.03, kfreq*gkLDiff, gkRndFactor, kcutoff, gkLowCut, gkfeedback, gkinterval, kPortTime, \
                      gktype, i(gkmin), i(gkmax)+i(gkmin)-1
aresR     filterstack aresR*0.03, kfreq*gkRDiff, gkRndFactor, kcutoff, gkLowCut, gkfeedback, gkinterval, kPortTime, \
                      gktype, i(gkmin), i(gkmax)+i(gkmin)-1
          endif
          if i(gkIterations)>2 then
aresL     filterstack aresL*0.03, kfreq*gkLDiff, gkRndFactor, kcutoff, gkLowCut, gkfeedback, gkinterval, kPortTime, \
                      gktype, i(gkmin), i(gkmax)+i(gkmin)-1
aresR     filterstack aresR*0.03, kfreq*gkRDiff, gkRndFactor, kcutoff, gkLowCut, gkfeedback, gkinterval, kPortTime, \
                      gktype, i(gkmin), i(gkmax)+i(gkmin)-1
          endif
          if i(gkIterations)>3 then
aresL     filterstack aresL*0.03, kfreq*gkLDiff, gkRndFactor, kcutoff, gkLowCut, gkfeedback, gkinterval, kPortTime, \
                      gktype, i(gkmin), i(gkmax)+i(gkmin)-1
aresR     filterstack aresR*0.03, kfreq*gkRDiff, gkRndFactor, kcutoff, gkLowCut, gkfeedback, gkinterval, kPortTime, \
                      gktype, i(gkmin), i(gkmax)+i(gkmin)-1
          endif

          if i(gkdual)==1 then                            ; DUAL DIRECTION WGUIDE1S SELECTED (NOTE NEGATIVE 'kinterval'
          if i(gkmin)==1 then                             ; DON'T DOUBLE UP FUNDEMENTAL IF 'Lowest' IS '1'
imin      =         i(gkmin)+1
imax      =         i(gkmax)+i(gkmin)-2
          else
imin      =         i(gkmin)
imax      =         i(gkmax)+i(gkmin)-1
          endif
          if gkmin==1&&gkmax==1 kgoto skip                ; IF 'Num.wguides' AND 'Lowest' ARE BOTH '1', DON'T CREATE ANY REFLECTED WGUIDE1S AT ALL
aresL2    filterstack asigL, kfreq*gkLDiff, gkRndFactor, kcutoff, gkLowCut, gkfeedback, -gkinterval, kPortTime, gktype, imin, imax
aresR2    filterstack asigR, kfreq*gkRDiff, gkRndFactor, kcutoff, gkLowCut, gkfeedback, -gkinterval, kPortTime, gktype, imin, imax
          if i(gkIterations)>1 then
aresL2    filterstack aresL2*0.03, kfreq*gkLDiff, gkRndFactor, kcutoff, gkLowCut, gkfeedback, -gkinterval, kPortTime, gktype, imin, imax
aresR2    filterstack aresR2*0.03, kfreq*gkRDiff, gkRndFactor, kcutoff, gkLowCut, gkfeedback, -gkinterval, kPortTime, gktype, imin, imax
          endif
          if i(gkIterations)>2 then
aresL2    filterstack aresL2*0.03, kfreq*gkLDiff, gkRndFactor, kcutoff, gkLowCut, gkfeedback, -gkinterval, kPortTime, gktype, imin, imax
aresR2    filterstack aresR2*0.03, kfreq*gkRDiff, gkRndFactor, kcutoff, gkLowCut, gkfeedback, -gkinterval, kPortTime, gktype, imin, imax
          endif
          if i(gkIterations)>3 then
aresL2    filterstack aresL2*0.03, kfreq*gkLDiff, gkRndFactor, kcutoff, gkLowCut, gkfeedback, -gkinterval, kPortTime, gktype, imin, imax
aresR2    filterstack aresR2*0.03, kfreq*gkRDiff, gkRndFactor, kcutoff, gkLowCut, gkfeedback, -gkinterval, kPortTime, gktype, imin, imax
          endif
aresL     +=        aresL2
aresR     +=        aresR2
skip:
          endif
aresL     dcblock2  aresL
aresR     dcblock2  aresR
          rireturn                                        ; RETURN FROM REINIT

; EXTEND RELEASE
kenv      linsegr   1, i(gkRel), 0
aresL     =         aresL * kenv
aresR     =         aresR * kenv
ktime     timeinsts
krms      rms       aresL, 3
          if krms<0.00001&&ktime>0.2&&iMIDIflag==1 then
          turnoff2  p1, 4, 0
          endif

; WET_DRY MIX
aOutL     ntrpol    asigL, aresL, gkMix
aOutR     ntrpol    asigR, aresR, gkMix

          outs      (aOutL*gkamp)*.04, (aOutR*gkamp)*.04  ; SEND wguide OUTPUT TO THE AUDIO OUTPUTS AND SCALE USING THE FLTK SLIDER VARIABLE gkamp
          endin
</CsInstruments>
<CsScore>
i 1 0 40
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.57 48 100
i 2 0.6 0.57 55 80
i 2 1.2 0.57 60 90
i 2 1.8 0.57 63 85
i 2 2.4 0.57 67 95
i 2 3   0.57 72 110
i 2 3.6 0.57 70 90
i 2 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
