<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2204.csd: Vibrato from a Delay Line
; Russell Pinkston. From The Csound Book, chapter 22. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2204                ; VDELAY VIBRATO
icps      =         cpspch(p5)          ; BASIC PITCH
ilfohz    =         p6                  ; LFO RATE IN CPS
idelfac   =         p7                  ; BETWEEN 0 & .999
imaxdel   =         p8                  ; MAX DELAY IN MILLISECONDS
ilfoamp   =         idelfac*imaxdel/2   ; LFO FN IS +/- 1
kgate     linen     p4, .1, p3, .2      ; BASIC NOTE ENVLP
avarydel  oscili    ilfoamp, ilfohz, 1  ; FN1 IS LFO WAVE
asig      oscili    kgate, icps, 2      ; FN2 IS OSC WAVE
adelay    =         imaxdel/2+avarydel  ; OFFSET TO .5 MAX
aout      vdelay    asig, adelay, imaxdel ; VARYING DELAY
          outall    aout
          endin
</CsInstruments>
<CsScore>
f1   0  512   10 1          ; the shape of the vibrato
f2   0  512   10 1 .5 .3 .2 ; the sound: five partials

; ins   strt  dur  amp  pch   lfohz  depth  maxdlt
i 2204  0     3    0.6  8.00  5      .9     1
i 2204  +     .    .    .     .      .      2
i 2204  +     .    .    .     .      .      3
i 2204  +     .    .    .     .      .      4
</CsScore>
</CsoundSynthesizer>
