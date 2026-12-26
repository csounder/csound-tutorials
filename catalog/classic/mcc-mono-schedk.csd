<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-mono-schedk.csd: A Monosynth with schedkwhen
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; INITIALISE GLOBAL VARIABLES
gkcps     init      0
gkNumInstr1 init      0
gkvib     init      0
          instr     1999                  ; the end
          event_i   "e", 0, 30
          endin

          instr     1
icps      =         cpsmidinn(p4)         ; READ VALUES FOR FREQUENCY FROM A MIDI KEYBOARD
gkcps     =         icps                  ; CREATE A K-RATE GLOBAL VARIABLE FROM MIDI FREQ. VALUES

; CREATE A VIBRATO FUNCTION - THIS ENVELOPE WILL BE TRIGGERED WITH EACH NEW NEW THAT IS PRESSED WHETHER LEGATO OR NOT
ivibamp   =         .1
ivibdelayTim =         .3
ivibRiseTim =         1
kvibenv   expseg    .001, (ivibdelayTim), .001, (ivibRiseTim), ivibamp, (1), ivibamp
kvibfreq  =         6
ivibwave  =         1
kvib      oscil     kvibenv, kvibfreq, ivibwave
gkvib     =         kvib+1

; INSTR 2 IS INSTRUCTED TO PLAY A VERY LONG NOTE - ONLY ONE NOTE AT A TIME IS ALLOWED
; KTRIGGER, KMINTIM, KMAXNUM, KINSNUM, KWHEN, KDUR
          schedkwhen 1, 0, 1, 2, 0, 3600
          endin

          instr     2

kporttime_gui init      0.061             ; Portamento time, 0 to 1

kreleaseflag release
gkNumInstr1 active    1                   ; SENSE THE NUMBER OF NOTES ARE BEING PLAYED BY INSTR 1
          if gkNumInstr1!=0||kreleaseflag=1 kgoto KEEP_PLAYING ; IF INSTR 1 IS PLAYING AT LEAST ONE NOTE THEN INSTR 2 MUSTN'T TURN ITSELF OFF
; I.E. SKIP THE NEXT LINE...
          turnoff                         ; INSTR 2 TURNS ITSELF OFF
KEEP_PLAYING:                             ; SKIP TO HERE IF INSTR 1 IS STILL PLAYING

; CREATE PORTAMENTO ON PITCH PARAMETER
kporttime linseg    0, .01, 1, 1, 1
kporttime =         kporttime * kporttime_gui
kcps      portk     gkcps, kporttime

; CREATE AN OSILLATOR USING THE vco OPCODE
iwave     =         1
kpw       =         .5
ifn       =         1
imaxd     =         1
ileak     =         0
inyx      =         .5
asig      vco       0.3, kcps*gkvib, iwave, kpw, ifn, imaxd, ileak, inyx

; FILTER ENVELOPE - ALL LEVELS ARE GIVEN IN OCT FORMAT
iFAttTim  =         .1                    ; ATTACK TIME
iFAttLev  =         7                     ; ATTACK LEVEL
iFDecTim  =         .1                    ; DECAY TIME
iFSusLev  =         5                     ; SUSTAIN LEVEL
iFRelTim  =         0.01                  ; RELEASE TIME
; CREATE AN ENVELOPE WITH A MIDI RELEASE SEGMENT TO INFLUENCE THE FILTER CUTOFF
kFEnv     linsegr   0, iFAttTim, iFAttLev, iFDecTim, iFSusLev, iFRelTim, 0
kCFOct    =         6                     ; BASE LEVEL OF THE FILTER (BEFORE THE ENVELOPE IS ADDED)
kCFcps    =         cpsoct(kCFOct+kFEnv)  ; FINAL FILTER CUTOFF VALUE (IN CPS) INCORPORATING THE FILTER ENVELOPE AND THE FILTER BASE LEVEL
kres      =         .5                    ; RESOSNANCE
iscale    =         1
; CREATE A FILTERED VERSION OF THE OSCILLATOR SIGNAL
aFilt     moogvcf   asig, kCFcps, kres, iscale
; SEND FILTERED SIGNAL TO OUTPUT
aenv      linsegr   0, 0.001, 1, 0.01, 0  ; ANTI CLICK ENVELOPE
          outs      (aFilt * aenv)*3.3, (aFilt * aenv)*3.3
          endin
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
f 1 0 131072 10 1  ; A SINE WAVE - USED BY BOTH THE VIBRATO AND THE vco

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
