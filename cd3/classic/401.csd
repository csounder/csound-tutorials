<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 401.csd: A Wheel That Transposes the Second Oscillator
; Gabriel Maldonado. From The Csound Book, CD-ROM chapter 3. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     401
inum      init      p4                ; THE KEY FROM THE SCORE, OR...
ivel      init      p5
          midinoteonkey inum, ivel    ; ...FROM A MIDI KEYBOARD
ifreq     =         cpsmidinn(inum)
iamp      =         ivel/128*.3
kwheel    linseg    p6, p3, p7        ; THE MODULATION WHEEL, FROM 0 TO 1
          midicontrolchange 1, kwheel, 0, 1
ikoct     =         4                 ; TWO OCTAVES TRANSPOSITION FACTOR
kfratio   =         1+kwheel*(ikoct-1) ; FROM NO TRANSPOSITION UP TO TWO OCTAVES
a1        oscili    iamp, ifreq, 1
a2        oscili    iamp, ifreq*kfratio, 1 ; THE 2ND OSCILLATOR IS TRANSPOSED BY kfratio
kenv      linseg    0, .02, 1, p3-.12, 1, .1, 0
          outall    (a1+a2)*kenv
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1 ; sine wave

; THE WHEEL MOVES UP
; ins  strt  dur  key  vel  wheel1  wheel2
i 401  0     6    48   100  0       1

; THE WHEEL REMAINS AT A FIFTH, AND AT AN OCTAVE
; ins  strt  dur  key  vel  wheel1  wheel2
i 401  6.5   2    48   100  .1667   .1667
i 401  9     2    55   100  .3333   .3333
</CsScore>
</CsoundSynthesizer>
