<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-spinning-source.csd: A Spinning Source
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gisine    ftgen     0, 0, 131072, 10, 1

          instr     1
gkinput   init      1                             ; input, 1 to 4: left | right | mixed | test
kfreq     =         0.2                           ; freq, -10 to 10
kAmpDepth init      0.7                           ; AmpDepth, 0 to 1
kAmpPhase =         0.5                           ; AmpPhase, 0 to 1
kPanDepth init      1                             ; PanDepth, 0 to 1
kDopDep   =         0.003                         ; DopDep, 0 to 0.03
kRvbScaling init      0.3                         ; RvbScaling, 0 to 1
kRvbTime  init      0.7                           ; RvbTime, 0.3 to 0.99
kRvbFilt  init      4000                          ; RvbFilt, 20 to 20000
kmix      init      1                             ; mix, 0 to 1
kOutGain  init      0.7                           ; OutGain, 0 to 1
kRvbOnOff init      1                             ; RvbOnOff
kRandSpeed init      0                            ; RandSpeed

; INPUT
aL        diskin2   "fox.wav", 1, 0, 1            ; the live input
aR        =         aL
          if gkinput=1 then
asig      =         aL
          elseif gkinput=2 then
asig      =         aR
          elseif gkinput=3 then
asig      =         (aL+aR)*0.677
          else
; INPUT TONE=============================================(for testing)
asig      vco2      .5, 300                       ; GENERATE TONE
asig      tone      asig, 1200                    ; LOW PASS FILTER TO SOFTEN THE TONE
          endif

          if kRandSpeed=1 then
kfreq     jspline   kfreq, 1, 4
          endif

kporttime linseg    0, 0.001, 0.1                 ; CREATE 'PORTAMENTO TIME'. A FUNCTION THAT RISES QUICKLY FROM ZERO TO A HELD VALUE.
kAmpPhase portk     kAmpPhase, kporttime          ; APPLY PORTAMENTO TO gkAmpPhase. CREATE NEW OUTPUT VARIABLE kAmpPhase (GLOBAL VARIABLES CAN'T BE BOTH INPUT AND OUTPUT)
kDopDep   portk     kDopDep, kporttime            ; APPLY PORTAMENTO TO gkDopDep. CREATE NEW OUTPUT VARIABLE kDopDep (GLOBAL VARIABLES CAN'T BE BOTH INPUT AND OUTPUT)

aAmp      osciliktp kfreq, gisine, kAmpPhase      ; AN LFO DEFINES A VARIABLE USED TO MODULATE AMPLITUDE (NOTE: VARIABLE PHASE). THIS MODELS THE LOCATION WITHIN THE CIRCLE FROM WHICH WE ARE LISTENING. NO AMPLITUDE MODULATION REPRESENT REPRESENTS OUR LISTENING POSITION BEING EXACTLY CENTRAL, MAXIMUM MODULATION REPRESENTS US BEING NEAR TO THE EDGE OF A LARGE CIRCLE. THE CONTROL OVER PHASE OF THIS LFO REPRESENTS WHICH EDGE WE ARE CLOSER TO.
aAmp      =         (aAmp * 0.5 * kAmpDepth) + 0.5 ; RESCALE AND OFFSET AMPLITUDE MODULATION LFO

aPan      oscili    (kPanDepth * 0.5), kfreq, gisine, 0.75 ; AN LFO DEFINES A VARIABLE FOR PANNING CONTROL - I.E. WHETHER SOUND IS CURRENTLY TO OUT LEFT OR TO OUT RIGHT. NOTE THAT PHASE IS 0.75 AND THEREFORE 0.75 RADIANS (OR 270 DEGREES OUT OF PHASE) WITH THE DELAY MODULATION
aPan      =         aPan + 0.5                    ; OFFSET PANNING LFO

iMaxDelay =         1                             ; DEFINE A VARIABLE THAT WILL BE USE FOR 'MAXIMUM DELAY TIME' (BUFFER LENGTH)
aDelTim   oscili    kDopDep, kfreq, gisine, 0     ; AN LFO DEFINES A VARIABLE FOR DELAY TIME (NOTE PHASE AT ZERO)
aDelTim   =         aDelTim + kDopDep             ; DELAY TIME VARIABLE 'aDelay' IS OFFSET TO STAY WITHIN THE POSITIVE DOMAIN

; vdelayxw IS USED FOR THE DELAY READ/WRITE AS IT MODULATES THE WRITE POINTER RATHER THAN THE READ POINTER.
; THIS IS MORE APPROPRIATE IN THIS EXAMPLE AS THE SOURCE IS MOVING BUT THE POINT OF LISTENING IS STATIONARY
aDelTap   vdelayxw  asig, aDelTim, iMaxDelay, 16

aL, aR    pan2      aDelTap, aPan, 1              ; APPLY PANNING TO SIGNAL OUTPUT FROM DELAY USING pan2 OPCODE. CREATE A NEW

aL        =         aL * (aAmp^0.5)               ; APPLY AMPLITUDE MODULATION (CREATE A NEW AUDIO SIGNAL - DRY (UN-REVERBERATED) SIGNAL)
aR        =         aR * (aAmp^0.5)               ; APPLY AMPLITUDE MODULATION (CREATE A NEW AUDIO SIGNAL - DRY (UN-REVERBERATED) SIGNAL)

          if kRvbOnOff=1 then
aRvbL, aRvbR reverbsc  aL, aR, kRvbTime, kRvbFilt ; REVERB (UNAFFECTED BY AMPLITUDE MODULATION)
aL        =         (aL+(aRvbL*kRvbScaling))
aR        =         (aR+(aRvbL*kRvbScaling))
          endif

aL        ntrpol    asig, aL, kmix
aR        ntrpol    asig, aR, kmix

          outs      aL * kOutGain, aR * kOutGain  ; SEND AUDIO TO OUTPUTS. MIX DRY AND REVERBERATED SIGNALS.
          endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
