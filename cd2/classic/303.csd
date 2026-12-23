<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 303.csd: The Simplest MIDI Instrument
; Michael Berry. From The Csound Book, CD-ROM chapter 2. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     303
inote     init      p4                ; THE KEY FROM THE SCORE, OR...
ivel      init      p5
          midinoteonkey inote, ivel   ; ...FROM A MIDI KEYBOARD
icps      =         cpsmidinn(inote)  ; THE SAME AS cpsmidi
iveloc    =         ivel/128*.3       ; THE SAME AS ampmidi .3
aout      oscil     iveloc, icps, 1
          outall    aout
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1 ; sine wave

; ins  strt  dur  key  vel
i 303  0     0.4  60   60
i 303  0.5   0.4  64   80
i 303  1     0.4  67   100
i 303  1.5   0.4  72   127
i 303  2     2    48   90
i 303  2     2    60   90
i 303  2     2    67   90
</CsScore>
</CsoundSynthesizer>
