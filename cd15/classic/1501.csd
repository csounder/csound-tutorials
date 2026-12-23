<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1501.csd: A Wave-Packet Synthesizer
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
gifilt    =         0
gimirr    =         0
gifsz     =         0
          zakinit   1, 1022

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
          endin

          instr     3                 ; TONE BURST: A SINGLE ONE AMONG ZEROS
ivectsz   =         p4                ; AUDIO TABLE SIZE
iwavlen   =         p5                ; LENGTH OF WAVELET
i1pos     =         p6                ; POSITION OF THE SINGLE '1'
istart    =         0                 ; START OF STORAGE AREA
ipass     =         0
iovec     =         istart
ivlen     =         ivectsz
main:
iivec     =         iovec
iovec     =         iivec+ivlen
ivlen     =         ivlen/2
ipass     =         ipass+1
          if        ivlen>iwavlen igoto main
ii        =         0
loop1:
          ziw       (ii==i1pos ? 1 : 0), iovec+ii
ii        =         ii+1
          if        ii<ivlen igoto loop1
givec     =         iovec
gilen     =         ivlen
giseq     =         ipass
          endin

          instr     4                 ; ANTICONVOLVE
ivector   =         p4
ivectsz   =         p5
iseqtab   =         p6
ifilter   =         gifilt            ; FILTER TABLE NUMBER
imirror   =         gimirr            ; MIRROR TABLE NUMBER
ifiltsz   =         gifsz             ; FILTER TABLE SIZE
istart    =         0
iovec     =         givec
ivlen     =         gilen
ipass     =         giseq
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
f8   0  512   -7 0 512 0           ; the first tone burst
f18  0  512   -7 0 512 0           ; the second tone burst
f28  0  512   -7 0 512 0           ; the third tone burst
f9   0  16    -2 0 1 0 1 1 0 0 0 0 ; sequence of filters for table sizes 512 256 128 64 32 16 8 4 2: 0 is H, 1 is G
f19  0  16    -2 0 0 1 0 0 0 0 0 0 ; another sequence
f29  0  16    -2 0 0 0 0 0 0 1 0 0 ; another sequence

; FILTER 1, THE SEQUENCE IN THE TEXT
; ins  strt  dur  filter
i 1    0     0    1
; ins  strt  dur  vecsz  wavsz  1pos
i 3    0     0    512    4      0
; ins  strt  dur  vectab  vecsz  seqtab
i 4    0     0    8       512    9
; ins  strt  dur  vectab  amp  frq0  frq1
i 5    0     5    8       .5   1     55

; FILTER 5
; ins  strt  dur  filter
i 1    5.5   0    5
; ins  strt  dur  vecsz  wavsz  1pos
i 3    5.5   0    512    4      0
; ins  strt  dur  vectab  vecsz  seqtab
i 4    5.5   0    18      512    19
; ins  strt  dur  vectab  amp  frq0  frq1
i 5    5.5   5    18      .5   1     55

; FILTER 4
; ins  strt  dur  filter
i 1    11    0    4
; ins  strt  dur  vecsz  wavsz  1pos
i 3    11    0    512    4      0
; ins  strt  dur  vectab  vecsz  seqtab
i 4    11    0    28      512    29
; ins  strt  dur  vectab  amp  frq0  frq1
i 5    11    5    28      .5   1     55
</CsScore>
</CsoundSynthesizer>
