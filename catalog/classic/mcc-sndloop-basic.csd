<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-sndloop-basic.csd: Record Four Seconds and Loop Them
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1999           ; the end
          event_i   "e", 0, 17
          endin

          instr     10             ; GUI
ktrig     metro     10
          if (ktrig == 1)then
gktrig    init      0              ; Rec-play/stop
ktrigOn   trigger   gktrig, 0.5, 0
          schedkwhen ktrigOn, 0, 0, 2, 0, 0.01
gkmute    init      0              ; Mute_Live
gkdur     init      4              ; Duration
gkpitch   init      1.008          ; Pitch
gkfad     init      1.38           ; Crossfade
gkInGain  init      0.8            ; Input_Gain
          endif
          endin

          instr     1              ; MIDI ACTIVATED INSTRUMENT - READS MIDI NOTE VALUES
icps      =         cpsmidinn(p4)  ; READ PITCH VALUES (IN HERTZ) FROM A CONNECTED MIDI KEYBOARD
ifreqratio =         icps/261.626  ; DERIVE A FREQUENCY RATI0 (BASE FREQUENCY IS MIDDLE C)

gkpitch   init      ifreqratio     ; SET gkpitch TO ifreqratio.
          endin

          instr     2              ; RESTARTS INSTR 3 WHEN RECORD-PLAY/STOP IS PRESSED
          turnon    3
          endin

          instr     3              ; SOUND PRODUCING INSTRUMENT
krecflag  init      0

ain       diskin2   "fox.wav", 1, 0, 1 ; the live input
asig, krec sndloop   ain*gkInGain, gkpitch, gktrig, i(gkdur), i(gkfad)

kupdate   changed   krec           ; IF krec CHANGES, (I.E. STATE CHANGES FROM RECORDING TO PLAYBACK), kupdate WILL BE MOMENTARILY 1

          if kupdate = 1 then

          endif

krecflag  max       krec, krecflag

          if gkmute = 1 then
          if (krecflag == 1 && krec == 0) then
          outs      asig, asig     ; SEND AUDIO TO OUTPUT
          endif
          else
          outs      asig, asig     ; SEND AUDIO TO OUTPUT
          endif
          endin
</CsInstruments>
<CsScore>
i 1999 0 17  ; stops after 17 seconds
i 10   0 14  ; GUI

i 2 0 14  ; INSTRUMENT PLAYS FOR 1 HOUR (AND SUSTAINS REALTIME PERFORMANCE)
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
</CsScore>
</CsoundSynthesizer>
