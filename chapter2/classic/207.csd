<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 207.csd: Phase-Quadrature Waveshaping
; Jon Christopher Nelson. From The Csound Book, chapter 2. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     207                      ; PHASE-QUADRATURE WAVESHAPING
idur      =         p3
iamp      =         p4
ifrq      =         cpspch(p5)
iswp1     =         p6
iswp2     =         p7
kswp      line      iswp1, idur, iswp2       ; AMPLITUDE SWEEP VALUES
acosi     oscili    kswp*.5, ifrq, 2         ; F 2=COSINE WAVE
asine     oscili    kswp, ifrq, 1            ; F 1=SINE WAVE
atab1     tablei    acosi, 33, 1, .5         ; TABLES ACOSI TO GEN13
atab2     tablei    acosi, 34, 1, .5         ; TABLES ACOSI TO GEN14
knrm1     tablei    kswp, 35, 1              ; NORMALIZING F 35
knrm2     tablei    kswp, 36, 1              ; NORMALIZING F 36
anrm1     =         atab1*knrm1              ; NORMALIZE GEN13 SIGNAL
anrm2     =         atab2*knrm2*asine        ; NORMALIZE GEN14 SIGNAL
amix      =         anrm1+anrm2              ; MIX GEN13 AND GEN14
kenv      expseg    .00000003, idur*.1, iamp, idur*.1, iamp*.8, idur*.8, .00000003
asig      =         amix*kenv
          outall    asig
          endin
</CsInstruments>
<CsScore>
f1  0  8193  10  1                          ; sine
f2  0  8193  9   1 1 90                     ; cosine

; the pair in figure 2.34
f33 0  8193  15  1 1 1 0 1 180 .8 45 .6 270 .5 90 .4 225 .2 135 .1 315
f35 0  4097  4   33 1                       ; amp normalizer for f33
f36 0  4097  4   34 1                       ; amp normalizer for f34
; ins  strt  dur  amp   pch   swp1  swp2
i 207  0     5    0.6   8.00  0     1
i 207  +     5    0.57  8.00  1     0
s

; even harmonics with no phase shift, odd harmonics with phase shift
f33 0  8193  15  1 1 1 0 1 0 1 180 1 180 1 0 1 0 1 180 1 180 1 0 1 0 1 180 1 180
f35 0  4097  4   33 1                       ; amp normalizer for f33
f36 0  4097  4   34 1                       ; amp normalizer for f34
; ins  strt  dur  amp   pch   swp1  swp2
i 207  0     5    0.6   8.00  0     1
i 207  +     5    0.6   8.00  1     0
s

; different harmonic strengths and phases
f33 0  8193  15  1 1 1 0 1 0 .9 180 .5 270 .75 90 .4 45 .2 225 .1 0
f35 0  4097  4   33 1                       ; amp normalizer for f33
f36 0  4097  4   34 1                       ; amp normalizer for f34
; ins  strt  dur  amp   pch   swp1  swp2
i 207  0     5    0.6   8.00  0     1
i 207  +     5    0.51  8.00  1     0
s

; lower harmonics with no phase shift, upper harmonics with phase shift
f33 0  8193  15  1 1 1 0 1 0 .5 0 .9 0 .3 0 .75 0 .2 180 .6 180 .15 180 .5 180 .1 180
f35 0  4097  4   33 1                       ; amp normalizer for f33
f36 0  4097  4   34 1                       ; amp normalizer for f34
; ins  strt  dur  amp   pch   swp1  swp2
i 207  0     5    0.6   8.00  0     1
i 207  +     5    0.6   8.00  1     0
s

; lower harmonics with phase shift, upper harmonics with none
f33 0  8193  15  1 1 1 180 1 180 .5 180 .9 180 .3 180 .75 180 .2 0 .6 0 .15 0 .5 0 .1 0
f35 0  4097  4   33 1                       ; amp normalizer for f33
f36 0  4097  4   34 1                       ; amp normalizer for f34
; ins  strt  dur  amp   pch   swp1  swp2
i 207  0     5    0.6   8.00  0     1
i 207  +     5    0.57  8.00  1     0
</CsScore>
</CsoundSynthesizer>
