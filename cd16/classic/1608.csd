<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1608.csd: The Author's Sound Example
; Pedro A. G. Batista. From The Csound Book, CD-ROM chapter 16. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; PLAYS A SOUNDFILE
asig      diskin2   p4, 1
          outall    asig*p5
          endin
</CsInstruments>
<CsScore>
; THE TRAINING SOUNDS, THE STIMULUS, AND THE RESPONSE OF 1998
; ins  strt  dur  sound        amp
i 1    0     2    "drum.wav"   .6
i 1    2.2   2    "hat.wav"    .6
i 1    4.4   2    "noise.wav"  .25
i 1    6.8   2    "morph.wav"  .9
</CsScore>
</CsoundSynthesizer>
