<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-glockenspiel.csd: Glockenspiel
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

; function tables containing modal ratios, Q values and dB values
; Must be in this order: Ratios, Qs, Amps(dBs)
; Must all contain the same number of members
giGlockenspielRatios ftgen     0, 0, 0, -2, 1567.982/1567.982, 4400/1567.982, 6430/1567.982, 8370/1567.982, \
                      3140/1567.982, 10420/1567.982, 12420/1567.982, 13840/1567.982, 17025/1567.982, 20515/1567.982
giGlockenspielQs ftgen     0, 0, 0, -2, 3000, 600, 1700, 1000, 2000, 800, 4000, 2000, 3300, 3000
giGlockenspieldBs ftgen     0, 0, 0, -2, -10, -19, -27, -8, -37, -31, -35, -23, -28, -27

giTestRatios ftgen     0, 0, 0, -2, 1
giTestQs  ftgen     0, 0, 0, -2, 1000
giTestdBs ftgen     0, 0, 0, -2, -6

; giRndPitches f # time size 21 type level [arg1  [arg2]]
giRndRatios ftgen     0, 0, 1028576, 21, 6, 1
giNotesActive[] init      128

; UDO that defines a single mode partial (recursive according to members in function table)
          opcode    ModePartial, a, aikio
aImp, iCPS, kSus, iRatios, iCount xin                      ; read in variables
iRandOS   =         0.01                                   ; random offset ratio of partials to add a bit of variation
iCPSL     =         iCPS * table:i(iCount, iRatios) * ( octave( table(iCount+int(iCPS), giRndRatios) *iRandOS) ) ; derive freq value for this partial
iQL       =         table:i(iCount, iRatios + 1) * 2       ; derive Q value for this partial
idBL      =         table:i(iCount, iRatios + 2)           ; derive dB value for this partial

kRMS      init      1
          if kRMS>0.00001 then
aMode     mode      aImp*ampdbfs(idBL), iCPSL, iQL * kSus  ; create mode filter
kRMS      rms       aMode
          else
aMode     =         0
          endif

          if iCount < ftlen(iRatios) then                  ; if more partials are needed...
aMix      ModePartial aImp, iCPS, kSus, iRatios, iCount+1  ; conditionally call UDO again
          endif
          xout      aMode + aMix                           ; mix subsequent partials with partials form this recursion and send back to caller instrument
          endop

          instr     1
iCPS      =         cpsmidinn(p4)                          ; read in MIDI note pitch in cycles per second
iVel      =         1*(p5/127)                             ; read in MIDI velocity
iNote     =         p4

kBSus     init      0                                      ; Bars: Sustain, -4 to 4
kBRel     init      0                                      ; Bars: Release, -8 to 0
kBLev     init      1                                      ; Bars: Level, 0 to 2

; IMPULSE SOUND
kMHard    init      0.75                                   ; Mallet: Hardness, 0 to 1
iMDamp    =         0                                      ; Mallet: Hold damping, 0 to 1
kEnv      expon     1, 0.001, 0.001                        ; a quickly decaying amplitude envelope for the impulse sound
aImp      rand      kEnv                                   ; create some noise
aImp      buthp     aImp, iCPS                             ; remove some low frequencies
aImp      butlp     aImp, cpsoct(6 + 8 * kMHard * iVel^3)  ; remove high frequencies according to the note velocity

; HOLDING A STRIKE WILL CAUSE A DAMPED HIT
          if iMDamp>0 then
kQ        expon     1, 1.02 - iMDamp, 0.01
          else
kQ        =         1
          endif

          if release:k()==1 then
kQ        =         1
iRel      limit     10*1567.982/iCPS, 1, 30
aRel      linsegr   1, iRel, 0
          else
aRel      =         1
          endif

          if release:k()==1 then
kQ        *=        octave(kBRel)
          endif

kPortTime linseg    0, 0.001, 0.02
kQ        portk     kQ, kPortTime

; call mode partials... (a recursive UDO)
aMix      ModePartial aImp, iCPS, kQ*octave(kBSus), giGlockenspielRatios
aMix      *=        aRel
aMix      *=        .3 * kBLev

          outs      aMix*2.2, aMix*2.2
          endin
</CsInstruments>
<CsScore>
; causes Csound to run for about 7000 years...

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
