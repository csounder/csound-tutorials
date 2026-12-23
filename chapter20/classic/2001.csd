<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2001.csd: A Sine Wave from Its Formula
; R. Erik Spjut. From The Csound Book, chapter 20. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2001              ; 440 HZ SINE WAVE AT FULL AMPLITUDE
itwopi    =         2*3.141592653589793238
a1        phasor    440
a2        =         .98*sin(itwopi*a1)
          outall    a2
          endin
</CsInstruments>
<CsScore>
; ins   strt  dur
i 2001  0     5
</CsScore>
</CsoundSynthesizer>
