<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 404.csd: Four in One
; Gabriel Maldonado. From The Csound Book, CD-ROM chapter 3. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     404
inum      init      p4                ; THE KEY FROM THE SCORE, OR...
ivel      init      p5
          midinoteonkey inum, ivel    ; ...FROM A MIDI KEYBOARD
ifreq     =         cpsmidinn(inum)
iamp      =         ivel/128*.12
ijump     init      p6                ; THE MODULATION WHEEL CHOOSES ONE OF FOUR INSTRUMENTS
          midicontrolchange 1, ijump, 0, 4
kctr1     init      p7                ; TWO MORE CONTROLLERS SCALE THEIR PARAMETERS
          midicontrolchange 2, kctr1, 0, 1
kctr2     init      p8
          midicontrolchange 4, kctr2, 0, 1
          if        ijump > 1 goto two
; SIMPLE OSCILLATOR PLUS AMPLITUDE ENVELOPE
kmp       linenr    iamp*2, .01, 1, .03
a1        oscili    kmp, ifreq, 2
          goto      out1
two:
          if        ijump > 2 goto three
; FM SYNTHESIS
kmp       linenr    iamp*2, .04, .2, .03
kndx      oscil1i   0, 30, .6, 10     ; MODULATION INDEX CONTROL
a1        foscili   kmp, ifreq*.25, 2, kctr1*4, kndx*kctr2, 1
          goto      out1
three:
          if        ijump > 3 goto four
; RING MODULATION AND CLIPPING SYNTHESIS
kmp       linenr    iamp, .04, .2, .03
kamp2     oscili    iamp*.5, .25, 11  ; CLIPPING CONTROL
am1       oscili    kmp, ifreq, 1     ; CARRIER
am2       oscili    kmp*kctr1*33, ifreq*kctr2*2+.5, 1 ; MODULATOR
a1        =         am1*am2           ; RING MODULATION
a1        limit     a1, -kamp2, kamp2 ; CLIP MODULATION
a1        =         a1*iamp/kamp2     ; AMPLITUDE RESCALING
          goto      out1
four:
; KARPLUS-STRONG SYNTHESIS
kmp       linenr    iamp*4, 0, .2, .03
a1        pluck     kmp, ifreq, 10000, 5, 1
out1:
          outall    a1
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1                               ; sine wave
f2   0  8192  10 1 .5 .333 .25 .2 .167 .143 .125 ; eight partials of a sawtooth
f5   0  8192  10 1 1 1 1 1 1 1 1 1 1 1 1         ; twelve equal partials, for the string
f10  0  513   5 1 512 .01                        ; modulation index
f11  0  8193  7 .1 4096 1 4096 .1                ; clipping level

; ONE OSCILLATOR
; ins  strt  dur  key  vel  switch  ctrl1  ctrl2
i 404  0     3    48   110  1       0      0
i 404  0.4   2.6  55   110  1       0      0
i 404  0.8   2.2  64   110  1       0      0
i 404  1.2   1.8  72   110  1       0      0

; FM
; ins  strt  dur  key  vel  switch  ctrl1  ctrl2
i 404  3.4   3    48   110  2       0.25   0.3
i 404  3.8   2.6  55   110  2       0.25   0.3
i 404  4.2   2.2  64   110  2       0.25   0.3
i 404  4.6   1.8  72   110  2       0.25   0.3

; RING MODULATION AND CLIPPING
; ins  strt  dur  key  vel  switch  ctrl1  ctrl2
i 404  6.8   3    48   110  3       1      0.75
i 404  7.2   2.6  55   110  3       1      0.75
i 404  7.6   2.2  64   110  3       1      0.75
i 404  8     1.8  72   110  3       1      0.75

; KARPLUS-STRONG
; ins  strt  dur  key  vel  switch  ctrl1  ctrl2
i 404  10.2  3    48   110  4       0      0
i 404  10.6  2.6  55   110  4       0      0
i 404  11    2.2  64   110  4       0      0
i 404  11.4  1.8  72   110  4       0      0
</CsScore>
</CsoundSynthesizer>
