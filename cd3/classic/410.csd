<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 410.csd: A Stream of Notes: MOSCIL
; Gabriel Maldonado. From The Csound Book, CD-ROM chapter 3. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     410
inum      init      p4                ; THE KEY FROM THE SCORE, OR...
ivel      init      p5
          midinoteonkey inum, ivel    ; ...FROM A MIDI KEYBOARD
kfreq     init      p6                ; CONTROLLER 1: HOW FAST THE MELODY TURNS
          midicontrolchange 1, kfreq, .02, 3
kdur      linseg    p7, p3, p8        ; CONTROLLER 2: DURATION, AND PAUSE, OF EACH NOTE
          midicontrolchange 2, kdur, .5, .02
kpitch    init      p9                ; CONTROLLER 3: THE RANGE OF THE MELODY
          midicontrolchange 3, kpitch, 0, 24
k1        oscil     kpitch, kfreq, 1
; WITH AN EXTERNAL SYNTHESIZER: moscil 1, inum+k1, ivel, kdur, kdur
ktrig     metro     .5/kdur
          if        ktrig == 1 then
          event     "i", 500, 0, kdur, int(inum+k1), ivel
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
f1   0  8192  10 1 ; sine wave

; ins  strt  dur  key  vel  turn  dur1  dur2  range
i 410  0     8    60   100  .5    .1    .1    12
i 410  8     8    55   100  .13   .2    .03   24
</CsScore>
</CsoundSynthesizer>
