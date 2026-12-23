<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1607.csd: White, Pink, Brown and Blue Noise
; John ffitch. From The Csound Book, chapter 16. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1607               ; THE COLORS OF NOISE
awhite    rand      1
          if p5 == 2 then
asig      pinkish   awhite, 1           ; PINK: EACH OCTAVE HAS THE SAME POWER
          elseif p5 == 3 then
asig      integ     awhite             ; BROWN: ADD UP THE WHITE NOISE, A RANDOM WALK
asig      dcblock2  asig
          elseif p5 == 4 then
apink     pinkish   awhite, 1
asig      diff      apink              ; BLUE: 3 DB PER OCTAVE UPWARD
          else
asig      =         awhite
          endif
asig      balance   asig, a(k(p4))
aenv      linseg    0, .05, 1, p3-.1, 1, .05, 0
          outall    asig*aenv
          endin
</CsInstruments>
<CsScore>
; WHITE
; ins   strt  dur  rms  color
i 1607  0     2.5  .1   1

; PINK
; ins   strt  dur  rms  color
i 1607  3     2.5  .1   2

; BROWN
; ins   strt  dur  rms  color
i 1607  6     2.5  .1   3

; BLUE
; ins   strt  dur  rms  color
i 1607  9     2.5  .1   4
</CsScore>
</CsoundSynthesizer>
