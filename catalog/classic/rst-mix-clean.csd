<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-mix-clean.csd: Clean First
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Clean First
; made for this library by Dr.B & Dr.C, December 2026
; The first worker in the row. It takes away what is not music: a constant offset, the rumble below everything,
; the hum of the mains, and then the hiss, which it learns by itself in the pauses.

giSize    =         1024          ; the window: 513 bins, 43 Hz wide
giBins    =         giSize / 2 + 1
giLate    =         giSize + 0    ; how late the spectrum comes back, in samples

giAmp     ftgen     0, 0, giSize + 1, -2, 0
giFloor   ftgen     0, 0, giSize + 1, -2, 0
giGain    ftgen     0, 0, giSize + 1, -2, 0

          instr     1
kdepth    init      18            ; Take the noise down by, in decibels, 0 to 40
ksens     init      9             ; Noise is what is less than this above the floor, in decibels, 0 to 24
krumble   init      45            ; Rumble: Cut below, 10 to 200
khum      init      60            ; Hum: 50 in Europe and 60 in America, 0 is off, 0 to 60
krel      init      80            ; Times: Release, 20 to 500
konly     init      0             ; Hear only what it takes away, 0 to 1
a0        diskin2   "mix-dirty.wav", 1, p2, 1
ain       dcblock2  a0            ; 1. the offset, before anybody measures anything
ain       butterhp  ain, krumble  ; 2. the rumble
          if khum > 20 then       ; 3. the hum, and its third harmonic
ain       areson    ain, khum, 4, 1
ain       areson    ain, khum * 3, 5, 1
          endif
fsig      pvsanal   ain, giSize, giSize / 4, giSize, 1
knew      pvsftw    fsig, giAmp
          if knew == 1 then       ; the hiss, bin by bin
kb        =         1 - exp(-giSize * 250 / sr / krel)
kfree     =         ampdb(ksens)
kn        =         0
          while kn < giBins do
kamp      table     kn, giAmp
kfl       table     kn, giFloor
          if kfl == 0 then
kfl       =         kamp
          elseif kamp < kfl then  ; the floor falls quickly ...
kfl       =         kfl + (kamp - kfl) * .1
          else
kfl       =         kfl * 1.003   ; ... and rises very slowly
          endif
          tablew    kfl, kn, giFloor
kwant     =         (kamp < kfl * kfree ? ampdb(-kdepth) : 1)
kwas      table     kn, giGain
          tablew    kwas + (kwant - kwas) * (kwant > kwas ? .7 : kb), kn, giGain
kn        +=        1
          od
          endif
fgate     pvsmaska  fsig, giGain, 1
aout      pvsynth   fgate
asame     pvsynth   fsig
aout      =         aout + (asame - 2 * aout) * konly
          outs      aout, aout
          endin

          instr     2             ; the recording as it came
ain       diskin2   "mix-dirty.wav", 1, p2, 1
          outs      ain, ain
          endin
</CsInstruments>
<CsScore>
i 1 0    9.2
i 2 9.2  4.6
i 1 13.8 4.6
e
</CsScore>
</CsoundSynthesizer>
