<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1502.csd: A Dynamic Wave-Packet Synthesizer
; Pedro A. G. Batista. From The Csound Book, CD-ROM chapter 15. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; STANDARD 4: DAUBECHIES
giF1       ftgen     1, 0, 4, -2, 0.4829629131445341, 0.8365163037378079, 0.2241438680420134, -0.1294095225512604
; STANDARD 10
giF2       ftgen     2, 0, 16, -2, 0.160102397974, 0.603829269797, 0.724308528438, 0.138428145901, -0.242294887066, -0.032244869585, 0.077571493840, -0.006241490213, -0.012580751999, 0.003335725285
; STANDARD 12
giF3       ftgen     3, 0, 16, -2, 0.111540743350, 0.494623890398, 0.751133908021, 0.315250351709, -0.226264693965, -0.129766867567, 0.097501605587, 0.027522865530, -0.031582039318, 0.000553842201, 0.004777257511, -0.001077301085
; COIFMAN 12
giF4       ftgen     4, 0, 16, -2, .0115875967387, -.02932013798, -.04763959031, .273021046535, .574682393857, .294867193696, -.0540856070917, -.0420264804608, .0167444101633, .00396788361296, -.00128920335614, -.000509505399
; COIFMAN 6
giF5       ftgen     5, 0, 8, -2, (sqrt(15)-3.0)/32.0, (1.0-sqrt(15))/32.0, (3.0-sqrt(15))/16.0, (sqrt(15)+3.0)/16.0, (sqrt(15)+13.0)/32.0, (9.0-sqrt(15))/32.0
; THE MIRROR OF THE FILTER
giF6       ftgen     6, 0, 16, -7, 0, 16, 0
; THE SIZE OF EACH FILTER
giF7       ftgen     7, 0, 8, -2, 4, 10, 12, 12, 6
; THE SEQUENCE OF FILTERS
giF8       ftgen     8, 0, 16, -7, 0, 16, 0
gifilt    =         0
gimirr    =         0
gifsz     =         0
gistr     =         0                 ; START OF STORAGE AREA
giseq     =         8                 ; SEQ TABLE NUMBER
gktr      init      0
          zakinit   1, 16384

          instr     1                 ; MIRROR FILTER
ifilter   =         p4
imirror   =         6
isztab    =         7
ifiltsz   table     ifilter-1, isztab
indx      =         0
loop:
ifil      table     ifiltsz-indx-1, ifilter
          tableiw   (frac((indx+1)/2)==0 ? 1 : -1)*ifil, indx, imirror
indx      =         indx+1
          if        indx<ifiltsz igoto loop
gifilt    =         ifilter
gimirr    =         imirror
gifsz     =         ifiltsz
gktr      init      1
          endin

          instr     2                 ; SEQUENCE OF FILTERS
iv0       =         p4
iv1       =         p5
iv2       =         p6
iv3       =         p7
iv4       =         p8
iv5       =         p9
iv6       =         p10
iv7       =         p11
iv8       =         p12
iv9       =         p13
iv10      =         p14
iv11      =         p15
iseq      =         giseq
          tableiw   iv0, 0, iseq
          tableiw   iv1, 1, iseq
          tableiw   iv2, 2, iseq
          tableiw   iv3, 3, iseq
          tableiw   iv4, 4, iseq
          tableiw   iv5, 5, iseq
          tableiw   iv6, 6, iseq
          tableiw   iv7, 7, iseq
          tableiw   iv8, 8, iseq
          tableiw   iv9, 9, iseq
          tableiw   iv10, 10, iseq
          tableiw   iv11, 11, iseq
gktr      init      1
          endin

          instr     3                 ; TONE BURST AND ANTICONVOLVE
ivector   =         p4
ivectsz   =         p5
iseqtab   =         giseq
iwavlen   =         p6                ; LENGTH OF WAVELET
i1pos     =         p7                ; POSITION OF THE SINGLE '1'
          igoto     perf
ini:
istart    =         gistr             ; START OF STORAGE AREA
ipass     =         -1
iovec     =         istart
ivlen     =         ivectsz
main0:
iivec     =         iovec
iovec     =         iivec+ivlen
ivlen     =         ivlen/2
ipass     =         ipass+1
          if        ivlen>iwavlen igoto main0
ii        =         0
loop01:
          ziw       (ii==i1pos ? 1 : 0), iovec+ii
ii        =         ii+1
          if        ii<ivlen igoto loop01
ifiltsz   =         gifsz             ; FILTER TABLE SIZE
istart    =         0
main:
istp      table     ipass, iseqtab
ipass     =         ipass-1
ifilter   =         (istp==0 ? gifilt : gimirr)
iivec     =         iovec
iovec     =         iivec-ivlen*2
ii        =         0
loop0:
          ziw       0, iovec+ii
ii        =         ii+1
          if        ii<ivlen*2 igoto loop0
ij        =         0
loop1:
ii        =         0
loop2:
ipos      =         2*ij+ii-int((2*ij+ii)/(2*ivlen))*2*ivlen
i_f       table     ii, ifilter
i_v       zir       iivec+ij
i_vv      zir       iovec+ipos
i_vv      =         i_vv+i_v*i_f
          ziw       i_vv, iovec+ipos
ii        =         ii+1
          if        ii<ifiltsz igoto loop2
ij        =         ij+1
          if        ij<ivlen igoto loop1
ivlen     =         ivlen*2
          if        ivlen<ivectsz igoto main
indx      =         0
imin      =         32767
imax      =         -32768
load:
isig      zir       istart+indx
          if        isig<=imax igoto next1 ; FIND MAXIMUM AND MINIMUM
imax      =         isig              ; TO PERFORM NORMALIZATION
          igoto     next2
next1:
          if        isig>=imin igoto next2
imin      =         isig
next2:
          tableiw   isig, indx, ivector
indx      =         indx+1
          if        indx<ivectsz igoto load
indx      =         0
norm:
isig      table     indx, ivector
isig      =         (isig-imin)/(imax-imin)-.5 ; SCALE THE TABLE TO THE
          tableiw   isig, indx, ivector ; RANGE [-.5, +.5]
indx      =         indx+1
          if        indx<ivectsz igoto norm
          rireturn
perf:
          if        gktr==0 kgoto end
gktr      =         0
          reinit    ini
end:
          endin

          instr     5                 ; PLAYS THE TABLE
ivector   =         p4
iamp      =         p5
ifrq0     =         p6
ifrq1     =         p7
kamp      linseg    0, p3/8 , iamp, 3*p3/4, iamp, p3/8, 0
kfrq      linseg    ifrq0, p3, ifrq1
asig      oscil     kamp, kfrq, ivector
          outall    asig
          endin
</CsInstruments>
<CsScore>
f10  0  8192  -7 0 8192 0 ; the tone burst

; ins  strt  dur  filter
i 1    0     0    1
i 1    1     0    5
i 1    3     0    3
i 1    4     0    5
i 1    5     0    1
i 1    6     0    5
i 1    7     0    1
; ins  strt  dur  4096  2048  1024  512  256  128  64  32  16  8  4  2
i 2    0     2    0     1     0     0    0    0    0   0   0   0  0  0
i 2    2     2    0     0     0     0    0    0    0   1   1   1  1  1
i 2    4     1    0     0     1     0    0    0    1   0   1   0  1  0
i 2    5     1    1     1     0     0    0    0    0   0   0   0  1  1
i 2    6     2    0     0     0     0    0    0    0   0   0   1  1  1
; ins  strt  dur  vectab  vecsz  wavsz  1pos
i 3    0     8    10      8192   2      0
; ins  strt  dur  vectab  amp  frq0  frq1
i 5    0     1.8  10      .5   44    22
i 5    2     1.8  10      .5   8     16
i 5    4     0.8  10      .5   10    6
i 5    5     0.8  10      .5   2     8
i 5    6     0.8  10      .5   11    22
i 5    7     1.3  10      .5   33    1
</CsScore>
</CsoundSynthesizer>
