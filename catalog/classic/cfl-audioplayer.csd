<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-audioplayer.csd: Audio Player
; Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ; AudioPlayer
; ; by Colman O'Reilly
; ; www.csoundforlive.com
gkloop    init      1     ; Loop, 0 to 1
gkpitch   init      1     ; Play speed, -4 to 4

          seed      0

          turnon    1
          instr     1999  ; the end
          event_i   "e", 0, 33
          endin

          instr     1

ktrig     metro     100
          if (ktrig == 1) then
kchange   init      0     ; Change
          endif

kSwitch   changed   kchange
          if kSwitch == 1 then
          turnoff2  2, 0, 0

          endif

          endin

          instr     2
kpitch    tonek     gkpitch, 20
gSfilename =         "beats.wav"
ichn      filenchnls gSfilename

          if ichn == 1 then
ainL      diskin2   gSfilename, gkpitch, 0, i(gkloop)
ainR      =         ainL
          else
ainL, ainR diskin2   gSfilename, gkpitch, 0, i(gkloop)
          endif
          outs      ainL*.85, ainR*.85
          endin

          instr     3
          turnoff2  2, 0, 0
gSfilename =         "beats.wav"
          endin
</CsInstruments>
<CsScore>
i 1999 0 33  ; stops after 33 seconds
i 2    0 30
</CsScore>
</CsoundSynthesizer>
