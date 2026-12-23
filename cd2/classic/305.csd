<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 305.csd: Velocity Switching and a Release
; Michael Berry. From The Csound Book, CD-ROM chapter 2. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     305
inote     init      p4                ; THE KEY FROM THE SCORE, OR...
ivel      init      p5
          midinoteonkey inote, ivel   ; ...FROM A MIDI KEYBOARD
kbend     init      0
          midipitchbend kbend
knote     =         cpsmidinn(inote+kbend) ; THE SAME AS cpsmidib
iveloc    =         ivel/128*.3
kctl7     init      100
          midicontrolchange 7, kctl7
itab      table     ivel, 6           ; THE VELOCITY CHOOSES THE WAVEFORM
kenv      linenr    1, 1, 2, .01
aout      oscil     iveloc*kenv, knote, itab
          outall    aout*kctl7*.0078125
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1                                       ; sine wave
f2   0  4096  10 1 0 .111 0 .04 0 .02                    ; triangle wave
f3   0  4096  10 1 0 .333 0 .2 0 .143 0 .111             ; square wave
f4   0  4096  10 1 .5 .333 .25 .2 .167 .143 .125 .111 .1 ; sawtooth wave
f6   0  128   -17 0 1 32 2 64 3 96 4                     ; chooses a waveform for each of the 128 values

; ins  strt  dur  key  vel
i 305  0     2    60   30
i 305  2.2   2    64   60
i 305  4.4   2    67   90
i 305  6.6   2    72   120
</CsScore>
</CsoundSynthesizer>
