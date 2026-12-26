<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-pvadd-partials.csd: Rebuild a Sound with an Oscillator Bank
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giExp8    ftgen     1000, 0, 129, -25, 0, 0.125, 128, 8.0 ; TABLE FOR EXP SLIDER

          instr     1                                    ; GUI AND CREATE A CONTINUOUS MOVING PHASE VALUE WITH A GLOBAL VARIABLE OUTPUT

Sfile_new strcpy    ""                                   ; INIT TO EMPTY STRING

ktrig     metro     10
          if (ktrig == 1) then
gkporttime init      0.498                               ; Portamento amount, 0 to 1
kfmod     init      0.606                                ; Pitch, 0 to 1
gkfmod    tablei    kfmod, giExp8, 1

gktimpnt  init      0.5                                  ; Pointer
gkspeed   init      1                                    ; Speed
gkampscale init      0.55                                ; Amplitude

gkptrswitch init      1                                  ; Pointer switch
gkextractmode init      0                                ; Extract mode
gkfreqlim init      0                                    ; Frequency limit, 0 to 20
gkgatefn  init      0                                    ; Gating function
gkbins    init      280                                  ; Number of bins, 1 to 2000
gkbinoffset init      1                                  ; Bin offset, 0 to 100
gkbinincr init      1                                    ; Bin increment, 1 to 4
gkfn      init      2                                    ; Waveform

gSfile    =         "loop.pvx"                           ; _Browse
Sfile_old strcpyk   Sfile_new
Sfile_new strcpyk   gSfile
kfile     strcmpk   Sfile_new, Sfile_old
gkfile    =         abs(kfile)
          endif

          if gkfile = 1 then
          reinit    NEW_FILE                             ; gkfile = 1 if the file have changed
          endif
NEW_FILE:
gifilelen filelen   gSfile
gkphs     phasor    gkspeed/gifilelen
          rireturn
          endin

          instr     2                                    ; pvadd INSTRUMENT
iporttime =         .1                                   ; DEFINE A VALUE FOR PORTAMENTO TIME (THIS WILL BE USED TO SMOOTH SLIDER MOVEMENTS)
kporttime linseg    0, .001, iporttime, 1, iporttime     ; DEFINE A RAMPING UP, K-RATE FUNCTION THAT WILL BE USED FOR PORTAMENTO TIME (BASED ON THE I-RATE VALUE DEFINED IN THE PREVIOUS LINE). RAMPING UP THIS VALUE FROM ZERO PREVENTS VARIABLE FROM SLIDING UP TO THEIR REQUIRED INITIAL VALUES EACH TIME THE INSTRUMENT IS RESTARTED.
kporttime =         kporttime * gkporttime               ; SLIDER FOR PORTAMENTO TIME MULTIPLIED TO kporttime FUNCTION
ktimpnt   portk     gktimpnt, kporttime                  ; APPLY PORTAMENTO TO THE SLIDER DERIVED VAIABLE 'gkptr'. A NEW VARIABLE CALLED 'kptr' IS OUTPUTTED.
kfmod     portk     gkfmod, kporttime                    ; APPLY PORTAMENTO TO THE SLIDER DERIVED VAIABLE 'gkpch'. A NEW VARIABLE CALLED 'kpch' IS OUTPUTTED.

kSwitch   changed   gkptrswitch, gkextractmode, gkfreqlim, gkgatefn, gkfile, gkbins, gkbinoffset, gkbinincr, gkfn ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                              ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    START                                ; BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif

START:
ktimpnt   =         ktimpnt * gifilelen                  ; REDEFINE THE VARIABLE 'kptr' TAKING INTO ACCOUNT THE ACTUAL DURATION OF THE ORIGINAL SOUND FILE (ifilelen)
kphs      =         gkphs * gifilelen                    ; RESCALE THE AMPLITUDE OF THE MOVING PHASE VALUE ACCORDING TO THE DURATION OF THE ORIGINAL SOUND FILE
ktimpnt   =         (gkptrswitch == 0 ? ktimpnt : kphs)  ; CHECK TO SEE WHICH POINTER MODE HAS BEEN SELECTED AND DEFINE THE FINAL VALUE OF 'kptr' ACCORDINGLY

; OUTPUT OPCODE REQUIRED INPUT ARGS               |OPTIONAL INPUT ARGS...
ares      pvadd     ktimpnt, kfmod, gSfile, i(gkfn)+99, i(gkbins), i(gkbinoffset), i(gkbinincr), i(gkextractmode), i(gkfreqlim), i(gkgatefn)
          rireturn                                       ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES
          outs      (ares * gkampscale)*2.2, (ares * gkampscale)*2.2 ; SEND pvoc OUTPUT TO THE OUTPUTS
          endin
</CsInstruments>
<CsScore>
; Gating functions used by pvoc (optional)
f 1 0 512 7 0 256 1 256 1  ; 50% THRESHOLD SHARP GATING
f 2 0 512 5 1 512 .001  ; INVERT AMPLITUDES

; Functions used by pvadd in the resynthesis
f 99 0 1024 10 1  ; SINE
f 100 0 1024 7 1 512 1 0 -1 512 -1  ; SQUARE
f 101 0 1024 7 1 1024 -1  ; SAWTOOTH (UP)
f 102 0 1024 7 0 256 1 512 -1 256 0  ; TRIANGLE WAVE

; INSTR | START | DURATION
i 1 0 36  ; INSTRUMENT 1 PLAYS FOR 1 HOUR
i 2 0 12
</CsScore>
</CsoundSynthesizer>
