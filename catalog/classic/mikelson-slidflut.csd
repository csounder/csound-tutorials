<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mikelson-slidflut.csd: Perry Cook's Slide Flute
; Hans Mikelson. From The Csound Catalog: Mikelson Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; PHYSICAL MODELS
; CODED:  1/22/97 HANS MIKELSON

; PERRY COOK'S SLIDE FLUTE

          instr     2
          setksmps  1
aflute1   init      0

; FLOW SETUP

kenv1     linseg    0, .05, 1.1*p4, .1, .98*p4, p3-.15, .95*p4
kenv2     linseg    1, p3-.01, 1, .01, 0
aflow1    rand      kenv1
aflow1    =         aflow1/p4
asum1     =         aflow1*.0356 + kenv1/p4
asum2     =         asum1 + aflute1*.4

; EMBOUCHURE

ax        delayr    1/p5/4
          delayw    asum2
apoly     =         ax - ax*ax*ax
asum3     =         apoly + aflute1*.4

avalue    tone      asum3, 8*p5

; BORE

aflute1   delayr    1/p5/2
          delayw    avalue

          outall    avalue*p4*kenv2
          endin
</CsInstruments>
<CsScore>
;   START DUR AMPLITUDE PITCH
i 2 0     .4  .488      220
i 2 .4    .2  .366      258.3
i 2 .6    .   .397      289.5
i 2 .8    .   .427      328.9
i 2 1     .   .458      440
i 2 1.2   .   .488      289.5
i 2 1.4   .   .427      328.9
i 2 1.6   .4  .488      258.3
i 2 2     .2  .519      516.6
i 2 2.2   .   .458      440
i 2 2.4   .   .519      386.4
i 2 2.6   .   .458      440
i 2 2.8   .   .427      289.5
i 2 3.    .4  .519      328.9
</CsScore>
</CsoundSynthesizer>
