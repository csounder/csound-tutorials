<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-mincer.csd: Mincer: Time and Pitch Come Apart
; Iain McCurdy. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giFFTsizes ftgen     0, 0, 8, -2, 128, 256, 512, 1024, 2048, 4096, 8192 ; FFT SIZES

          instr     10                             ; GUI
ktrig     metro     10
          if (ktrig == 1) then
gkptr     init      0.1                            ; Manual pointer, 0 to 1
gkspeed   init      1                              ; Pointer speed, -2 to 2
gkpitch   init      1                              ; Pitch, 0.125 to 4
gkamp     init      1                              ; Amplitude, 0 to 5

gklock    init      0                              ; Lock
gkPtrMode init      1                              ; Pointer mode, 0 to 1: Manual | Speed
gkFFTsize init      3                              ; FFT size, 0 to 5: 128 | 512 | 1024 | 2048 | 4096 | 8192
          endif
          endin

          instr     1
          if p4!=0 then                            ; MIDI
ioct      =         p4                             ; READ OCT VALUE FROM MIDI INPUT

; PITCH BEND
iSemitoneBendRange =         24                    ; PITCH BEND RANGE IN SEMITONES
imin      =         0                              ; EQUILIBRIUM POSITION
imax      =         iSemitoneBendRange * .0833333  ; MAX PITCH DISPLACEMENT (IN oct FORMAT)
kbend     pchbend   imin, imax                     ; PITCH BEND VARIABLE (IN oct FORMAT)
kfreq     =         cpsoct(ioct + kbend) / cpsoct(8) ; (CONVERT TO RATIO: MIDDLE C IS POINT OF UNISON)
          else                                     ; GUI
kfreq     =         gkpitch                        ; SET FUNDEMENTAL TO SLIDER "pitch"
          endif

kporttime linseg    0, 0.001, 0.02                 ; CREATE A VARIABLE FUNCTION THAT RAPIDLY RAMPS UP TO A SET VALUE
kpitch    portk     kfreq, kporttime               ; CUTOFF FREQ. IS A SMOOTHED VERSION OF SLIDER FOR CUTOFF FREQUENCY

Sfile_new strcpy    ""                             ; INIT TO EMPTY STRING

Sfile     =         "808loop.wav"                  ; _Browse
Sfile_old strcpyk   Sfile_new
Sfile_new strcpyk   Sfile
kfile     strcmpk   Sfile_new, Sfile_old

          if kfile != 0 then                       ; IF A BANG HAD BEEN GENERATED IN THE LINE ABOVE
          reinit    NEW_FILE                       ; REINITIALIZE FROM LABEL 'UPDATE'
          endif
NEW_FILE:

ifile     ftgentmp  0, 0, 0, 1, Sfile, 0, 0, 1     ; READ MONO OR STEREO AUDIO FILE CHANNEL 1
ilen      =         nsamp(ifile)/sr                ; DERIVE FILE LENGTH IN SECONDS
          rireturn                                 ; RETURN FROM REINITIALIZATION PASS

kptr      =         gkptr*ilen                     ; POINTER IN SECONDS (AS OPPOSED TO 0-1)

kptr      portk     kptr, kporttime                ; APPLY PORTAMENTO TO POINTER VARIABLE
          if gkPtrMode=0 then                      ; IF 'MANUAL POINTER' POINTER MODE HAS BEEN CHOSEN...
atimpt    interp    kptr                           ; POINTER TAKEN DIRECTLY FROM FLTK SLIDER
          elseif gkPtrMode=1 then                  ; OR IF SPEED POINTER MODE HAS BEEN CHOSEN...
kspeed    portk     gkspeed, kporttime             ; APPLY PORTAMENTO SMOOTHING TO SPEED SLIDER
atimpt    phasor    kspeed/ilen                    ; CREATE A MOVING PHASE VALUE PROPORTIONAL TO SPEED AND INVERSELY PROPOERTIONAL TO FILE LENGTH
atimpt    =         atimpt * ilen                  ; RESCALE MOVING PHASE VALUE TO ENCOMPASS ENTIRE SOUND FILE
          endif                                    ; END OF THIS CONDITIONAL BRANCH

kamp      portk     gkamp, kporttime               ; APPLY PORTAMENTO SMOOTHING TO AMPLITUDE SLIDER VALUE

ktrigger  changed   gkFFTsize                      ; IF gkFFTsize CHANGES GENERATE A '1' (BANG)
          if ktrigger=1 then                       ; IF THE ABOVE LINE HAS GENERATED A '1'...
          reinit    UPDATE2                        ; BEGIN A REINITIALIZATION PASS FROM LABEL 'UPDATE2'
          endif                                    ; END OF THIS CONDITIONAL BRANCH
UPDATE2:                                           ; LABEL CALLED 'UPDATE2'
ifftsize  table     i(gkFFTsize), giFFTsizes       ; DERIVE CHOSEN FFT SIZE FROM ON SCREEN BUTTON BANK AND FFTsizes FUNCTION TABLE
asig      mincer    atimpt, kamp, kpitch, ifile, gklock, ifftsize ; ,idecim] ;ktab AND klock SEEM TO BE REVERSED WITH RESPECT TO THEIR DOCUMENTATION IN THE MANUAL
          rireturn
aenv      linsegr   0, 0.05, 1, 0.05, 0            ; DE-CLICKING ENVELOPE
          outs      (asig*aenv)*.85, (asig*aenv)*.85 ; SEND AUDIO TO OUTPUTS
          endin

          instr     2                              ; SET TIME SCALING SLIDER TO P4 DETERMINED VALUES

          endin

          instr     3                              ; SET PITCH SCALING SLIDER TO P4 DETERMINED VALUES

          endin

          instr     4                              ; INIT

          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 10 0   30  ; GUI
i 4  0.1 0  ; INIT
i 1  0   12
</CsScore>
</CsoundSynthesizer>
