<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 307.csd: A Sub-Oscillator and a Filter
; Michael Berry. From The Csound Book, CD-ROM chapter 2. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     307
inote     init      p4                ; THE KEY FROM THE SCORE, OR...
ivel      init      p5
          midinoteonkey inote, ivel   ; ...FROM A MIDI KEYBOARD
kbend     init      0
          midipitchbend kbend
knote     =         cpsmidinn(inote+kbend)
iveloc    =         ivel/128*.3
kctl7     init      127
          midicontrolchange 7, kctl7
itab      table     ivel, 6
kenv      linenr    1, 1, 2, .01
kctl16    line      p6, p3, p7        ; CONTROLLER 16, THE FILTER
          midicontrolchange 16, kctl16
kfilt     =         200+kctl16/127*2000 ; FROM 200 TO 2200 HZ
aout      oscil     iveloc*kenv, knote, itab
kenv2     linenr    1, (128-ivel)*.03125, .5, .01 ; A HARD STROKE HAS A FAST ATTACK
aout2     oscil     iveloc*kenv2*.5, knote*.5, itab
afilt     tone      aout+aout2, kfilt
          outall    afilt*kctl7*.0078125*.7
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1                                       ; sine wave
f2   0  4096  10 1 0 .111 0 .04 0 .02                    ; triangle wave
f3   0  4096  10 1 0 .333 0 .2 0 .143 0 .111             ; square wave
f4   0  4096  10 1 .5 .333 .25 .2 .167 .143 .125 .111 .1 ; sawtooth wave
f6   0  128   -17 0 1 32 2 64 3 96 4                     ; chooses a waveform for each of the 128 values

; ins  strt  dur  key  vel  filt1  filt2
i 307  0     3    48   120  0      127
i 307  0     3    55   120  0      127
i 307  4     5    48   70   127    0
i 307  4     5    60   70   127    0
i 307  10    4    43   110  20     100
i 307  10    4    58   110  20     100
i 307  10    4    65   110  20     100
</CsScore>
</CsoundSynthesizer>
