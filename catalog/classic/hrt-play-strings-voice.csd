<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-play-strings-voice.csd: Play the Voice like Strings
; Steven Cook. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gkfeed    init      .98

          instr     1

ainL      diskin2   "fox.wav", 1, 0, 1  ; the live input
ainR      =         ainL

ipitch1   =         cpsmidinn(p4)

kresVol   init      0.787402            ; controller 1, 0 to 1
kdryVol   init      0.787402            ; controller 2, 0 to 1
gkfeed    init      0.991937            ; controller 3, .7 to .999
kup       init      1.00787             ; controller 4, 1 to 2
kdown     init      0.994094            ; controller 5, 1 to .25

ares1     streson   ainL, ipitch1, gkfeed
ares2     streson   ainL, ipitch1*1.01*kup, gkfeed
ares3     streson   ainL, ipitch1*.99*kdown, gkfeed

aresL     =         ares1 + ares2
aresR     =         ares1 + ares3

          outs      ((kdryVol*ainL)+(kresVol*aresL))*.094, ((kdryVol*ainL)+(kresVol*aresR))*.094

          endin
</CsInstruments>
<CsScore>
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
e
</CsScore>
</CsoundSynthesizer>
