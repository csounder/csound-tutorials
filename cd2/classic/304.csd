<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 304.csd: A Volume Control and a Choice of Waveforms
; Michael Berry. From The Csound Book, CD-ROM chapter 2. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     304
inote     init      p4                ; THE KEY FROM THE SCORE, OR...
ivel      init      p5
          midinoteonkey inote, ivel   ; ...FROM A MIDI KEYBOARD
icps      =         cpsmidinn(inote)
iveloc    =         ivel/128*.3
kctl7     line      p6, p3, p7        ; CONTROLLER 7, THE VOLUME
          midicontrolchange 7, kctl7
ictl16    init      p8                ; CONTROLLER 16, THE WAVEFORM
          midicontrolchange 16, ictl16
itab      table     ictl16, 6
aout      oscil     iveloc, icps, itab
          outall    aout*kctl7*.0078125
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1                                       ; sine wave
f2   0  4096  10 1 0 .111 0 .04 0 .02                    ; triangle wave
f3   0  4096  10 1 0 .333 0 .2 0 .143 0 .111             ; square wave
f4   0  4096  10 1 .5 .333 .25 .2 .167 .143 .125 .111 .1 ; sawtooth wave
f6   0  128   -17 0 1 32 2 64 3 96 4                     ; chooses a waveform for each of the 128 values

; CONTROLLER 16 MOVES UP
; ins  strt  dur  key  vel  vol1  vol2  wave
i 304  0     .8   60   110  127   127   0
i 304  0.9   .8   60   110  127   127   40
i 304  1.8   .8   60   110  127   127   70
i 304  2.7   .8   60   110  127   127   127

; CONTROLLER 7 MOVES DURING THE NOTE
; ins  strt  dur  key  vel  vol1  vol2  wave
i 304  3.6   .8   55   110  0     127   127
i 304  4.5   .8   55   110  127   20    70
</CsScore>
</CsoundSynthesizer>
