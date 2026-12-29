<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-mix-room.csd: Make Room for the Voice
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Make Room for the Voice
; made for this library by Dr.B & Dr.C, December 2026
; The music listens to the lead. Where the lead is strong, the music steps back, and only there, and only then.
; Two sounds go in: the music, and the lead.

giSize    =         1024                          ; the window: 513 bins, 43 Hz wide
giBins    =         giSize / 2 + 1
giLate    =         giSize + 0                    ; how late the spectrum comes back, in samples

giAmp     ftgen     0, 0, giSize + 1, -2, 0
giKey     ftgen     0, 0, giSize + 1, -2, 0
giMean    ftgen     0, 0, giSize + 1, -2, 0
giSum     ftgen     0, 0, giSize + 1, -2, 0
giGain    ftgen     0, 0, giSize + 1, -2, 0

          opcode    Smooth, 0, iiii               ; each bin becomes the mean of its neighbors, a third of an octave wide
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
kdepth    init      9                             ; How far the music steps back, in decibels, 0 to 30
ksens     init      0                             ; How easily, in decibels, -18 to 18
klo       init      250                           ; Where: From, 40 to 2000
khi       init      9000                          ; Where: To, 1000 to 18000
katt      init      15                            ; Times: Attack, 1 to 200
krel      init      180                           ; Times: Release, 20 to 1500
klead     init      .5                            ; Levels: The lead, 0 to 1.5
kmus      init      .9                            ; Levels: The music, 0 to 1.5
aL, aR    diskin2   "mix-song.wav", 1, p2, 1
akey      diskin2   "mix-lead.wav", 1, p2, 1
fmid      pvsanal   (aL + aR) * .5 * kmus, giSize, giSize / 4, giSize, 1
fkey      pvsanal   akey * klead, giSize, giSize / 4, giSize, 1
fL        pvsanal   aL * kmus, giSize, giSize / 4, giSize, 1
fR        pvsanal   aR * kmus, giSize, giSize / 4, giSize, 1
knew      pvsftw    fmid, giAmp
kno       pvsftw    fkey, giKey
          if knew == 1 then
          Smooth    giKey, giMean, giSum, giBins  ; the shape of the voice
ka        =         1 - exp(-giSize * 250 / sr / katt)
kb        =         1 - exp(-giSize * 250 / sr / krel)
kn        =         0
          while kn < giBins do
kdiff     =         dbamp((table:k(kn, giMean) + .0000001) / (table:k(kn, giAmp) + .0000001)) + ksens
kwish     =         limit((kdiff + 12) / 18, 0, 1) ; 0: nobody is there. 1: the voice wants this place
kwish     =         kwish * limit((dbamp(table:k(kn, giMean) + .0000001) + 84) / 18, 0, 1)
khz       =         kn * sr / giSize
kwant     =         (khz >= klo && khz <= khi ? ampdb(-kdepth * kwish) : 1)
kwas      table     kn, giGain
          tablew    kwas + (kwant - kwas) * (kwant < kwas ? ka : kb), kn, giGain
kn        +=        1
          od
          endif
fL2       pvsmaska  fL, giGain, 1
fR2       pvsmaska  fR, giGain, 1
aoL       pvsynth   fL2
aoR       pvsynth   fR2
alead     pvsynth   fkey                          ; the lead goes the same way, so that it is not early
          outs      aoL + alead, aoR + alead
          endin

          instr     2                             ; without the effect: both are only added
aL, aR    diskin2   "mix-song.wav", 1, p2, 1
akey      diskin2   "mix-lead.wav", 1, p2, 1
          outs      aL * .9 + akey * .5, aR * .9 + akey * .5
          endin
</CsInstruments>
<CsScore>
i 1 0    9.2
i 2 9.2  4.6
i 1 13.8 4.6
e
</CsScore>
</CsoundSynthesizer>
