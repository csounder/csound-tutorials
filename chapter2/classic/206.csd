<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 206.csd: Waveshaping with Chebyshev Polynomials
; Jon Christopher Nelson. From The Csound Book, chapter 2. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     206                      ; WAVESHAPING WITH NORMALIZATION
iwshpfun  =         p6
inormfun  =         p7
ksweep    linseg    0, p3*.5, .49, p3*.5, 0  ; INDEX SWEEP FUNCTION
aindex    oscili    ksweep, p5, 2            ; SOUND TO WAVESHAPE
atable    tablei    aindex, iwshpfun, 1, .5  ; WAVESHAPE AINDEX
knorm     tablei    ksweep*2, inormfun, 1    ; MAKE NORMALIZATION FUNCTION
knorm     limit     knorm, 0, 200            ; NO HUGE GAIN AT THE VERY START
kenv      linen     p4, .01, p3, .02         ; AMPLITUDE ENVELOPE
asig      =         (atable*knorm)*kenv      ; NORMALIZE AND IMPOSE ENVELOPE
          outall    asig
          endin
</CsInstruments>
<CsScore>
f2   0  8192  10 1                                                                  ; sine
f28  0  4097  13 1 1 1 0 .8 0 .5 0 .2                                               ; GEN13, DC and even harmonics
f280 0  2049  4 28 1                                                                ; its normalizer
f29  0  4097  14 1 1 1 0 .8 0 .5 0 .2                                               ; GEN14, the same harmonics
f290 0  2049  4 29 1                                                                ; its normalizer
f30  0  4097  14 1 1 0 1 0 .6 0 .4 0 .1                                             ; GEN14, odd harmonics
f300 0  2049  4 30 1                                                                ; its normalizer
f31  0  4097  13 1 1 1 .666 .5 .3 0 0 .3 0 .2 .25 .33 0 0 .1 0 .45 .33 .2 .1 .1 .15 ; GEN13, over 20 harmonics
f310 0  2049  4 31 1                                                                ; its normalizer
f32  0  8193  13 1 1 1 1 -1 -1 1 1 -1 -1 1 1 -1 -1 1 1 -1 -1                        ; GEN13, signification: pairs of harmonics inverted
f320 0  2049  4 32 1                                                                ; its normalizer

; GEN13, DC and even harmonics
; ins  strt  dur  amp  frq  wfun  nfun
i 206  0     3    0.6  440  28    280

; GEN14, the same harmonics
; ins  strt  dur  amp  frq  wfun  nfun
i 206  4     .    .    .    29    290

; GEN14, odd harmonics
; ins  strt  dur  amp  frq  wfun  nfun
i 206  8     .    .    .    30    300

; GEN13, over 20 harmonics
; ins  strt  dur  amp  frq  wfun  nfun
i 206  12    .    .    .    31    310

; GEN13, signification
; ins  strt  dur  amp  frq  wfun  nfun
i 206  16    .    0.6  .    32    320
</CsScore>
</CsoundSynthesizer>
