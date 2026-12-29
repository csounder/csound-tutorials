<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-mix-dryroom.csd: Take the Room out of the Drums
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Take the Room out of the Drums
; made for this library by Dr.B & Dr.C, December 2026
; A stroke is quick, and the room behind it is slow. Every bin gets a line that falls from the last stroke.
; What dies away more slowly than this line is the room.

giSize    =         1024                         ; the window: 513 bins, 43 Hz wide
giBins    =         giSize / 2 + 1
giLate    =         giSize + 0                   ; how late the spectrum comes back, in samples

giRaw     ftgen     0, 0, giSize + 1, -2, 0
giAmp     ftgen     0, 0, giSize + 1, -2, 0
giSum     ftgen     0, 0, giSize + 1, -2, 0
giMean    ftgen     0, 0, giSize + 1, -2, 0
giLine    ftgen     0, 0, giSize + 1, -2, 0
giGain    ftgen     0, 0, giSize + 1, -2, 0

          opcode    Smooth, 0, iiii              ; each bin becomes the mean of its neighbors, a third of an octave wide
iin, iout, isum, ibins xin
kn        =         0
ksum      =         0
          while kn < ibins do
          tablew    ksum, kn, isum
ksum      +=        table:k(kn, iin)
kn        +=        1
          od
          tablew    ksum, ibins, isum
kn        =         0
          while kn < ibins do
klo       =         max(0, int(kn * .8) - 2)
khi       =         min(ibins, int(kn * 1.25) + 3)
          tablew    (table:k(khi, isum) - table:k(klo, isum)) / (khi - klo), kn, iout
kn        +=        1
          od
          endop

          instr     1
kdepth    init      24                           ; Take the room down by, in decibels, 0 to 48
kfall     init      .18                          ; A stroke may ring for, in seconds, .04 to 1
ksens     init      5                            ; A new stroke is louder by, in decibels, 1 to 15
klow      init      90                           ; Do not touch what is below, 20 to 400
konly     init      0                            ; Hear only the room, 0 to 1
aL, aR    diskin2   "mix-drumroom.wav", 1, p2, 1
fmid      pvsanal   (aL + aR) * .5, giSize, giSize / 4, giSize, 1
fL        pvsanal   aL, giSize, giSize / 4, giSize, 1
fR        pvsanal   aR, giSize, giSize / 4, giSize, 1
knew      pvsftw    fmid, giRaw
          if knew == 1 then
          Smooth    giRaw, giAmp, giSum, giBins  ; a stroke is wide, and never one bin alone
kdown     =         ampdb(-60 * giSize / 4 / sr / kfall) ; the line falls by 60 decibels in this time
kjump     =         ampdb(ksens)
kleast    =         ampdb(-kdepth)
kn        =         0
          while kn < giBins do
kamp      table     kn, giAmp
kmean     table     kn, giMean
kline     =         table:k(kn, giLine) * kdown
          if kamp > kmean * kjump then           ; a stroke: the line jumps up to it
kline     =         max(kline, kamp)
          endif
          tablew    kline, kn, giLine
          tablew    kmean + (kamp - kmean) * (kamp > kmean ? .5 : .2), kn, giMean
kwant     =         limit(kline / (kamp + .0000001), kleast, 1)
kwant     =         (kn * sr / giSize < klow ? 1 : kwant)
kwas      table     kn, giGain
          tablew    kwas + (kwant - kwas) * (kwant > kwas ? .9 : .35), kn, giGain
kn        +=        1
          od
          endif
fL2       pvsmaska  fL, giGain, 1
fR2       pvsmaska  fR, giGain, 1
aoL       pvsynth   fL2
aoR       pvsynth   fR2
afL       pvsynth   fL
afR       pvsynth   fR
          outs      aoL + (afL - 2 * aoL) * konly, aoR + (afR - 2 * aoR) * konly
          endin

          instr     2                            ; the drums in their room
aL, aR    diskin2   "mix-drumroom.wav", 1, p2, 1
          outs      aL, aR
          endin
</CsInstruments>
<CsScore>
i 1 0    9.2
i 2 9.2  4.6
i 1 13.8 4.6
e
</CsScore>
</CsoundSynthesizer>
