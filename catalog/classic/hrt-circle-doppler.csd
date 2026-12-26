<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-circle-doppler.csd: Around the Listener
; Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gisine    ftgen     0, 0, 4096, 10, 1                ; A SINE WAVE FUNCTION TABLE IS DEFINED

          instr     10                               ; GUI
gkfreq    init      0.2                              ; Frequency of rotation hertz, -5 to 5
gkAmpDepth init      0.702                           ; Central edge, 0 to 1
gkAmpPhase init      0.5                             ; Orientation radians, 0 to 1
gkPanDepth init      0.518                           ; Panning width, 0 to 1
gkDopDep  init      0.0418                           ; Doppler depth, 0 to 0.1
gkOutGain init      0.7                              ; Output gain, 0 to 1
          endin

          instr     1
iporttime =         0.1                              ; CREATE 'PORTAMENTO TIME' CONSTANT VALUE
kporttime linseg    0, 0.001, iporttime, 1, iporttime ; CREATE 'PORTAMENTO TIME' RISING FUNCTION
kAmpPhase portk     gkAmpPhase, kporttime            ; APPLY PORTAMENTO TO gkAmpPhase. CREATE NEW OUTPUT VARIABLE kAmpPhase (GLOBAL VARIABLES CAN'T BE BOTH INPUT AND OUTPUT)
kDopDep   portk     gkDopDep, kporttime              ; APPLY PORTAMENTO TO gkDopDep. CREATE NEW OUTPUT VARIABLE kDopDep (GLOBAL VARIABLES CAN'T BE BOTH INPUT AND OUTPUT)
aDopDep   interp    kDopDep
asig      pinkish   0.3                              ; DEFINE SOUND SOURCE (PINK NOISE) FOR THIS EXAMPLE
asig      butbp     asig, 500, 10                    ; BANDPASS FILTER PINK NOISE TO GIVE asig A 'WHISTLING' CHARACTERISTIC. THIS FILTERING CAUSES A LOSS OF SIGNAL POWER WHICH MUST LATER BE COMPENSATED FOR

aAmp      osciliktp gkfreq, gisine, kAmpPhase        ; AN LFO DEFINES A VARIABLE USED TO MODULATE AMPLITUDE (NOTE: VARIABLE PHASE). THIS MODELS THE LOCATION WITHIN THE CIRCLE FROM WHICH WE ARE LISTENING. NO AMPLITUDE MODULATION REPRESENT REPRESENTS OUR LISTENING POSITION BEING EXACTLY CENTRAL, MAXIMUM MODULATION REPRESENTS US BEING NEAR TO THE EDGE OF A LARGE CIRCLE. THE CONTROL OVER PHASE OF THIS LFO REPRESENTS WHICH EDGE WE ARE CLOSER TO.
aAmp      =         (aAmp * 0.5 * gkAmpDepth) + 0.5  ; RESCALE AND OFFSET AMPLITUDE MODULATION LFO

aPan      oscili    (gkPanDepth * 0.5), gkfreq, gisine, 0.75 ; AN LFO DEFINES A VARIABLE FOR PANNING CONTROL - I.E. WHETHER SOUND IS CURRENTLY TO OUT LEFT OR TO OUT RIGHT. NOTE THAT PHASE IS 0.75 AND THEREFORE 0.75 RADIANS (OR 270 DEGREES OUT OF PHASE) WITH THE DELAY MODULATION
aPan      =         aPan + 0.5                       ; OFFSET PANNING LFO

iMaxDelay =         1                                ; DEFINE A VARIABLE THAT WILL BE USE FOR 'MAXIMUM DELAY TIME' (BUFFER LENGTH)
aDelay    oscili    aDopDep, gkfreq, gisine, 0       ; AN LFO DEFINES A VARIABLE FOR DELAY TIME (NOTE PHASE AT ZERO)
aDelay    =         aDelay + aDopDep                 ; DELAY TIME VARIABLE 'aDelay' IS OFFSET TO STAY WITHIN THE POSITIVE DOMAIN
aBuff     delayr    iMaxDelay                        ; DEFINE DELAY BUFFER STATING ITS LENGTH
aDelay    deltap3   aDelay+0.001                     ; TAP DELAY BUFFER
          delayw    asig                             ; SIGNAL WRITTEN INTO BEGINING OF DELAY BUFFER

asig      =         aDelay * aAmp * 100 * gkOutGain  ; APPLY AMPLITUDE MODULATION RESCALING CONSTANT AND OUTPU GAIN SLIDER TO SIGNAL OUTPUT BY DELAY

aL, aR    pan2      asig, aPan, 1                    ; APPLY PANNING TO SIGNAL OUTPUT FROM AMPLITUDE MODUALTION STAGE USING pan2 OPCODE
          outs      aL, aR                           ; SEND AUDIO TO OUTPUTS
          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 10 0 -1  ; GUI

i 1 0 12
</CsScore>
</CsoundSynthesizer>
