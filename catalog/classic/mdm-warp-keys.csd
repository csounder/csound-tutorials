<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-warp-keys.csd: Time Stretch under Your Hand
; Unknown author. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1
icps      =         cpsmidinn(p4)
iamp      =         .305*p5/127
ktwarp    =         6.09646  ; controller 2, .25 to 25
ktwarp    portk     ktwarp, .1
kt2       madsr     .1, .1, .5, .1
kresamp   =         1.13583  ; controller 1, .25 to 4
kresamp   portk     kresamp, .1
a1        sndwarp   iamp, ktwarp+kt2, kresamp, 2, 0, 2000, 1000, 10, 3, 0
a2        linenr    a1, .01, .4, .5
          outall    a2
          endin
</CsInstruments>
<CsScore>
f 2 0 262144 1 "sa_hellorcb.aif" 0 4 0
f 3 0 4097 20 2 1

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
