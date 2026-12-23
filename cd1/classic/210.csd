<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 210.csd: 53 Tones for a MIDI Keyboard
; Bill Alves. From The Csound Book, CD-ROM chapter 1. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     210
inote     init      p5                ; THE NOTE NUMBER FROM THE SCORE...
ivel      init      p4*127
          midinoteonkey inote, ivel   ; ...OR FROM A MIDI KEYBOARD
ifact     pow       2, inote/53       ; EACH NOTE IS ONE STEP IN 53TET
ifreq     =         ifact*cpspch(7.00) ; 7.00 IS THE LOWEST PITCH AVAILABLE
kenv      expseg    .001, .01, 1, p3-.01, .001
asig      vco2      p4*kenv, ifreq, 12
asig      butterlp  asig, ifreq*5
          outall    asig
          endin
</CsInstruments>
<CsScore>
; A JUST MAJOR SCALE
; ins  strt  dur    amp  note
i 210  0     0.525  .4   53
i 210  0.35  0.525  .4   62
i 210  0.7   0.525  .4   70
i 210  1.05  0.525  .4   75
i 210  1.4   0.525  .4   84
i 210  1.75  0.525  .4   92
i 210  2.1   0.525  .4   101
i 210  2.45  0.525  .4   106

; ONE WHOLE TONE HAS NINE STEPS
; ins  strt  dur    amp  note
i 210  3.2   0.375  .4   53
i 210  3.45  0.375  .4   54
i 210  3.7   0.375  .4   55
i 210  3.95  0.375  .4   56
i 210  4.2   0.375  .4   57
i 210  4.45  0.375  .4   58
i 210  4.7   0.375  .4   59
i 210  4.95  0.375  .4   60
i 210  5.2   0.375  .4   61
i 210  5.45  0.375  .4   62
</CsScore>
</CsoundSynthesizer>
