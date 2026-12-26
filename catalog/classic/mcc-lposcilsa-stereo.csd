<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-lposcilsa-stereo.csd: A Stereo Loop from a Table
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     10             ; GUI
ktrig     metro     10
          if (ktrig == 1) then
gkamp     init      0.5            ; Amplitude
gkfreqratio init      1            ; Frequency ratio
gkloop    init      0              ; Loop begin
gkend     init      1              ; Loop end
gkphs     init      0              ; Initial phase
          endif
          endin

          instr     1
Sfile_new strcpy    ""             ; INIT TO EMPTY STRING
Sfile     =         "Songpan.wav"  ; _Browse
Sfile_old strcpyk   Sfile_new
Sfile_new strcpyk   Sfile
kfile     strcmpk   Sfile_new, Sfile_old

kSwitch   changed   gkphs, kfile   ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then        ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    UPDATE         ; BEGIN A REINITIALISATION PASS FROM LABEL 'UPDATE'
          endif
UPDATE:

ifn       ftgentmp  0, 0, 0, 1, Sfile, 0, 0, 1 ; READ MONO OR STEREO AUDIO FILE CHANNEL 1
ifilelen  =         nsamp(ifn)     ; DERIVE SOUNDFILE LENGTH (IN SAMPLES)

aamp      interp    gkamp          ; CREATE A-RATE VERSION OF AMPLITUDE SLIDER VALUE (THIS IS DEMANDED BY lposcilsa)
ar1, ar2  lposcilsa aamp, gkfreqratio, gkloop*ifilelen, gkend*ifilelen, ifn, i(gkphs)*ifilelen
          rireturn                 ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES
          outs      ar1, ar2       ; SEND AUDIO TO OUTPUTS
          endin

          instr     11             ; INIT

          endin
</CsInstruments>
<CsScore>
i 10 0 36  ; GUI
i 11 0 0.01  ; INIT
i 1  0 12
</CsScore>
</CsoundSynthesizer>
