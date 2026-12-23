<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 901.csd: Tutorials 1 and 2: One Pluck
; Matt Ingalls. From The Csound Book, CD-ROM chapter 9. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     901               ; BEGINS THE INSTRUMENT DEFINITION
asig      pluck     .5, 440, 440, 0, 1 ; CALLS THE pluck OPCODE AND RETURNS AN AUDIO SIGNAL
          outall    asig              ; SENDS THE SIGNAL TO THE OUTPUT
          endin                       ; ENDS THE INSTRUMENT DEFINITION
</CsInstruments>
<CsScore>
; ins  strt  dur
i 901  0     5
</CsScore>
</CsoundSynthesizer>
