<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 909.csd: A Score Generator inside the Orchestra
; Matt Ingalls. From The Csound Book, CD-ROM chapter 9. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     909               ; THIS INSTRUMENT MAKES THE SOUND
kenv      linseg    0, .01, p4, p3-.03, p4, .02, 0
kindex    expseg    p6, p3, .1
asig      foscili   kenv, p5, 1, 1.41, kindex, 1
          outch     1, asig*sqrt(1-p7), 2, asig*sqrt(p7)
          endin

          instr     910               ; THE EVENT GENERATOR
kdens     expseg    p4, p3*.6, p5, p3*.4, p4 ; NOTES IN A SECOND
kpitmin   linseg    p6, p3, p7        ; LOWEST PITCH, IN OCTAVES
krange    linseg    .2, p3*.6, 3, p3*.4, .5 ; SIZE OF THE CLOUD, IN OCTAVES
kdur      linseg    .4, p3*.6, .08, p3*.4, 1.2
knext     init      0                 ; TIME OF THE NEXT NOTE
know      timeinsts
          if        know >= knext then
kpitch    linrand   krange            ; LOW PITCHES ARE MORE LIKELY THAN HIGH ONES
kwait     linrand   3/kdens
kindex    random    .5, 6
kpan      random    0, 1
          event     "i", 909, 0, kdur, .12, cpsoct(kpitmin+kpitch), kindex, kpan
knext     =         know+kwait
          endif
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1 ; sine wave

; ins  strt  dur  dens1  dens2  pit1  pit2
i 910  0     20   3      40     6     7.5
</CsScore>
</CsoundSynthesizer>
