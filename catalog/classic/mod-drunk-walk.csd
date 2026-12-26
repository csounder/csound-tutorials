<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-drunk-walk.csd: Drunk Walk on a Pentatonic Scale
; Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; INITIAL INDEX VALUE (FROM WHERE IN THE giscale TABLE WE WILL BEGIN READING FROM)
giindex   init      5

; TABLE STORING PCH VALUES USED IN THE DRUNK WALK
; 0   1    2    3    4    5    6    7    8    9    10   11   12   13   14   15
giscale   ftgen     0, 0, 32, -2, 6.00, 6.03, 6.05, 6.07, 6.10, 7.00, 7.03, 7.05, 7.07, 7.10, 8.00, 8.03, 8.05, 8.07, 8.10, 9.00

          instr     10                              ; GUI
ktrig     metro     10
          if (ktrig == 1) then
gkBoundary init      0                              ; Boundary rule, 0 to 2: None | Bounce | No Repeats
gkTrigFreq init      2.01                           ; Speed of walk, 0.1 to 20
gkoutgain init      0.5                             ; Output gain, 0 to 1
          endif
          endin

          instr     1                               ; NOTE TRIGGERING INSTRUMENT
ktrigger  metro     gkTrigFreq                      ; CREATE A METRONOME OF MOMENTARY '1's

; TRIGGER | MINTIM | MAXNUM | INSNUM | WHEN | KDUR
          schedkwhen ktrigger, 0, 0, p1+1, 0, 0.01  ; TRIGGER NEXT INSTRUMENT METRONOMICALLY
          endin

          instr     2                               ; PROCESS DRUNK WALK
istep     random    0, 2                            ; STEP VALUE SET TO RANDOM FLOAT BETWEEN 0 AND 2
istep     =         (int(istep)*2)-1                ; istep WILL BE EITHER 1 OR -1
iindex    =         giindex + istep                 ; ADD RANDOM VALUE TO OLD INDEX VALUE

          if gkBoundary!=1 goto SKIP1               ; IF BOUNDARY MODE IS SET TO 'BOUNCE'
          if iindex==-1 then                        ; IF INDEX PUSHES BELOW BOUNDARY...
iindex    =         1                               ; ...SET TO ONE ABOVE MINIMUM
          elseif iindex==16 then                    ; IF INDEX PUSHES BEYOND BOUNDARY...
iindex    =         14                              ; ...BOUNCE TO ONE BELOW BOUNDARY
          endif                                     ; END OF CONDITIONAL BRANCHING
          goto SKIP2                                ; GOTO LABEL
SKIP1:
iindex    limit     iindex, 0, 15                   ; LIMIT INDEX VALUE WITHIN TABLE LIMITS
          if iindex == giindex&&gkBoundary==2 goto SKIP3 ; NO REPEATS
SKIP2:                                              ; LABEL
          turnoff2  3, 1, 1                         ; TURNOFF 'OLD' NOTE TO PREVENT POLYPHONY
; i   strt  dur   p4
          event_i   "i", p1+1, 0.01, 8, giindex     ; PLAY A NOTE USING NEXT INSTRUMENT
SKIP3:                                              ; LABEL
giindex   =         iindex                          ; GLOBAL INDEX (USED AS THE 'OLD' INDEX VALUE FOR COMPARISON IN NEXT PERFORMANCE PASS)

          turnoff                                   ; TURN THIS INSTRUMENT OFF
          endin

          instr     3
ipch      table     p4, giscale                     ; READ PCH VALUE FROM TABLE USING INDEX
aenv      linsegr   0, 0.005, 1, p3-0.105, 1, 0.1, 0 ; AMPLITUDE ENVELOP WITH RELEASE STAGE
iplk      random    0.1, 0.3                        ; SLIGHTLY RANDOMIZE PLUCK POSITION
asig      wgpluck2  0.98, 1, cpspch(ipch), iplk, 0.6 ; PLUCKED STRING PHYSICAL MODEL
asig      =         asig  * aenv * gkoutgain        ; SCALE AUDIO SIGNAL USING AMPLITUDE ENVELOPE AND OUTPUT GAIN SLIDER
          outs      asig, asig                      ; SEND AUDIO TO OUTPUTS
          endin
</CsInstruments>
<CsScore>
i 10 0 36  ; GUI
i 1  0 12
</CsScore>
</CsoundSynthesizer>
