<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-grand.csd: A Grand Piano from a SoundFont
; Unknown author. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gi2       sfload    "sf_GrandPiano.sf2"

; sfilist gi2
; sfplist gi2
          sfpassign 0, gi2

          instr     1  ; Sound Font : Piano

ifreq     =         cpsmidinn(p4)
iamp      =         2*p5/127
inum      =         p4
ivel      =         p5

kamp      linsegr   1, 1, 1, .1, 0
kfreq     init      1
a1, a2    sfplay    ivel, inum, kamp*iamp, kfreq, 0, 0
          outs      a1/32768, a2/32768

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
