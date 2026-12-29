<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-mix-smooth.csd: Smooth: It Finds What Hurts
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Smooth: It Finds What Hurts
; made for this library by Dr.B & Dr.C, December 2026
; Each bin is compared with its neighbors. Whatever sticks out is a resonance, a whistle or a harsh vowel,
; and only this bin is turned down, only as long as it sticks out.

giSize    =         1024             ; the window: 513 bins, 43 Hz wide
giBins    =         giSize / 2 + 1
giLate    =         giSize + 0       ; how late the spectrum comes back, in samples

giAmp     ftgen     0, 0, giSize + 1, -2, 0
giMean    ftgen     0, 0, giSize + 1, -2, 0
giSum     ftgen     0, 0, giSize + 1, -2, 0
giGain    ftgen     0, 0, giSize + 1, -2, 0

          opcode    Smooth, 0, iiii  ; each bin becomes the mean of its neighbors, a third of an octave wide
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
kdepth    init      .7               ; Depth, 0 to 1
ksens     init      3                ; It may stick out by, in decibels, 0 to 15
klo       init      700              ; Where it works: From, 40 to 5000
khi       init      12000            ; Where it works: To, 1000 to 18000
katt      init      5                ; Times: Attack, 1 to 100
krel      init      80               ; Times: Release, 10 to 800
konly     init      0                ; Hear only what it takes away, 0 to 1
aL, aR    diskin2   "mix-song.wav", 1, p2, 1
fmid      pvsanal   (aL + aR) * .5, giSize, giSize / 4, giSize, 1
fL        pvsanal   aL, giSize, giSize / 4, giSize, 1
fR        pvsanal   aR, giSize, giSize / 4, giSize, 1
knew      pvsftw    fmid, giAmp
          if knew == 1 then
          Smooth    giAmp, giMean, giSum, giBins ; the general shape, without its peaks
ka        =         1 - exp(-giSize * 250 / sr / katt)
kb        =         1 - exp(-giSize * 250 / sr / krel)
kfree     =         ampdb(ksens)
kn        =         0
          while kn < giBins do
kamp      table     kn, giAmp
kline     =         table:k(kn, giMean) * kfree + .0000001
khz       =         kn * sr / giSize
kwant     =         (kamp > kline && khz >= klo && khz <= khi ? pow(kline / kamp, kdepth * 1.5) : 1)
kwas      table     kn, giGain
          tablew    kwas + (kwant - kwas) * (kwant < kwas ? ka : kb), kn, giGain
kn        +=        1
          od
          endif
fL2       pvsmaska  fL, giGain, 1
fR2       pvsmaska  fR, giGain, 1
aoL       pvsynth   fL2
aoR       pvsynth   fR2
afL       pvsynth   fL               ; the same detour without a change
afR       pvsynth   fR
          outs      aoL + (afL - 2 * aoL) * konly, aoR + (afR - 2 * aoR) * konly
          endin

          instr     2                ; the same music without the effect, to compare
aL, aR    diskin2   "mix-song.wav", 1, p2, 1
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
