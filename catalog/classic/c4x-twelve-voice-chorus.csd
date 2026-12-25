<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; c4x-twelve-voice-chorus.csd: Multichorus, Twelve Voices
; Matthew Hines and Colman O'Reilly. From The Csound Catalog: Csound for Live: More Devices. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
ktrig     metro     100
          if (ktrig == 1) then
gkdelay   init      20                      ; Delay in ms, 10 to 50
gkdepth   init      4                       ; Depth in ms, 0 to 9
gkmax     init      0.3                     ; Speed, 0.05 to 4

gkrandon  init      0
          endif
          endin

          instr     2

kmax      tonek     gkmax, 20
kdepth    tonek     gkdepth/1000, 20
kdelay    tonek     gkdelay/1000, 20

klevl     =         1*.3                    ; Output level

ain1      diskin2   "zGuitar.wav", 1, 0, 1  ; the sound that goes in
ain2      =         ain1

ain       =         (ain1 + ain2) * .5
ain       =         ain*klevl

alfo01    oscili    kdepth, kmax, 3
alfo02    oscili    kdepth, kmax, 3, .08
alfo03    oscili    kdepth, kmax, 3, .17
alfo04    oscili    kdepth, kmax, 3, .25
alfo05    oscili    kdepth, kmax, 3, .33
alfo06    oscili    kdepth, kmax, 3, .42
alfo07    oscili    kdepth, kmax, 3, .50
alfo08    oscili    kdepth, kmax, 3, .58
alfo09    oscili    kdepth, kmax, 3, .67
alfo10    oscili    kdepth, kmax, 3, .75
alfo11    oscili    kdepth, kmax, 3, .83
alfo12    oscili    kdepth, kmax, 3, .92

atemp     delayr    5                       ; (i(kdelay) + i(kdepth) +.1)
a01       deltapi   kdelay + alfo01
a02       deltapi   kdelay + alfo02
a03       deltapi   kdelay + alfo03
a04       deltapi   kdelay + alfo04
a05       deltapi   kdelay + alfo05
a06       deltapi   kdelay + alfo06
a07       deltapi   kdelay + alfo07
a08       deltapi   kdelay + alfo08
a09       deltapi   kdelay + alfo09
a10       deltapi   kdelay + alfo10
a11       deltapi   kdelay + alfo11
a12       deltapi   kdelay + alfo12
          delayw    ain
; rireturn

aoutL     =         (a01+a02*.95+a03*.9+a04*.85+a05*.79+a06*.74+a07*.67+a08*.6+a09*.52+a10*.42+a11*.3)
aoutR     =         (a02*.3+a03*.42+a04*.52+a05*.6+a06*.67+a07*.74+a08*.79+a09*.85+a10*.9+a11*.95+a12)

          outs      aoutL, aoutR

          endin
</CsInstruments>
<CsScore>
f 3 0 8193 7 -1 4096 1 4096 -1  ; Triangle

i 1 0 12
i 2 0 12
e
</CsScore>
</CsoundSynthesizer>
