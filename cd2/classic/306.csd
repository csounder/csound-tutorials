<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 306.csd: A Pitch Bend of One Octave
; Michael Berry. From The Csound Book, CD-ROM chapter 2. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     306
inote     init      p4                ; THE KEY FROM THE SCORE, OR...
ivel      init      p5
          midinoteonkey inote, ivel   ; ...FROM A MIDI KEYBOARD
kbend     linseg    0, p3*.3, 0, p3*.3, p6, p3*.4, 0 ; THE WHEEL, FROM -1 TO 1
kbend     =         int(kbend*64)/64  ; IT SENDS ONLY 128 STEPS
          midipitchbend kbend
knote     =         cpsmidinn(inote+kbend*12) ; UP TO 12 SEMITONES
icps      =         cpsmidinn(inote)
iveloc    =         ivel/128*.3
kctl7     init      100
          midicontrolchange 7, kctl7
itab      table     ivel, 6
anote     interp    knote, icps       ; THE CORNERS OF THE STEPS BECOME SMOOTH
kenv      linenr    1, .1, 1, .01
aout      oscil     iveloc*kenv, anote, itab
          outall    aout*kctl7*.0078125
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1                                       ; sine wave
f2   0  4096  10 1 0 .111 0 .04 0 .02                    ; triangle wave
f3   0  4096  10 1 0 .333 0 .2 0 .143 0 .111             ; square wave
f4   0  4096  10 1 .5 .333 .25 .2 .167 .143 .125 .111 .1 ; sawtooth wave
f6   0  128   -17 0 1 32 2 64 3 96 4                     ; chooses a waveform for each of the 128 values

; ONE OCTAVE UP AND BACK
; ins  strt  dur  key  vel  bend
i 306  0     3    60   60   1

; ONE OCTAVE DOWN AND BACK
; ins  strt  dur  key  vel  bend
i 306  4     3    60   60   -1

; A FIFTH BENDS BY SEVEN SEMITONES
; ins  strt  dur  key  vel  bend
i 306  8     4    55   110  .59
i 306  8     4    62   110  .59
</CsScore>
</CsoundSynthesizer>
