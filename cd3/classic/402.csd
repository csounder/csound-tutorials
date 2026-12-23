<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 402.csd: Four Oscillators over Eight Octaves
; Gabriel Maldonado. From The Csound Book, CD-ROM chapter 3. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     402
inum      init      p4                ; THE KEY FROM THE SCORE, OR...
ivel      init      p5
          midinoteonkey inum, ivel    ; ...FROM A MIDI KEYBOARD
ifreq     =         cpsmidinn(inum)
iamp      =         ivel/128*.15
kwheel    linseg    p6, p3*.5, p7, p3*.5, p8 ; THE MODULATION WHEEL, FROM 0 TO 1
          midicontrolchange 1, kwheel, 0, 1
ikoct     =         16                ; FOUR OCTAVES TRANSPOSITION FACTOR
kfratio   =         1/ikoct-1+kwheel*(ikoct-1/ikoct) ; FROM -4 UP TO +4 OCTAVES
kfreq2    =         ifreq*(1+kfratio/3) ; TRANSPOSED BY 1/3 OF kfratio
kfreq3    =         ifreq*(1+kfratio*2/3) ; TRANSPOSED BY 2/3 OF kfratio
kfreq4    =         ifreq*(1+kfratio) ; TRANSPOSED BY kfratio
a1        oscili    iamp, ifreq, 1
a2        oscili    iamp, kfreq2, 1
a3        oscili    iamp, kfreq3, 1
a4        oscili    iamp, kfreq4, 1
kenv      linseg    0, .02, 1, p3-.12, 1, .1, 0
          outall    (a1+a2+a3+a4)*kenv
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1 ; sine wave

; THE WHOLE RANGE OF THE WHEEL
; ins  strt  dur  key  vel  wheel1  wheel2  wheel3
i 402  0     10   48   110  0       .5      1

; THE FIRST TENTH OF THE WHEEL HAS ALL THE FINE CONTROL
; ins  strt  dur  key  vel  wheel1  wheel2  wheel3
i 402  10.5  6    48   110  .0588   .11     .0588
</CsScore>
</CsoundSynthesizer>
