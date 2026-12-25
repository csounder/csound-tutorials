<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-scantable-keys.csd: scantable on the Keyboard
; Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; scantable.orc
; Initialize the global variables.
; Table #1 - initial position
git1      ftgen     1, 0, 128, 7, 1, 64, .01, 64, 4
; Table #2 - masses
git2      ftgen     2, 0, 128, -7, .1, 128, 1
; Table #3 - stiffness
git3      ftgen     3, 0, 128, -7, 100, 64, 1, 64, 1000
; Table #4 - damping
git4      ftgen     4, 0, 128, -7, .1, 128, 1
; Table #5 - initial velocity
git5      ftgen     5, 0, 128, -7, 1, 128, 100

; Instrument #1.
          instr     1
iamp      =         .5*p5/127
ipch      =         cpsmidinn(p4)
kenv      madsr     .1, .12, .68, .3
ipos      =         1
imass     =         2
istiff    =         git3
idamp     =         4
ivel      =         5
a1        scantable iamp, ipch, git1, git2, git3, git4, git5
a2        dcblock   a1
          outall    a2*kenv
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
