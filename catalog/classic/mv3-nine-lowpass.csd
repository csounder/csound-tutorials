<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-nine-lowpass.csd: Nine Low-Pass Filters in a Stack
; Unknown author. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

; Instrument #1 - play the sawtooth waveform through a
; stack of filters.
          instr     1
; Use a nice sawtooth waveform.
asig      vco       10000, 440, 1
kgate     linen     1, .01, p3, .1
; Vary the cutoff frequency from 30 to 300 Hz.
kcutoff   line      30, p3, 1000
kresonance =         8
inumlayer =         9

alr       lowresx   asig, kcutoff, kresonance, inumlayer
alr       balance   alr, asig, 1
; It gets loud, so clip the output amplitude to 30,000.
a1        clip      alr, 1, 30000
          outall    (a1*kgate)/32768

          endin
</CsInstruments>
<CsScore>
; Table #1, a sine wave for the vco opcode.
f 1 0 16384 10 1

; Play Instrument #1 for two seconds.
i 1 0 4
e
</CsScore>
</CsoundSynthesizer>
