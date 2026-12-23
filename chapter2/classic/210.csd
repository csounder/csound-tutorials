<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 210.csd: Wave-Terrain Synthesis
; Jon Christopher Nelson. From The Csound Book, chapter 2. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     210                      ; 3D WAVE-TERRAIN
kenv      linen     p4, .02, p3, .02         ; AMP ENVELOPE
; X INDEX VALUES
axtrans   line      p5, p3, p6               ; TRANSVERSE X MOVEMENT
kxamp     line      p7, p3, p8               ; INDEX OSCILLATOR AMP
kxamp     =         kxamp*.5                 ; SCALES XAMP
kxfreq    line      p9, p3, p10              ; X INDEX OSCIL FREQUENCY
axndx     oscili    kxamp, kxfreq, p11       ; P11=X INDEX FUNCTION
axndx     =         frac(axndx+1000.5+axtrans) ; FRACTIONAL VALUES ONLY
; Y INDEX VALUES
aytrans   line      p12, p3, p13             ; TRANSVERSE Y MOVEMENT
kyamp     line      p14, p3, p15             ; INDEX OSCILLATOR AMP
kyamp     =         kyamp*.5                 ; SCALES YAMP
kyfreq    line      p16, p3, p17             ; Y INDEX OSCIL FREQUENCY
ayndx     oscili    kyamp, kyfreq, p18       ; P18=Y INDEX FUNCTION
ayndx     =         frac(ayndx+1000.5+aytrans) ; FRACTIONAL VALUES ONLY
; AUDIO
ax        tablei    axndx, p19, 1, 0, 0      ; P19=X FUNCTION
ay        tablei    ayndx, p20, 1, 0, 0      ; P20=Y FUNCTION
az        =         (ax*ay)*kenv             ; Z-AXIS TERRAIN WAVEFORM
          outall    az
          endin
</CsInstruments>
<CsScore>
f2   0  8193  10 1                         ; sine
f3   0  8193  7 -1 8192 1                  ; a line from -1 to 1, the x and y index
f10  0  8193  10 0 0 1                     ; terrain: the third harmonic
f61  0  8193  10 0 0 1                     ; terrain: the third harmonic
f62  0  8193  10 1 .43 0 .25 .33 .11 0 .75 ; terrain: seven harmonics
f63  0  8193  9 1 1 0 1.5 1 0              ; terrain: partials 1 and 1.5
f64  0  8193  9 3 1 0 3.5 1 0              ; terrain: partials 3 and 3.5

; sine x sine: slow drift, then rising orbits
; ins  strt  dur  amp  xt1  xt2   xa1  xa2  xf1  xf2  xfn  yt1  yt2  ya1  ya2  yf1  yf2  yfn  xtab  ytab
i 210  0     5    0.6  -.5  .5    .1   .1   440  440  3    0    0    1    1    440  440  3    2     2
i 210  6     5    0.6  0    0     1    1    440  440  3    -.5  .5   .1   .1   440  440  3    2     2
s
; ins  strt  dur  amp  xt1  xt2   xa1  xa2  xf1  xf2  xfn  yt1  yt2  ya1  ya2  yf1  yf2  yfn  xtab  ytab
i 210  0     5    0.6  -.5  .5    .1   10   110  110  3    0    3    3    1    110  110  3    2     2
i 210  6     5    0.6  .25  -.25  3    1    110  110  3    -.5  .5   .1   10   110  110  3    2     2
s
; third harmonic
; ins  strt  dur  amp  xt1  xt2   xa1  xa2  xf1  xf2  xfn  yt1  yt2  ya1  ya2  yf1  yf2  yfn  xtab  ytab
i 210  0     5    0.6  -.5  .5    .1   .1   440  440  3    0    0    1    1    440  440  3    2     61
i 210  6     5    0.6  0    0     1    1    440  440  3    -.5  .5   .1   .1   440  440  3    2     61
s
; ins  strt  dur  amp  xt1  xt2   xa1  xa2  xf1  xf2  xfn  yt1  yt2  ya1  ya2  yf1  yf2  yfn  xtab  ytab
i 210  0     5    0.6  -.5  .5    .1   10   110  110  3    0    3    3    1    110  110  3    2     61
i 210  6     5    0.6  .25  -.25  3    1    110  110  3    -.5  .5   .1   10   110  110  3    2     61
s
; complex terrain
; ins  strt  dur  amp  xt1  xt2   xa1  xa2  xf1  xf2  xfn  yt1  yt2  ya1  ya2  yf1  yf2  yfn  xtab  ytab
i 210  0     5    0.6  -.5  .5    .1   .1   440  440  3    0    0    1    1    440  440  3    62    10
i 210  6     5    0.6  0    0     1    1    440  440  3    -.5  .5   .1   .1   440  440  3    62    10
s
; ins  strt  dur  amp  xt1  xt2   xa1  xa2  xf1  xf2  xfn  yt1  yt2  ya1  ya2  yf1  yf2  yfn  xtab  ytab
i 210  0     5    0.6  -.5  .5    .1   10   110  110  3    0    3    3    1    110  110  3    62    10
i 210  6     5    0.6  .25  -.25  3    1    110  110  3    -.5  .5   .1   10   110  110  3    62    10
s
; bent terrain
; ins  strt  dur  amp  xt1  xt2   xa1  xa2  xf1  xf2  xfn  yt1  yt2  ya1  ya2  yf1  yf2  yfn  xtab  ytab
i 210  0     5    0.6  -.5  .5    .1   .1   440  440  3    0    0    1    1    440  440  3    63    64
i 210  6     5    0.6  0    0     1    1    440  440  3    -.5  .5   .1   .1   440  440  3    63    64
s
; ins  strt  dur  amp  xt1  xt2   xa1  xa2  xf1  xf2  xfn  yt1  yt2  ya1  ya2  yf1  yf2  yfn  xtab  ytab
i 210  0     5    0.6  -.5  .5    .1   10   110  110  3    0    3    3    1    110  110  3    63    64
i 210  6     5    0.6  .25  -.25  3    1    110  110  3    -.5  .5   .1   10   110  110  3    63    64
</CsScore>
</CsoundSynthesizer>
