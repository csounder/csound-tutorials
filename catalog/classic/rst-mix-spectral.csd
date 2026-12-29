<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-mix-spectral.csd: Spectral Compressor: 513 Bands
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Spectral Compressor: 513 Bands
; made for this library by Dr.B & Dr.C, December 2026
; The spectrum is cut into 513 bands, and every one has its own compressor.
; Its line is not flat. It falls towards the high end, as music does.

giSize    =         1024         ; the window: 513 bins, 43 Hz wide
giBins    =         giSize / 2 + 1
giLate    =         giSize + 0   ; how late the spectrum comes back, in samples

giAmp     ftgen     0, 0, giSize + 1, -2, 0
giGain    ftgen     0, 0, giSize + 1, -2, 0

          instr     1
kdepth    init      .5           ; Depth, 0 to 1
kline     init      -38          ; Line at 1000 Hz, -70 to -10
kslope    init      4.5          ; The line falls, in decibels for each octave, 0 to 9
kup       init      6            ; Lift soft bins by no more than, 0 to 24
katt      init      10           ; Times: Attack, 1 to 200
krel      init      120          ; Times: Release, 10 to 1500
kout      init      3            ; Output, -12 to 18
aL, aR    diskin2   "mix-song.wav", 1, p2, 1
fmid      pvsanal   (aL + aR) * .5, giSize, giSize / 4, giSize, 1
fL        pvsanal   aL, giSize, giSize / 4, giSize, 1
fR        pvsanal   aR, giSize, giSize / 4, giSize, 1
knew      pvsftw    fmid, giAmp  ; the loudness of every bin, in a table
          if knew == 1 then
kframe    =         giSize * 250 / sr ; one step in milliseconds
ka        =         1 - exp(-kframe / katt)
kb        =         1 - exp(-kframe / krel)
kn        =         1
          while kn < giBins do
klev      =         dbamp(table:k(kn, giAmp) + .0000001)
kover     =         klev - (kline - kslope * log2(kn * sr / giSize / 1000))
          if kover > 0 then
kwant     =         -kover * kdepth
          else
kwant     =         min(-kover * kdepth, kup) * limit((klev + 110) / 30, 0, 1)
          endif
kold      table     kn, giGain
kwas      =         dbamp(max(kold, .0001))
kwas      =         (kold == 0 ? 0 : kwas)
know      =         kwas + (kwant - kwas) * (kwant < kwas ? ka : kb)
          tablew    ampdb(know), kn, giGain
kn        +=        1
          od
          endif
fL2       pvsmaska  fL, giGain, 1
fR2       pvsmaska  fR, giGain, 1
aoL       pvsynth   fL2
aoR       pvsynth   fR2
          outs      tanh(aoL * ampdb(kout)), tanh(aoR * ampdb(kout))
          endin

          instr     2            ; the same music without the effect, to compare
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
