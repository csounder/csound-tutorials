<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 802.csd: A Library of Instruments
; Michael Gogins. From The Csound Book, CD-ROM chapter 8. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; NELSON MARIMBA
ifreq     =         cpsoct(p4)
iatt      =         .02
irel      =         p3
isus      =         p3 - (iatt + irel)
          if        isus > 0 goto longenvelope
isus      =         0
p3        =         iatt + isus + irel
longenvelope:
iamp      =         ampdb(p5)*8.159e-05 ; SCALED TO A FULL SCALE OF 1
kformant1 =         ifreq / 2.1
kformant2 =         kformant1 * 2.1
kformant3 =         kformant2 * 2.1
k1        expseg    .000001, iatt, iamp , irel, .000001
k25       linseg    1, iatt, 1, irel,4
k1        =         k25 * k1
k10       linseg    2.25, iatt, 3, irel, 2
a1        gbuzz     k1, ifreq, k10, 0, 35, 42
a2        reson     a1, kformant1, kformant1 * .05, 1
a3        reson     a1, kformant2, kformant2 * .05, 1
a4        reson     a1, kformant2, kformant2 * .05, 1
a8        balance2  a4, a1
          outch     1, a8*(1-p6)/2, 2, a8*(1+p6)/2
          endin

          instr     2                 ; PLUCKED STRING
iatt      =         .012
irel      =         .075
isus      =         p3 - (iatt + irel)
          if        isus > 0 goto longenvelope
isus      =         0
p3        =         iatt + isus + irel
longenvelope:
ifreq     =         cpsoct(p4)
iamp      =         ampdb(p5)*0.0001272 ; SCALED TO A FULL SCALE OF 1
kenv      expseg    .00001, iatt, iamp, isus, iamp, irel, .00001
asig1     pluck     1, ifreq, ifreq * 1.002, 0, 1
asig2     pluck     1, ifreq * 1.003, ifreq, 0, 1
apluckout =         (asig1 + asig2) * kenv
          outch     1, apluckout*(1-p6)/2, 2, apluckout*(1+p6)/2
          endin

          instr     3                 ; PLUCKED STRING FILTERED
iatt      =         .02
irel      =         .075
isus      =         p3 - (iatt + irel)
          if        isus > 0 goto longenvelope
isus      =         0
p3        =         iatt + isus + irel
longenvelope:
ifreq     =         cpsoct(p4)
iamp      =         ampdb(p5)*2.822e-05 ; SCALED TO A FULL SCALE OF 1
kenv      expseg    .00001, iatt, iamp, isus, iamp, irel, .00001
asig1     pluck     1, ifreq, ifreq * 1.002, 0, 6
asig2     pluck     1, ifreq * 1.003, ifreq, 0, 6
apluckout =         (asig1 + asig2) * kenv * 7.5257
          outch     1, apluckout*(1-p6)/2, 2, apluckout*(1+p6)/2
          endin

          instr     4                 ; FITCH MARIMBA
iamp      =         ampdb(p5)*0.0001256 ; SCALED TO A FULL SCALE OF 1
i1        =         cpsoct(p4)
ip6       =         .15
i2        =         log(i1)/10.0 - ip6
icosinetable =         34
          if        p3 > .06 goto longenvelope
p3        =         .06
longenvelope:
k1        expseg    .0001, .03, iamp, p3 - .03, .001
k25       linseg    1, .03, 1, p3- .03, 3
k1        =         k25 * k1
k10       linseg    2.25, .03, 3, p3 - .03, 2
a1        gbuzz     k1, i1, k10, 0, 35, icosinetable
a2        reson     a1, 500, 50, 1
a3        reson     a2, 1500, 100, 1
a4        reson     a3, 2500, 150, 1
a5        reson     a4, 3500, 150, 1
a6        balance2  a5, a1
i6        =         ip6
          outch     1, a6*(1-p6)/2, 2, a6*(1+p6)/2
          endin

          instr     5                 ; RISSET PSEUDO-FLANGER
iatt      =         .015
idecay    =         .5
ifreq     =         cpsoct(p4)
iamp      =         ampdb(p5)*1.06e-05 ; SCALED TO A FULL SCALE OF 1
ioffset   =         0.04
i1        =         ioffset
i2        =         2 * ioffset
i3        =         3 * ioffset
i4        =         4 * ioffset
aenv      linen     iamp, iatt, p3, idecay
a1        oscili    aenv, ifreq, 33
a2        oscili    aenv, ifreq + i1, 33
a3        oscili    aenv, ifreq + i2, 33
a4        oscili    aenv, ifreq + i3, 33
a5        oscili    aenv, ifreq + i4, 33
a6        oscili    aenv, ifreq - i1, 33
a7        oscili    aenv, ifreq - i2, 33
a8        oscili    aenv, ifreq - i3, 33
a9        oscili    aenv, ifreq - i4, 33
asig      =         a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9
          outch     1, asig*(1-p6)/2, 2, asig*(1+p6)/2
          endin

          instr     6                 ; KELLEY HARPSICHORD
iduration =         p3
ifreq     =         cpsoct(p4)
iamp      =         ampdb(p5)*7.052e-05 ; SCALED TO A FULL SCALE OF 1
kenv      expon     iamp, iduration, 1/32768
apluck    pluck     iamp, ifreq, ifreq, 0, 1
aharp     oscili    kenv, ifreq, 46
asig      =         apluck + aharp
          outch     1, asig*(1-p6)/2, 2, asig*(1+p6)/2
          endin

          instr     7                 ; SCHOTTSTAEDT FM STRING
irise     =         .2
idecay    =         .2
ivibdel   =         .4
ivibwth   =         .01
ivibrte   =         5
ifc       =         cpsoct(p4)
iamp      =         ampdb(p5)*4.353e-05 ; SCALED TO A FULL SCALE OF 1
ifm1      =         ifc
ifm2      =         ifc * 3
ifm3      =         ifc * 4
indx1     =         7.5 / log(ifc)
indx2     =         15 / sqrt(ifc)
indx3     =         1.25 / sqrt(ifc)
kvib      init      0
          timout    0, ivibdel, transient
kvbctl    linen     1, .5, p3 - ivibdel, .1
krnd      randi     .005, 11
kvib      oscili    kvbctl * ivibwth + krnd, ivibrte * kvbctl, 1
transient:
          timout    .2, p3, sound
ktrans    linseg    1, .2, 0, 1, 0
anoise    randi     ktrans/32768, .4 * ifc
attack    oscili    anoise, 2000, 1
sound:
amod1     oscili    ifm1 * (indx1 + ktrans), ifm1, 1
amod2     oscili    ifm2 * (indx2 + ktrans), ifm2, 1
amod3     oscili    ifm3 * (indx3 + ktrans), ifm3, 1
aenv      linen     iamp + attack, irise, p3, idecay
asig      oscili    aenv, (ifc + amod1 + amod2 + amod3) * (1 + kvib), 1
          outch     1, asig*(1-p6)/2, 2, asig*(1+p6)/2
          endin

          instr     8                 ; FM VERY HIGH RATIO
icar      =         2
iratio    =         2.5
ifmamp    =         8
indx      =         6
iatt      =         .02
irel      =         .05
isus      =         p3 - (iatt + irel)
          if        isus > 0 goto longenvelope
isus      =         0
p3        =         iatt + isus + irel
longenvelope:
ifreq     =         cpsoct(p4)
ifreqb    =         ifreq * 1.003
icarb     =         icar * 1.004
iamp      =         ampdb(p5)*2.254e-05 ; SCALED TO A FULL SCALE OF 1
kindenv   expseg    .000001, iatt, 1, isus, .125, irel, .000001
kindex    =         kindenv * indx * ifmamp
aouta     foscili   iamp, ifreq, icar, iratio, indx, 1
aoutb     foscili   iamp, ifreqb, icarb, iratio, indx, 1
afmout    =         (aouta + aoutb) * kindenv * 2.565
          outch     1, afmout*(1-p6)/2, 2, afmout*(1+p6)/2
          endin

          instr     9                 ; GUITAR
iatt      =         .015
irel      =         .065
isus      =         p3 - (iatt + irel)
          if        isus > 0 goto longenvelope
isus      =         0
p3        =         iatt + isus + irel
longenvelope:
ifreq     =         cpsoct(p4)
iamp      =         ampdb(p5)*0.0001599 ; SCALED TO A FULL SCALE OF 1
kamp      linseg    0.0, iatt, iamp, isus, iamp, irel, 0.0
asig      pluck     kamp, ifreq, ifreq, 0, 1
af1       reson     asig, 110, 80
af2       reson     asig, 220, 100
af3       reson     asig, 440, 80
aout      balance2  0.6*af1+af2+0.6*af3+0.4*asig, asig
          outch     1, aout*(1-p6)/2, 2, aout*(1+p6)/2
          endin

          instr     10                ; GUITAR HARMONICS
iatt      =         .015
irel      =         .02
isus      =         p3 - (iatt + irel)
          if        isus > 0 goto longenvelope
isus      =         0
p3        =         iatt + isus + irel
longenvelope:
ifreq     =         cpsoct(p4)
iamp      =         ampdb(p5)*0.0002811 ; SCALED TO A FULL SCALE OF 1
kamp      linseg    0.0, iatt, iamp, isus, iamp,irel, 0.0
asig      pluck     kamp, ifreq, ifreq, 0, 6
          outch     1, asig*(1-p6)/2, 2, asig*(1+p6)/2
          endin

          instr     11                ; RISSET WAVESHAPER
iatt      =         0.015
irel      =         0.03
isus      =         p3 - (iatt + irel)
          if        isus > 0 goto longenvelope
isus      =         0
p3        =         iatt + isus + irel
longenvelope:
ifreq     =         cpsoct(p4)
iamp      =         ampdb(p5)*1.132e-05 ; SCALED TO A FULL SCALE OF 1
i1        =         1 / p3
i2        =         ifreq
a1        oscili    iamp, i1, 2
a2        oscili    a1, i2, 1
a3        linenr    1, iatt, irel, .01
a4        oscili    a3, i2 * .7071, 1
a5        =         a4 * a4
a6        =         a5 * a4
a7        =         a5 * a5
a8        =         a7 * a4
a9        =         a6 * a6
a10       =         a9 * a4
a11       =         a10 * a4
a12       =         a11 * a4
a13       =         1 + .841 * a4 - .707 * a5 - .595 * a6 + .5 * a7 + .42 * a8 - .354 * a9 - .297 * a10 + .25 * a11 + .21 * a12
a14       =         a13 * a2 * 5.06
          outch     1, a14*(1-p6)/2, 2, a14*(1+p6)/2
          endin

          instr     12                ; NELSON SHIMMER
iduration =         p3
ifreq     =         cpsoct(p4)
iamp      =         ampdb(p5)*0.0001063 ; SCALED TO A FULL SCALE OF 1
ipower    =         3
k1        linseg    0, iduration / 2, iamp, iduration / 2, 0
k2        randi     2, 25
k3        oscili    .03, 4 + k2, 1
a1        gbuzz     .33 + k3, ifreq, ipower, 1, 50, 4
k4        randi     1.2, 15
k5        oscili    .03, 4 + k2, 1
a2        gbuzz     .33 + k5, ifreq + (ifreq *.02), ipower, 1, 50, 4
k6        randi     1.5, 20
k7        oscili    .03, 4 + k2, 1
a3        gbuzz     .33 + k7, ifreq - (ifreq * .021), ipower, 1, 50, 4
a4        =         (a1 + a2 + a3) * k1
          outch     1, a4*(1-p6)/2, 2, a4*(1+p6)/2
          endin

          instr     13                ; CHOWNING SOPRANO
iatt      =         .02
irel      =         .1
isus      =         p3 - (iatt + irel)
          if        isus > 0 goto longenvelope
isus      =         0
p3        =         iatt + isus + irel
longenvelope:
ifreq     =         cpsoct(p4)
iamp      =         ampdb(p5)*1.497e-05 ; SCALED TO A FULL SCALE OF 1
i7        =         ifreq
i2        =         i7 * 7            ; OLD P6.
i2        =         (i2 / i7) + .5
i2        =         int(i2)
i3        =         .009              ; OLD P7.
i4        =         p4 / 150          ; OLD P8.
i5        =         p4 / 6 * .4       ; .09 = OLD P9.
i6        =         p4 / 5 + 1        ; OLD P10.
i8        =         i5 / i4
i9        =         exp(1.5 * log(iamp))
i10       =         .00311 * log(ifreq)
i11       =         sqrt(iamp)
i12       =         (1 - i3) * i11
i13       =         i4 * i7
i14       =         i9 * i3
a1        linen     i12, .1, p3, .08
a2        oscili    i13, i7, 3
a8        =         i7 + a2
a4        linen     i10, .6, p3, .1
a4        oscili    a4, i6, 3
a5        randi     i10, 15
a6        linseg    -.03, .07, .03, .03, 0, p3 - irel, 0
a6        =         a4 + a5 + a6 + 1.
a1        oscili    a1, (a8 + a2) * a6, 3
a7        =         (a2 * i8) + i2
a3        linseg    0, .07, .1, .03, 1., p3 - .18, 1, .02, .1, .06, 0
a3        =         a3 * (i9 * i3)
a3        oscili    a3, a7 * a6, 3
asig      =         (a1 + a3) * iamp * 14.0350
          outch     1, asig*(1-p6)/2, 2, asig*(1+p6)/2
          endin

          instr     14                ; KUNG FM MODULATED LEFT AND RIGHT DETUNED CHORUSING
iamp      =         ampdb(p5)*5.24e-05 ; SCALED TO A FULL SCALE OF 1
ipp6      =         p6
ipp6      =         .75 - ipp6
iatt      =         .05
irel      =         .1
          if        p3 > .15 goto longenvelope
p3        =         .15
longenvelope:
iatt      =         p3/3
isus      =         p3/3
irel      =         p3 - (iatt + isus)
ip6       =         .3
ip7       =         2.2
ishift    =         8.0 / 1200.0
ipch      =         cpsoct(p4)
ioct      =         p4
kadsr     linseg    0,iatt,1,isus,1,irel,0
kmodi     linseg    0,iatt,5,isus,3,irel,0
kmodr     linseg    ip6,p3,ip7        ; R MOVES FROM IP6 TO IP7 IN P3 SECS.
a1        =         kmodi*(kmodr - 1/kmodr)/2
a1ndx     =         abs(a1*2/20)      ; A1*2 IS ARGUMENT NORMALIZED FROM 0-1.
a2        =         kmodi*(kmodr + 1/kmodr)/2
a3        tablei    a1ndx,43,1        ; LOOK UP TABLE IS IN F43, NORMALIZED INDX.
ao1       oscili    a1,ipch,42        ; COSINE
a4        =         exp(-0.5*a3+ao1)
ao2       oscili    a2*ipch,ipch,42   ; COSINE
aoutl     oscili    iamp*kadsr*a4,ao2+cpsoct(ioct+ishift),1; FINAL OUTPUT LEFT
aoutr     oscili    iamp*kadsr*a4,ao2+cpsoct(ioct-ishift),1; FINAL OUTPUT RIGHT
          outch     1, aoutl*(1-p6)/2, 2, aoutr*(1+p6)/2
          endin

          instr     15                ; MORRILL FM TRUMPET
iduration =         p3
icar1     =         cpsoct(p4)
iamp      =         ampdb(p5)*3.516e-05 ; SCALED TO A FULL SCALE OF 1
icar2     =         1500
indx1     =         2.66
indx2     =         1.8
imod      =         icar1
iratio    =         indx2 / indx1
ivibwid   =         .007
irandev   =         .007
ifqr      =         125
ivibrate  =         7
iportdev  =         .03
kwidth    linseg    0, .6, ivibwid, iduration - .6 - .2, ivibwid, .2, 0
kv1       randi     irandev, ifqr
kv2       oscili    kwidth, ivibrate, 1
kv3       oscili    iportdev, 1 / iduration, 32
kvib      =         (1 + kv1) * (1 + kv2) * (1 + kv3)
kdynamic  linseg    0, .03, 1, iduration - .03 - .01, .9, .01, 0
amod      oscili    kdynamic * imod * indx1, imod * kvib, 1
kamp1     linseg    0, .03, 1, iduration - .03 - .15, .9, .15, 0
a1        oscili    kamp1 * iamp, amod + (icar1 * kvib), 1
kamp2     linseg    0, .03, 1, iduration - .03 - .3, .9, .3, 0
a2        oscili    kamp2 * iamp * .2, ((amod * iratio) + (icar2 * kvib)), 1
asig      =         a1 + a2
          outch     1, asig*(1-p6)/2, 2, asig*(1+p6)/2
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1                                                                    ; sine wave
f2   0  4096  10 1 .2 .08 .07                                                         ; flute-like
f3   0  4096  10 1 .4 .2 .1 .1 .05                                                    ; five partials
f4   0  512   7 0 1 0 49 .2 90 .6 40 .99 25 .9 45 .5 50 .25 50 .12 50 .06 50 .02 62 0 ; envelope for the shimmer
f32  0  512   -7 -1 150 .1 110 0 252 0                                                ; portamento
f33  0  1024  10 .3 0 0 0 .1 .1 .1 .1 .1 .1                                           ; partials for the beating oscillators
f34  0  8192  9 1 1 90                                                                ; cosine for gbuzz
f42  0  8193  11 1                                                                    ; cosine
f43  0  8192  -12 20                                                                  ; logarithm of a Bessel function
f46  0  2049  7 -1 1024 1 1024 -1                                                     ; triangle

; INSTRUMENT 1: NELSON MARIMBA
; ins  strt  dur   octave   dB  pan
i 1    0     0.75  8.08333  74  -0.3
i 1    0.36  0.75  7.5      74  -0.3
i 1    0.73  0.75  7.75     74  -0.3
i 1    1.1   0.75  8.08333  74  -0.3
i 1    1.46  1     8.16667  74  -0.3
i 1    1.83  0.25  8.08333  74  -0.3
i 1    2.01  0.25  7.91667  74  -0.3
i 1    2.19  1.6   7.75     74  -0.3
i 1    2.19  1.6   6.75     74  -0.3

; INSTRUMENT 2: PLUCKED STRING
; ins  strt  dur   octave   dB  pan
i 2    4.2   0.75  8.08333  74  0.3
i 2    4.56  0.75  7.5      74  0.3
i 2    4.93  0.75  7.75     74  0.3
i 2    5.3   0.75  8.08333  74  0.3
i 2    5.66  1     8.16667  74  0.3
i 2    6.03  0.25  8.08333  74  0.3
i 2    6.21  0.25  7.91667  74  0.3
i 2    6.39  1.6   7.75     74  0.3
i 2    6.39  1.6   6.75     74  0.3

; INSTRUMENT 3: PLUCKED STRING FILTERED
; ins  strt   dur   octave   dB  pan
i 3    8.4    0.75  8.08333  74  -0.3
i 3    8.76   0.75  7.5      74  -0.3
i 3    9.13   0.75  7.75     74  -0.3
i 3    9.5    0.75  8.08333  74  -0.3
i 3    9.86   1     8.16667  74  -0.3
i 3    10.23  0.25  8.08333  74  -0.3
i 3    10.41  0.25  7.91667  74  -0.3
i 3    10.59  1.6   7.75     74  -0.3
i 3    10.59  1.6   6.75     74  -0.3

; INSTRUMENT 4: FITCH MARIMBA
; ins  strt   dur   octave   dB  pan
i 4    12.6   0.75  8.08333  74  0.3
i 4    12.96  0.75  7.5      74  0.3
i 4    13.33  0.75  7.75     74  0.3
i 4    13.7   0.75  8.08333  74  0.3
i 4    14.06  1     8.16667  74  0.3
i 4    14.43  0.25  8.08333  74  0.3
i 4    14.61  0.25  7.91667  74  0.3
i 4    14.79  1.6   7.75     74  0.3
i 4    14.79  1.6   6.75     74  0.3

; INSTRUMENT 5: RISSET PSEUDO-FLANGER
; ins  strt   dur   octave   dB  pan
i 5    16.8   0.75  8.08333  74  -0.3
i 5    17.16  0.75  7.5      74  -0.3
i 5    17.53  0.75  7.75     74  -0.3
i 5    17.9   0.75  8.08333  74  -0.3
i 5    18.26  1     8.16667  74  -0.3
i 5    18.63  0.25  8.08333  74  -0.3
i 5    18.81  0.25  7.91667  74  -0.3
i 5    18.99  1.6   7.75     74  -0.3
i 5    18.99  1.6   6.75     74  -0.3

; INSTRUMENT 6: KELLEY HARPSICHORD
; ins  strt   dur   octave   dB  pan
i 6    21     0.75  8.08333  74  0.3
i 6    21.36  0.75  7.5      74  0.3
i 6    21.73  0.75  7.75     74  0.3
i 6    22.1   0.75  8.08333  74  0.3
i 6    22.46  1     8.16667  74  0.3
i 6    22.83  0.25  8.08333  74  0.3
i 6    23.01  0.25  7.91667  74  0.3
i 6    23.19  1.6   7.75     74  0.3
i 6    23.19  1.6   6.75     74  0.3

; INSTRUMENT 7: SCHOTTSTAEDT FM STRING
; ins  strt   dur   octave   dB  pan
i 7    25.2   0.75  8.08333  74  -0.3
i 7    25.56  0.75  7.5      74  -0.3
i 7    25.93  0.75  7.75     74  -0.3
i 7    26.3   0.75  8.08333  74  -0.3
i 7    26.66  1     8.16667  74  -0.3
i 7    27.03  0.25  8.08333  74  -0.3
i 7    27.21  0.25  7.91667  74  -0.3
i 7    27.39  1.6   7.75     74  -0.3
i 7    27.39  1.6   6.75     74  -0.3

; INSTRUMENT 8: FM VERY HIGH RATIO
; ins  strt   dur   octave   dB  pan
i 8    29.4   0.75  8.08333  74  0.3
i 8    29.76  0.75  7.5      74  0.3
i 8    30.13  0.75  7.75     74  0.3
i 8    30.5   0.75  8.08333  74  0.3
i 8    30.86  1     8.16667  74  0.3
i 8    31.23  0.25  8.08333  74  0.3
i 8    31.41  0.25  7.91667  74  0.3
i 8    31.59  1.6   7.75     74  0.3
i 8    31.59  1.6   6.75     74  0.3

; INSTRUMENT 9: GUITAR
; ins  strt   dur   octave   dB  pan
i 9    33.6   0.75  8.08333  74  -0.3
i 9    33.96  0.75  7.5      74  -0.3
i 9    34.33  0.75  7.75     74  -0.3
i 9    34.7   0.75  8.08333  74  -0.3
i 9    35.06  1     8.16667  74  -0.3
i 9    35.43  0.25  8.08333  74  -0.3
i 9    35.61  0.25  7.91667  74  -0.3
i 9    35.79  1.6   7.75     74  -0.3
i 9    35.79  1.6   6.75     74  -0.3

; INSTRUMENT 10: GUITAR HARMONICS
; ins  strt   dur   octave   dB  pan
i 10   37.8   0.75  8.08333  74  0.3
i 10   38.16  0.75  7.5      74  0.3
i 10   38.53  0.75  7.75     74  0.3
i 10   38.9   0.75  8.08333  74  0.3
i 10   39.26  1     8.16667  74  0.3
i 10   39.63  0.25  8.08333  74  0.3
i 10   39.81  0.25  7.91667  74  0.3
i 10   39.99  1.6   7.75     74  0.3
i 10   39.99  1.6   6.75     74  0.3

; INSTRUMENT 11: RISSET WAVESHAPER
; ins  strt   dur   octave   dB  pan
i 11   42     0.75  8.08333  74  -0.3
i 11   42.36  0.75  7.5      74  -0.3
i 11   42.73  0.75  7.75     74  -0.3
i 11   43.1   0.75  8.08333  74  -0.3
i 11   43.46  1     8.16667  74  -0.3
i 11   43.83  0.25  8.08333  74  -0.3
i 11   44.01  0.25  7.91667  74  -0.3
i 11   44.19  1.6   7.75     74  -0.3
i 11   44.19  1.6   6.75     74  -0.3

; INSTRUMENT 12: NELSON SHIMMER
; ins  strt   dur   octave   dB  pan
i 12   46.2   0.75  8.08333  74  0.3
i 12   46.56  0.75  7.5      74  0.3
i 12   46.93  0.75  7.75     74  0.3
i 12   47.3   0.75  8.08333  74  0.3
i 12   47.66  1     8.16667  74  0.3
i 12   48.03  0.25  8.08333  74  0.3
i 12   48.21  0.25  7.91667  74  0.3
i 12   48.39  1.6   7.75     74  0.3
i 12   48.39  1.6   6.75     74  0.3

; INSTRUMENT 13: CHOWNING SOPRANO
; ins  strt   dur   octave   dB  pan
i 13   50.4   0.75  8.08333  74  -0.3
i 13   50.76  0.75  7.5      74  -0.3
i 13   51.13  0.75  7.75     74  -0.3
i 13   51.5   0.75  8.08333  74  -0.3
i 13   51.86  1     8.16667  74  -0.3
i 13   52.23  0.25  8.08333  74  -0.3
i 13   52.41  0.25  7.91667  74  -0.3
i 13   52.59  1.6   7.75     74  -0.3
i 13   52.59  1.6   6.75     74  -0.3

; INSTRUMENT 14: KUNG FM MODULATED LEFT AND RIGHT DETUNED CHORUSING
; ins  strt   dur   octave   dB  pan
i 14   54.6   0.75  8.08333  74  0.3
i 14   54.96  0.75  7.5      74  0.3
i 14   55.33  0.75  7.75     74  0.3
i 14   55.7   0.75  8.08333  74  0.3
i 14   56.06  1     8.16667  74  0.3
i 14   56.43  0.25  8.08333  74  0.3
i 14   56.61  0.25  7.91667  74  0.3
i 14   56.79  1.6   7.75     74  0.3
i 14   56.79  1.6   6.75     74  0.3

; INSTRUMENT 15: MORRILL FM TRUMPET
; ins  strt   dur   octave   dB  pan
i 15   58.8   0.75  8.08333  74  -0.3
i 15   59.16  0.75  7.5      74  -0.3
i 15   59.53  0.75  7.75     74  -0.3
i 15   59.9   0.75  8.08333  74  -0.3
i 15   60.26  1     8.16667  74  -0.3
i 15   60.63  0.25  8.08333  74  -0.3
i 15   60.81  0.25  7.91667  74  -0.3
i 15   60.99  1.6   7.75     74  -0.3
i 15   60.99  1.6   6.75     74  -0.3
</CsScore>
</CsoundSynthesizer>
