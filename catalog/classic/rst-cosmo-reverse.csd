<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-cosmo-reverse.csd: COSMO: Reverse
; Iain McCurdy and Bernt Isak Wærstad. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Default argument values

; Toggle printing on/off

; Max and minimum values

; Reverse - 1 in / 1 out

          opcode    Reverse, a, akkk
ain, ktime, kspeed, kDryWet xin                ; READ IN INPUT ARGUMENTS

; Controller value scalings

ktime     scale     ktime, 3, 0.1
kspeed    scale     kspeed, 5, 1

          if 0 == 1 then
Stime     sprintfk  "Reverse time: %dms", ktime

Speed     sprintfk  "Reverse speed: %dx", kspeed
          endif

ktime     init      0.1
kspeed    init      0

ktrig1    changed   ktime                      ; IF ktime CONTROL IS MOVED GENERATE A MOMENTARY '1' IMPULSE
ktrig2    changed   kspeed
          if ktrig1==1 || ktrig2==1 then       ; IF A TRIGGER HAS BEEN GENERATED IN THE LINE ABOVE...
          reinit    UPDATE                     ; ...BEGIN A REINITILISATION PASS FROM LABEL 'UPDATE'
          endif                                ; END OF CONDITIONAL BRANCH

ienv      ftgentmp  0, 0, 1024, 7, 0, (1024*0.01), 1, (1024*0.98), 1, (0.01*1024), 0 ; ANTI-CLICK ENVELOPE SHAPE

UPDATE:                                        ; LABEL CALLED 'UPDATE'
itime     =         i(ktime)                   ; CREATE AN I-TIME VERSION OF ktime
ispeed    =         i(kspeed)
aptr      phasor    (2/itime) * ispeed         ; CREATE A MOVING PHASOR THAT WITH BE USED TO TAP THE DELAY BUFFER
aptr      =         aptr*itime                 ; SCALE PHASOR ACCORDING TO THE LENGTH OF THE DELAY TIME CHOSEN BY THE USER
aenv      poscil    1, (2/itime)*ispeed, ienv  ; CREATE A CYCLING AMPLITUDE ENVELOPE THAT WILL SYNC TO THE TAP DELAY TIME PHASOR
abuffer   delayr    5                          ; CREATE A DELAY BUFFER
atap      deltap3   aptr                       ; READ AUDIO FROM A TAP WITHIN THE DELAY BUFFER
          delayw    ain                        ; WRITE AUDIO INTO DELAY BUFFER
          rireturn                             ; RETURN FROM REINITIALISATION PASS
aRev      =         atap*aenv                  ; SEND AUDIO BACK TO CALLER INSTRUMENT. APPLY AMPLITUDE ENVELOPE TO PREVENT CLICKS.

aOut      ntrpol    ain, aRev, kDryWet

          xout      aOut

          endop

; Reverse - 1 in / 2 out

          opcode    Reverse, aa, akkk
ain, ktime, kspeed, kDryWet xin                ; READ IN INPUT ARGUMENTS

aOutL     Reverse   ain, ktime, kspeed, kDryWet
aOutR     Reverse   ain, ktime, kspeed, kDryWet

          xout      aOutL, aOutR
          endop

; Reverse - 2 in / 2 out

          opcode    Reverse, aa, aakkk
ainL, ainR, ktime, kspeed, kDryWet xin

aOutL     Reverse   ainL, ktime, kspeed, kDryWet
aOutR     Reverse   ainR, ktime, kspeed, kDryWet

          xout      aOutL, aOutR
          endop

          instr     1
aL        diskin2   "fox.wav", 1, 0, 1         ; the live input
aR        =         aL

; Use analog input 0 to control reVerseMix
kVerseMix init      0.6                        ; Verse mix, 0 to 1
kVerseMix init      0

; All arguments are normalized (0-1)

; Reverse arguments: time, speed, mix
aL, aR    Reverse   aL, aR, .5, 0, kVerseMix

          outs      aL*.85, aR*.85

          endin
</CsInstruments>
<CsScore>
i 1 0 16
</CsScore>
</CsoundSynthesizer>
