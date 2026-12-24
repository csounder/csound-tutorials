<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jou-spectral-scan-3.csd: Scans in Space
; Reginald Bain. From The Csound Catalog: The Csound Journal. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2

idur      =         p3
ifreq     =         2 * (p4 * 0.1)  ; For GEN09 partial
; specification
iamp      =         p5
ienv      =         p6

ideltaf   =         p7

i1        =         ideltaf
i2        =         2*ideltaf
i3        =         3*ideltaf
i4        =         5*ideltaf

iwf       =         p8
igldst    =         p9

ipani     =         p10
ipanf     =         p11

aenv      oscili    iamp, 1/idur, ienv

kfreq     expon     ifreq, idur, igldst*ifreq

a1        oscili    aenv, kfreq, iwf

a2        oscili    aenv, kfreq+i1, iwf
a3        oscili    aenv, kfreq-i1, iwf

a4        oscili    aenv, kfreq+i2, iwf
a5        oscili    aenv, kfreq-i2, iwf

a6        oscili    aenv, kfreq+i3, iwf
a7        oscili    aenv, kfreq-i3, iwf

a8        oscili    aenv, kfreq+i4, iwf
a9        oscili    aenv, kfreq-i4, iwf

kpan      linseg    ipani, idur, ipanf
kangle    =         kpan*3.141592*0.5
kpanl     =         sin(kangle)
kpanr     =         cos(kangle)

asig1     =         a1+a3+a5+a7+a9
asig2     =         a1+a2+a4+a6+a8

          outs      kpanl*asig1, kpanr*asig2

          endin
</CsInstruments>
<CsScore>
; Fibonacci amplitude envelope
f 6 0 1025 7 0 128 1 128 .8 256 .3 257 0

; Inharmonic source spectra (Fibonacci and Lucas)

;             1.3       2.1       3.4       5.5       8.9       14.4       23.3
f 41 0 4096 9 13 .89 0 21 .55 0 34 .34 0 55 .21 0 89 .13 0 144 .08 0 233 .05 0

;             1.1       1.8       2.9       4.7       7.6       12.3       19.9
f 42 0 4096 9 11 .89 0 18 .55 0 29 .34 0 47 .21 0 76 .13 0 123 .08 0 199 .05 0

; Inharmonic tone examples (Fibonacci and Lucas)
; Bain 2011, 2:58-3:08

;   st idur ifreq iamp ienv ideltaf iwf igldst ipani ipanf
i 2 0  10   60    .444 6    .01     41  1.0    .99   .01  ; L->R

;   st idur ifreq iamp ienv ideltaf iwf igldst ipani ipanf
i 2 10 10   60    .444 6    .01     42  1.0    .01   .99  ; R->L

; Inharmonic glissando tone examples (Fibonacci and Lucas)

;   st idur ifreq iamp ienv ideltaf iwf igldst ipani ipanf
i 2 20 10   60    .444 6    .01     41  2.0    .99   .01  ; L->R

;   st idur ifreq iamp ienv ideltaf iwf igldst ipani ipanf
i 2 30 10   60    .444 6    .01     42  .5     .01   .99  ; R->L

; Spiral canons
; Bain 2011, 4:10-5:09

;    st   idur  ifreq   iamp    ienv   ideltaf   iwf    igldst   ipani   ipanf

;    st   idur  ifreq   iamp    ienv   ideltaf   iwf    igldst   ipani   ipanf

;    st   idur  ifreq   iamp    ienv   ideltaf   iwf    igldst   ipani   ipanf
</CsScore>
</CsoundSynthesizer>
