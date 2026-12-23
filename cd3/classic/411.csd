<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 411.csd: A Diatonic Melody: KON
; Gabriel Maldonado. From The Csound Book, CD-ROM chapter 3. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     411
inum      init      p4                ; THE KEY FROM THE SCORE, OR...
ivel      init      p5
          midinoteonkey inum, ivel    ; ...FROM A MIDI KEYBOARD
kfreq     init      p6                ; CONTROLLER 1: HOW FAST THE MELODY TURNS
          midicontrolchange 1, kfreq, .02, 3
kpitch    init      p7                ; CONTROLLER 2: THE RANGE, IN STEPS OF THE SCALE
          midicontrolchange 2, kpitch, 0, 14
ktempo    init      p8                ; CONTROLLER 3: THE SPEED OF THE RHYTHM
          midicontrolchange 3, ktempo, .2, 25
knum      oscil     kpitch, kfreq, 1
knum      =         knum-11           ; OFFSET FOR C4 CORRESPONDENCE
koct      limit     knum+inum, 0, 96
koct      table     koct, 2           ; THE OCTAVE
knote     wrap      knum+inum, 0, 7
knote     table     knote, 3          ; THE STEP OF THE SCALE
krythm    oscil     1, ktempo, 4
knum      samphold  koct+knote, krythm
; WITH AN EXTERNAL SYNTHESIZER: midion 1, knum, ivel
          if        changed:k(knum) == 1 && knum > 0 then
          event     "i", 500, 0, .15, knum, ivel
          endif
          endin

          instr     500               ; THIS INSTRUMENT STANDS IN FOR THE EXTERNAL SYNTHESIZER
kenv      linenr    p5/128*.2, .005, .1, .01
a1        vco2      kenv, cpsmidinn(p4), 12
a1        butterlp  a1, cpsmidinn(p4)*5
          outall    a1
          endin
</CsInstruments>
<CsScore>
f1   0  512   10 1 1 1 1                                                                 ; melody shape
f2   0  128   -17 0 -24 7 -12 14 0 21 12 28 24 35 36 42 48 49 60 56 72 63 84 70 96 77 108 ; octaves
f3   0  16    -2 0 2 4 5 7 9 11                                                          ; C major scale
f4   0  16    -2 1 0 0 0 0 0 0 0 1 0 0 0 1 0 0 0                                         ; rhythm shape

; ins  strt  dur  key  vel  turn  range  tempo
i 411  0     10   60   100  .15   7      2
i 411  10    8    62   100  .37   10     3
</CsScore>
</CsoundSynthesizer>
