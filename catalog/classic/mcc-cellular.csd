<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-cellular.csd: Cellular Automata
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

giInitTable ftgen     1, 0, 64, -2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0 ; initial states table
giOutTable ftgen     2, 0, 64, 2, 0                ; output states table
giRuleFunc ftgen     3, 0, -27, -2, 0, 1, 0, 1, 0, 0, 0, 1, 0, 0, 1, 0, 1, 0, 0, 1, 0, 0, 1, 1, 0, 1, 0, 0 ; rule function table

          opcode    TriggerToGatei, k, ki
ktrig, idur xin
kdlytrig  delayk    ktrig, idur
kgate     samphold  ktrig, ktrig + kdlytrig
          xout      kgate
          endop

          instr     1
kgenerate init      0                              ; generate
kreinit   init      0                              ; reinit
kAutoGenerate init      1                          ; AutoGenerate
kCRate    init      0.2                            ; rate, 0 to 8

ktrig     trigger   kgenerate, 0.5, 0              ; generate a 'bang' if manual trigger button (Trigger) is pressed
kReinitTrig trigger   kreinit, 0.5, 0              ; generate a 'bang' if reinitialise cell group trigger button (Restart) is pressed

          if kAutoGenerate==1 then                 ; if 'Auto' is 'on'...
kAutoTrig metro     kCRate                         ; metronome
ktrig     +=        kAutoTrig                      ; add metronome triggers to manual triggers
          endif

kRuleLen  init      8                              ; RuleLen, 1 to 27
kRuleLen  init      8                              ; initial value for rule length (zero would cause a crash)
kradius   init      2                              ; radius, 1 to 2
kradius   init      1                              ; initial value for radius (zero would cause a crash)
kelements init      32                             ; elements, 1 to 64
kelements init      32                             ; initial value for number of elements (zero would cause a crash)
kiter     init      0                              ; number of iterations we are away from the initial state

          if changed(kelements)==1 then            ; if number of elements counter has been changed...
Smsg      sprintfk  "size(%d, 33)", 25*kelements*0.5 ; new length string
          chnset    Smsg, "InputRange"             ; send to input group bracket
          chnset    Smsg, "OutputRange"            ; send to output group bracket
          endif

          if changed(kRuleLen)==1 then             ; if rule length counter has been changed...
Smsg      sprintfk  "size(%d, 45)", 25*kRuleLen    ; new length string
          chnset    Smsg, "RuleRange"              ; send to rule function bracket
          endif

kIChange  changed   kRuleLen, kradius, kelements   ;
          if kIChange==1 then                      ; if any of these i-rate parameters has been changed
          reinit    UPDATE                         ; begin a reinitialisation pass from the label
          endif
          if kReinitTrig==1||kIChange==1 then      ; if 'Restart' button has been pressed
kiter     =         0                              ; reset iterations counter
          chnset    kiter, "iter"                  ; send zero value to GUI counter
          endif

UPDATE:                                            ; reinitialise from here
          vcella    ktrig, kReinitTrig, giOutTable, giInitTable, giRuleFunc, i(kelements), i(kRuleLen), i(kradius)

          if ktrig==1 then                         ; if a trigger has been generated...
kiter     +=        1                              ; ...increment iterations counter
          chnset    kiter, "iter"                  ; send new value to counter
          chnset    "tablenumber(2)", "OutTable"   ; update table display of cell output states
          endif

; SONIFICATION
ksonify   init      1                              ; sonify
          if ksonify==1 then
          if kReinitTrig==1 then
          reinit    NEW_RANDOM_ROW
          endif
NEW_RANDOM_ROW:
girnd     ftgen     999, 0, 128, 21, 1             ; set random distribution (32 uniform random values in the range 0-1)

          rireturn
ksync     init      2                              ; sync
ksync     init      2
          if changed(ksync)==1 then
          if ksync==1 then
          chnset    "visible(1)", "NRateID"
          chnset    "visible(0)", "SyncRepeatsID"
          else
          chnset    "visible(1)", "NRateID"
          chnset    "visible(0)", "SyncRepeatsID"
          endif
          endif

          if ksync==2&&kAutoGenerate==1 then       ; sync to cell metronome (only also if it as running)
          if ktrig==1 then                         ; resync note metronome to cell metronome
          reinit    RESET_METRO
          endif
RESET_METRO:
iSyncRepeats =         4                           ; SyncRepeats, 1 to 16
kNTrig    metro     kCRate*iSyncRepeats*kelements  ; mstronome synced to cell metronome
          rireturn
          else                                     ; free metronome
kNRate    init      8                              ; NRate, 1 to 72
kNTrig    metro     kNRate                         ; metronome to trigger notes
          endif
kstep     init      0                              ; initial step
          if kNTrig==1 then                        ; if metronome trigger is received
kact      table     kstep, giOutTable              ; read cell state 1=alive 0=dead
          if kact==1 then                          ; if 'alive'
kNoteDur  init      0.1                            ; NoteDur, 0.01 to 0.5
          event     "i", 2, 0, kNoteDur, kstep     ; play a note
          endif
kstep     wrap      kstep+1, 0, kelements          ; increment step counter
          endif
          endif
          endin

          instr     2                              ; sonification
iRndAmp   random    0.5, 1                         ; random amplitude (to make sonification a little less mechanical)
iAmp      =         0.3                            ; NoteAmp, 0 to 1
iNC       =         100                            ; NoteCentre, 0 to 127
iNR       =         64                             ; NoteRange, 0 to 72
irnd      table     p4, girnd                      ; read fixed random value for this cell
inote     limit     iNC + ((irnd-0.5)*iNR), 0, 127 ; note number (offset + random offset). Limited 0 - 127.
p3        =         p3 * octave((52-inote)/24)     ; scale duration according to note number. (Higher notes shorter, lower notes longer)
aenv      expon     1, p3, 0.0001                  ; amplitude envelope
acps      expon     cpsmidinn(inote), p3, cpsmidinn(inote)/8 ; glissando
asig      poscil    (aenv-0.0001)*iAmp*iRndAmp, acps ; audio oscillator
asig      *=        poscil:a(1, 100)               ; ring modulate
ipan      random    0.4, 0.6                       ; random pan value (to make sonification a little less mechanical)
aL, aR    pan2      asig, ipan                     ; stereo panned
          outs      aL*5.4, aR*5.4                 ; send audio to outputs
          endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
