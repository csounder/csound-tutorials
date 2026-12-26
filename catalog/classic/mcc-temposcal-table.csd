<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-temposcal-table.csd: Temposcal: Freeze or Stretch
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giFFTsizes ftgen     0, 0, 8, -2, 128, 256, 512, 1024, 2048, 4096, 8192 ; FFT SIZES
giExp4    ftgen     0, 0, 129, -25, 0, 0.125, 128, 4.0 ; TABLE FOR EXP SLIDER

          instr     10                                ; GUI
ktrig     metro     10
          if (ktrig == 1) then
gktimescal init      1                                ; Time scaling, -2 to 2
kpitch    init      0.6                               ; Pitch, 0 to 1
gkpitch   tablei    kpitch, giExp4, 1

gkamp     init      0.5                               ; Amplitude, 0 to 5

gklock    init      0                                 ; Lock
gkFFTsize init      3                                 ; FFT size, 0 to 5: 128 | 512 | 1024 | 2048 | 4096 | 8192
          endif
          endin

          instr     1
          if p4!=0 then                               ; MIDI
ioct      =         p4                                ; READ OCT VALUE FROM MIDI INPUT

; PITCH BEND
iSemitoneBendRange =         4                        ; PITCH BEND RANGE IN SEMITONES
imin      =         0                                 ; EQUILIBRIUM POSITION
imax      =         iSemitoneBendRange * .0833333     ; MAX PITCH DISPLACEMENT (IN oct FORMAT)
kbend     pchbend   imin, imax                        ; PITCH BEND VARIABLE (IN oct FORMAT)
kfreq     =         cpsoct(ioct + kbend) / cpsoct(8)  ; (CONVERT TO RATIO: MIDDLE C IS POINT OF UNISON)
          else                                        ; GUI
kfreq     =         gkpitch                           ; SET FUNDEMENTAL TO SLIDER "pitch"
          endif

kporttime linseg    0, 0.001, 0.02                    ; CREATE A VARIABLE FUNCTION THAT RAPIDLY RAMPS UP TO A SET VALUE
kpitch    portk     kfreq, kporttime                  ; CUTOFF FREQ. IS A SMOOTHED VERSION OF SLIDER FOR CUTOFF FREQUENCY

Sfile_new strcpy    ""                                ; INIT TO EMPTY STRING

Sfile     =         "SynthPad.wav"                    ; _Browse
Sfile_old strcpyk   Sfile_new
Sfile_new strcpyk   Sfile
kfile     strcmpk   Sfile_new, Sfile_old

          if kfile != 0 then                          ; IF A BANG HAD BEEN GENERATED IN THE LINE ABOVE
          reinit    NEW_FILE                          ; REINITIALIZE FROM LABEL 'UPDATE'
          endif
NEW_FILE:

ifile     ftgentmp  0, 0, 0, 1, Sfile, 0, 0, 1        ; READ MONO OR STEREO AUDIO FILE CHANNEL 1
          rireturn                                    ; RETURN FROM REINITIALIZATION PASS

kamp      portk     gkamp, kporttime                  ; APPLY PORTAMENTO SMOOTHING TO AMPLITUDE SLIDER VALUE

ktrigger  changed   gkFFTsize                         ; IF gkFFTsize CHANGES GENERATE A '1' (BANG)
          if ktrigger=1 then                          ; IF THE ABOVE LINE HAS GENERATED A '1'...
          reinit    UPDATE2                           ; BEGIN A REINITIALIZATION PASS FROM LABEL 'UPDATE2'
          endif                                       ; END OF THIS CONDITIONAL BRANCH
UPDATE2:                                              ; LABEL CALLED 'UPDATE2'
ifftsize  table     i(gkFFTsize), giFFTsizes          ; DERIVE CHOSEN FFT SIZE FROM ON SCREEN BUTTON BANK AND FFTsizes FUNCTION TABLE
asig      temposcal gktimescal, kamp, kpitch, ifile, gklock, ifftsize ; , idecim, ithresh]
          rireturn
aenv      linsegr   0, 0.05, 1, 0.05, 0               ; DE-CLICKING ENVELOPE
          outs      (asig*aenv)*2.3, (asig*aenv)*2.3  ; SEND AUDIO TO OUTPUTS
          endin

          instr     2                                 ; SET TIME SCALING SLIDER TO P4 DETERMINED VALUES

          endin

          instr     3                                 ; SET PITCH SCALING SLIDER TO P4 DETERMINED VALUES

          endin

          instr     4                                 ; INIT

          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 10 0   36  ; GUI
i 4  0.1 0  ; INIT
i 1  0   12
</CsScore>
</CsoundSynthesizer>
