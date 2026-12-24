<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-vibraphone.csd: The vibes Model
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

givibfn   ftgen     0, 0, 4096, 10, 1      ; A SINE WAVE

          instr     2                      ; GUI
ktrig     metro     10
          if (ktrig == 1) then
gkamp     init      0.3                    ; Amp
gkfreq    init      130.813                ; Freq
gkhrd     init      0.5                    ; Hardness
gkpos     init      0.4                    ; Position
gkvibf    init      0.5                    ; VibFreq
gkvamp    init      0.8                    ; VibAmp
gkdec     init      1                      ; Decay
gkdoubles init      0                      ; Doubles
gktriples init      0                      ; Triples

; AUDIO FILE CHANGE / LOAD IN TABLES
Sfile_new strcpy    ""                     ; INIT TO EMPTY STRING
Sfile     =         "marmstk1.wav"         ; _Browse
Sfile_old strcpyk   Sfile_new
Sfile_new strcpyk   Sfile
kfile     strcmpk   Sfile_new, Sfile_old

          if kfile != 0 then               ; IF A BANG HAD BEEN GENERATED IN THE LINE ABOVE
          reinit    NEW_FILE               ; REINITIALIZE FROM LABEL 'NEW_FILE'
          endif
NEW_FILE:
ilen      filelen   Sfile                  ; Find length
isr       filesr    Sfile                  ; Find sample rate
isamps    =         ilen * isr             ; Total number of samples

isize     init      1
LOOP:
isize     =         isize * 2
          if (isize < isamps) igoto LOOP   ; Loop until isize is greater than number of samples

gimp      ftgen     0, 0, isize, 1, Sfile, 0, 0, 1 ; READ AUDIO FILE CHANNEL 1
          endif
          endin

          instr     1                      ; MIDI ACTIVATED INSTRUMENT
ifreq     =         cpsmidinn(p4)          ; FREQUENCY IS READ FROM INCOMING MIDI NOTE
iamp      =         0.5*p5/127             ; AMPLITUDE IS READ FROM INCOMING MIDI NOTE

          event_i   "i", 5, 0, 0.1, ifreq  ; SEND FREQUENCY VALUE TO FREQUENCY SLIDER

kSwitch   changed   gkhrd, gkpos, gkdec    ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then
          reinit    START
          endif
START:
ares      vibes     i(gkamp), ifreq, i(gkhrd), i(gkpos), gimp, gkvibf, gkvamp, givibfn, i(gkdec)
          rireturn
aenv      linsegr   1, 3600, 1, 0.1, 0     ; CREATE AN AMPLITUDE ENVELOPE. THIS WILL BE USED TO PREVENT CLICKS.
          outs      (ares*aenv)*.55, (ares*aenv)*.55 ; SEND AUDIO TO OUTPUTS
          endin

          instr     3                      ; GUI BUTTON ACTIVATED INSTRUMENT
kSwitch   changed   gkamp, gkhrd, gkpos, gkdec ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then
          reinit    START
          endif
START:
ares      vibes     i(gkamp), i(gkfreq), i(gkhrd), i(gkpos), gimp, gkvibf, gkvamp, givibfn, i(gkdec)
          rireturn
          outs      ares*.55, ares*.55
          endin

          instr     4                      ; INIT

          endin

          instr     5                      ; UPDATE

          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 2 0 14  ; GUI
i 4 0 0.1  ; INIT
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85

i 3 0 12
</CsScore>
</CsoundSynthesizer>
