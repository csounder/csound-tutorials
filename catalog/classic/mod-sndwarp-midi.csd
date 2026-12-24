<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-sndwarp-midi.csd: Time Stretch on the Keyboard
; Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1
icps      =         cpsmidinn(p4)
iamp      =         .256*p5/127
ktwarp    init      3.17323   ; controller 10, .25 to 25
kresamp   init      0.840551  ; controller 11, .25 to 4
a1        sndwarp   iamp, ktwarp, kresamp, 2, 0, 2000, 1000, 10, 3, 0
a2        linenr    a1, .01, .4, .5
          outall    a2
          endin
</CsInstruments>
<CsScore>
f 2 0 65536 1 "sp_hellorcb.aif" 0 4 0
f 3 0 4097 20 2 1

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
