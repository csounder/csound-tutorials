<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1605a.csd: The Duffing Equation, Step by Step
; John ffitch. From The Csound Book, chapter 16. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1605               ; X'' + X = E*X^3, AT ANY PITCH
          setksmps  1                  ; ONE STEP FOR EACH SAMPLE
ih        =         $M_PI*2*p5/sr      ; HOW FAR TO GO IN ONE STEP
ke        line      p6, p3, p7         ; FROM A PURE TONE TOWARD THE EDGE
ax        init      1
ay        init      0
ax        =         ax+ih*ay
ay        =         ay+ih*(ke*ax*ax*ax-ax)
kenv      linseg    0, .02, p4, p3-.12, p4, .1, 0
          outall    ax*kenv
          endin
</CsInstruments>
<CsScore>
; E GROWS TO .6: THE PITCH SINKS
; ins   strt  dur  amp  freq  e1  e2
i 1605  0     6    .4   220   0   .6

; E GOES BELOW ZERO: THE PITCH RISES
; ins   strt  dur  amp  freq  e1  e2
i 1605  6.5   6    .4   220   0   -8
</CsScore>
</CsoundSynthesizer>
