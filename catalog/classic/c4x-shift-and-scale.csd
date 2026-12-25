<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; c4x-shift-and-scale.csd: Shift, Then Transpose
; Iain McCurdy and Colman O'Reilly. From The Csound Catalog: Csound for Live: More Devices. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     10
ktrig     metro     100
          if (ktrig == 1) then
gkshift   init      150                 ; Shift in Hz, -500 to 2000
gklofreq  init      0                   ; Lowest frequency, 0 to 2000
gkform    init      0
gkscale   init      1                   ; Transpose, 0.5 to 2
gkswitch  init      1                   ; Follow the loudness, 0 to 1
gkoutgain init      1                   ; Level, 0 to 2
          endif

          endin

          instr     1
ainL      diskin2   "fox.wav", 1, 0, 1  ; the live input
ainR      =         ainL

kfftsize  init      1024

kshift    tonek     gkshift, 10
kscale    tonek     gkscale, 10
koutgain  tonek     gkoutgain, 10

koverlap  =         kfftsize/4
kwinsize  =         kfftsize

igain     =         1

kSwitch   changed   kfftsize, gkform
          if kSwitch=1 then
          reinit    START
          endif

START:
fsigL1    pvsanal   ainL, i(kfftsize), i(kfftsize)/4, i(kfftsize), 1
fsigL2    pvshift   fsigL1, kshift, gklofreq, i(gkform), igain
fsigL3    pvscale   fsigL2, kscale, i(gkform), igain

fsigR1    pvsanal   ainR, i(kfftsize), i(kfftsize)/4, i(kfftsize), 1
fsigR2    pvshift   fsigR1, kshift, gklofreq, i(gkform), igain
fsigR3    pvscale   fsigR2, kscale, i(gkform), igain

aoutL     pvsynth   fsigL3
aoutR     pvsynth   fsigR3
          rireturn

          if gkswitch == 1 then
aoutL     balance   aoutL, ainL*.8
aoutR     balance   aoutR, ainR*.8
aoutL     =         aoutL * koutgain
aoutR     =         aoutR * koutgain
          elseif gkswitch == 0 then
aoutL     =         aoutL * koutgain
aoutR     =         aoutR * koutgain
aoutL     clip      aoutL, 0, .95
aoutR     clip      aoutR, 0, .95
          endif

          outs      aoutL*.69, aoutR*.69
          endin
</CsInstruments>
<CsScore>
i 10 0 12
i 1  0 12
e
</CsScore>
</CsoundSynthesizer>
