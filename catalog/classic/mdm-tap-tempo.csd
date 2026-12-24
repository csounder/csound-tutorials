<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-tap-tempo.csd: Tap the Tempo
; Iain McCurdy. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gkTime    init      1                            ; INITIALISE VARIABLE FOR TIME GAP BETWEEN KEY PRESSES
gkDlyTim  init      1                            ; INITIALISE DELAY TIME VARIABLE USED IN THE DELAY EFFECT IN INSTR 4

          instr     1                            ; MIDI TRIGGERED INSTRUMENT - RECEIVES 'TAPS'
          event_i   "i", p1+2, 0, 0.001, i(gkTime) ; TRIGGER TEMPO CALCULATING INSTRUMENT
          event_i   "i", p1+1, 0, -1             ; START 'TIMER' INSTRUMENT (-1 DURATION INDICATES A MONPHONIC HELD NOTE)

          turnoff                                ; TURNOFF THIS INSTRUMENT IMMEDIATELY
          endin

          instr     2                            ; TIMER TO MEASURE TIME GAP BETWEEN KEY PRESSES
gkTime    timeinsts                              ; timeinsts OUTPUTS THE TIME SINCE THE START OF THE THIS NOTE BEING TRIGGERED
          endin

          instr     3                            ; CALCULATE CURRENT TEMPO BASED ON TIME GAP BETWEEN THE LAST TWO KEY PRESSES
gkDlyTim  init      p4                           ; SET DELAY TIME (FOR DELAY EFFECT IN INSTR 4) TO CURRENT TIME GAP VALUE
iTempo    =         60/p4                        ; DERIVE TEMPO FROM TIME GAP

          endin

          instr     4                            ; DELAY INSTRUMENT - TAKES LIVE AUDIO IN AS ITS INPUT
iMaxDlyTim init      10                          ; INITIALISE VARIABLE FOR MAXIMUM DELAY TIME
kDlyTim   limit     gkDlyTim, 0.001, iMaxDlyTim  ; LIMIT DELAY TIME TO PREVENT CRASHES

ain1      diskin2   "fox.wav", 1, 0, 1           ; the live input
aFeedback init      0                            ; INITIALISE FEEDBACK SIGNAL FOR FIRST k PASS
aBuffer   delayr    iMaxDlyTim                   ; DEFINE AUDIO BUFFER FOR DELAY
aTap      deltap3   kDlyTim                      ; READ AUDIO FROM A DELAY TAP FROM WITHIN THIS BUFFER
          delayw    ain1+(aFeedback)             ; WRITE AUDIO INTO THE DELAY BUFFER (MIXTURE OF LIVE IN AND FEEDBACK LOOP)
aFeedback =         aTap*.5                      ; DEFINE THE AUDIO FEEDBACK SIGNAL FOR THE NEXT k PASS
          outs      (aTap+ain1)*.5, (aTap+ain1)*.5 ; SEND AUDIO TO OUTPUTS (AND ATTENUATE)
          endin
</CsInstruments>
<CsScore>
i 1 0 0.001  ; INSTR 1 (SHORT NOTE)
i 4 0 36  ; INSTR 4 (DELAY) PLAYS FOR 1 HOUR
</CsScore>
</CsoundSynthesizer>
