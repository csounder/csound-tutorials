<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-synthdrum.csd: Synth Drum
; Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ; Modeled Analog Kick Drum
; ; by Colman O'Reilly
; ; www.csoundforlive.com

gkbrr     init      7                         ; Bit Rate Release, 2 to 7
gklpfilt  init      1800                      ; Low Pass, 20 to 5000
gkcenttmp init      0                         ; Cents, -100 to 100
gksemi    init      0                         ; Semitones, -12 to 12
          seed      0

          turnon    22
          instr     1999                      ; the end
          event_i   "e", 0, 8
          endin

          instr     1
          setksmps  1
; ; Analog Kick Drum

imidinn   =         p4
kcent     =         gkcenttmp * 0.01
ifrq      =         cpsmidinn(imidinn + i(gksemi) + i(gkcenttmp)*.01)

iamp      =         1*p5/127

; ifrq cpsmidi

iatt      =         ifrq
isus      =         ifrq / 4

klpfilt   tonek     gklpfilt, 20

kcps      linseg    iatt, .005, isus          ; Quick Pitch envelope
kamp      expsegr   1, .5, 0.001, .01, 0.001  ; Amplitude envelope
kbR       linseg    2, .01, i(gkbrr)+1        ; BitRate envelope

aout      foscil    .9, kcps, .25, .99, 3, 1
; out oscil .9, kcps, 1

kin       downsamp  aout                      ; Downsampler
kin       =         kin + 1
kin       =         kin*(kbR/2)
kin       =         int(kin)
aout      upsamp    kin
aout      =         aout*(2/kbR) - 1
aout      butterlp  aout, klpfilt
          outs      (aout*(kamp*iamp))*.88, (aout*(kamp*iamp))*.88

          endin

; ; Voice "Stealing" Instrument

          instr     22
kinstr    init      1
kactive   active    kinstr
          if kactive > 24 then
          turnoff2  kinstr, 1, 0.1
          endif
          endin
</CsInstruments>
<CsScore>
i 1999 0 8  ; stops after 8 seconds
f 1 0 4096 10 1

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
