<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1608.csd: The van der Pol Oscillator
; John ffitch. From The Csound Book, chapter 16. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1608               ; Y'' - E*Y'*(1-Y^2) + Y = 0
          setksmps  1                  ; ONE STEP FOR EACH SAMPLE
ih        =         $M_PI*2*p5/sr
ke        expon     p6, p3, p7
ay        init      .01                ; START NEAR ZERO: IT GROWS BY ITSELF
av        init      0
ay        =         ay+ih*av
av        =         av+ih*(ke*(1-ay*ay)*av-ay)
kenv      linseg    p4, p3-.1, p4, .1, 0
          outall    ay/2*kenv
          endin
</CsInstruments>
<CsScore>
; A SMALL E: A SINE WAVE SWELLS UP TO A STEADY LEVEL
; ins   strt  dur  amp  freq  e1   e2
i 1608  0     4    .4   220   .02  .02

; E GROWS FROM .1 TO 8: THE SINE BECOMES A BUZZ
; ins   strt  dur  amp  freq  e1   e2
i 1608  4.5   8    .4   220   .1   8
</CsScore>
</CsoundSynthesizer>
