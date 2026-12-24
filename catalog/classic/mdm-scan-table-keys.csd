<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-scan-table-keys.csd: Scantable on the Keys
; Unknown author. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; scantable.orc
; Initialize the global variables.
; Table #1 - initial position
git1      ftgen     1, 0, 128, 7, 0, 64, 1, 64, 0
; Table #2 - masses
git2      ftgen     2, 0, 128, -7, 1, 128, 1
; Table #3 - stiffness
git3      ftgen     3, 0, 128, -7, 0, 64, 100, 64, 0
; Table #4 - damping
git4      ftgen     4, 0, 128, -7, 1, 128, 1
; Table #5 - initial velocity
git5      ftgen     5, 0, 128, -7, 0, 128, 0

; Instrument #1.
          instr     1
iamp      =         20000*p5/127
ipch      =         cpsmidinn(p4)
kenv      madsr     .1, .12, .68, .3
ipos      =         1
imass     =         2
istiff    =         git3
idamp     =         4
ivel      =         5
a1        scantable iamp, ipch, ipos, imass, git3, idamp, ivel
a2        dcblock   a1
          outall    (a2*kenv)/32768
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
