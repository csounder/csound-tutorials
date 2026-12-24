<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-scan-toot20.csd: Scanned Toot 20: scantable
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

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
kamp      init      20000
kpch      init      220
ipos      =         1
imass     =         2
istiff    =         3
idamp     =         4
ivel      =         5
a1        scantable kamp, kpch, ipos, imass, istiff, idamp, ivel
a2        dcblock   a1
          outall    a2/32768
          endin
</CsInstruments>
<CsScore>
; Play Instrument #1 for ten seconds.
i 1 0 20
e
</CsScore>
</CsoundSynthesizer>
