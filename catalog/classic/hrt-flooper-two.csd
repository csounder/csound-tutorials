<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-flooper-two.csd: A Loop with Movable Ends
; Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giExp1    ftgen     0, 0, 129, -25, 0, 0.25, 128, 4.0  ; TABLE FOR EXP SLIDER

          instr     10                                 ; GUI
ktrig     metro     10
          if (ktrig == 1) then
gkloopstart init      0.176                            ; LoopStart
gkloopend init      0.294                              ; LoopEnd
kpitch    init      0.38                               ; Pitch, 0 to 1
gkpitch   tablei    kpitch, giExp1, 1

gkcrossfade init      0.322                            ; Crossfade
gkstart   init      0.268                              ; StartPos
gkamp     init      0.5                                ; Amplitude
gkmode    init      1                                  ; Loop mode
          endif
          endin

          instr     1
Sfile_new strcpy    ""                                 ; INIT TO EMPTY STRING
Sfile     =         "808loopMono.wav"                  ; _Browse
Sfile_old strcpyk   Sfile_new
Sfile_new strcpyk   Sfile
kfile     strcmpk   Sfile_new, Sfile_old

kSwitch   changed   gkstart, gkmode, kfile             ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                            ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    UPDATE                             ; BEGIN A REINITIALISATION PASS FROM LABEL 'UPDATE'
          endif
UPDATE:

ifn       ftgentmp  0, 0, 0, 1, Sfile, 0, 0, 1         ; READ MONO OR STEREO AUDIO FILE CHANNEL 1

ifilelength =         nsamp(ifn)/sr
kloopstart =         ifilelength*gkloopstart
kloopend  =         ifilelength*gkloopend

istart    =         ifilelength*i(gkstart)

asig      flooper2  gkamp, gkpitch, kloopstart, kloopend, gkcrossfade, ifn, istart, i(gkmode) ; , ifenv, iskip
          rireturn                                     ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES
          outs      asig, asig
          endin

          instr     11                                 ; INIT

          endin
</CsInstruments>
<CsScore>
i 10 0 36  ; GUI
i 11 0 0.01  ; INIT
i 1  0 12
</CsScore>
</CsoundSynthesizer>
