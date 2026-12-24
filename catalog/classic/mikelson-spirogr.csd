<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mikelson-spirogr.csd: Spirographs and a Klein Bottle
; Hans Mikelson. From The Csound Catalog: Mikelson Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1  ; GLOBAL INITIALIZATION

gi2fqc    init      cpspch(p4)
gi3fqc    init      cpspch(p5)

          endin

          instr     2  ; EPICYCLOID OR SPIROGRAPH CURVE
; THIS SET OF PARAMETRIC EQUATIONS DEFINES THE PATH TRACED BY
; A POINT ON A CIRCLE OF RADIUS B ROTATING OUTSIDE A CIRCLE OF
; RADIUS A.

ifqc      init      cpspch(p5)
ifqci     init      gi2fqc
gi2fqc    init      ifqc
ia        init      p6
ib        init      p7
ihole     init      p8
iscale    init      1/(ia+2*ib)

kampenv   linseg    0, .02, p4*iscale, p3-.04, p4*iscale, .02, 0
kptchenv  linseg    ifqci, .2*p3, ifqc, .8*p3, ifqc
kvibenv   linseg    0, .5, 0, .2, 1, .2, 1
kvibr     oscil     20, 8, 1
kfqc      =         kptchenv+kvibr*kvibenv

; SINE AND COSINE
acos1     oscil     ia+ib, kfqc, 1, .25
acos2     oscil     ib*ihole, (ia-ib)/ib*kfqc, 1, .25
ax        =         acos1 + acos2

asin1     oscil     ia+ib, kfqc, 1
asin2     oscil     ib, (ia-ib)/ib*kfqc, 1
ay        =         asin1 - asin2

          outs      kampenv*ax, kampenv*ay

          endin

          instr     3  ; HYPOCYCLOID OR SPIROGRAPH CURVE
; THIS SET OF PARAMETRIC EQUATIONS DEFINES THE PATH TRACED BY
; A POINT ON A CIRCLE OF RADIUS B ROTATING INSIDE A CIRCLE OF
; RADIUS A.

ifqc      =         cpspch(p5)
ifqci     init      gi3fqc
gi3fqc    init      ifqc
ia        =         p6
ib        =         p7
ihole     =         p8
iscale    =         (ia<ib ? 1/ib : 1/ia)

kampenv   linseg    0, .1, p4*iscale, p3-.2, p4*iscale, .1, 0
kptchenv  linseg    ifqci, .2*p3, ifqc, .8*p3, ifqc
kvibenv   linseg    0, .5, 0, .2, 1, .2, 1
kvibr     oscil     20, 8, 1
kfqc      =         kptchenv+kvibr*kvibenv

; SINE AND COSINE
acos1     oscil     ia-ib, kfqc, 1, .25
acos2     oscil     ib*ihole, (ia-ib)/ib*kfqc, 1, .25
ax        =         acos1 + acos2

asin1     oscil     ia-ib, kfqc, 1
asin2     oscil     ib, (ia-ib)/ib*kfqc, 1
ay        =         asin1 - asin2

          outs      kampenv*ax, kampenv*ay

          endin

          instr     4  ; BANCHOFF KLEIN BOTTLE

ifqc      init      cpspch(p5)
iu        init      p6
iv        init      p7
irt2      init      sqrt(2)

kampenv   linseg    0, .02, p4, p3-.04, p4, .02, 0

; COSINES
acosu     oscil     1, iu*ifqc, 1, .25
acosu2    oscil     1, iu*ifqc/2, 1, .25
acosv     oscil     1, iv*ifqc, 1, .25

; SINES
asinu     oscil     1, iu*ifqc, 1
asinu2    oscil     1, iu*ifqc/2, 1
asinv     oscil     1, iv*ifqc, 1

; COMPUTE X AND Y
ax        =         acosu*(acosu2*(irt2+acosv)+asinu2*asinv*acosv)
ay        =         asinu*(acosu2*(irt2+acosv)+asinu2*asinv*acosv)

; LOW FREQUENCY ROTATION IN SPHERICAL COORDINATES Z, PHI, THETA.
klfsinth  oscil     1, 4, 1
klfsinph  oscil     1, 1, 1
klfcosth  oscil     1, 4, 1, .25
klfcosph  oscil     1, 1, 1, .25

aox       =         -ax*klfsinth+ay*klfcosth
aoy       =         -ax*klfsinth*klfcosph-ay*klfsinth*klfcosph+klfsinph

          outs      kampenv*aox, kampenv*aoy

          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1

t 0 400

; Instrument 1 initializes pitches for use in portamento instruments.
;   Start Dur Pitch2 Pitch3
i 1 0     1   7.09   10.00

; EPICYCLOID
;   Start Dur Amp  Frqc A   B   Hole
i 2 0     6   .11  8.00 10  2   1
i 2 4     4   .    7.11 5.6 .4  .8
i 2 +     4   .    8.05 2   8.5 .7
i 2 .     2   .    8.02 4   5   .6
i 2 .     2   .    8.02 5   .5  1.2
i 2 0     2   .33  7.09 5.6 .4  1.8
i 2 0     2   .33  7.09 4   5   .6
i 4 0     16  .137 7.00 4   5

; HYPOCYCLOID
;   Start Dur Amp Frqc A   B   Hole
i 3 16    6   .11 8.00 10  2   1
i 3 20    4   .   7.11 5.6 .4  .8
i 3 +     4   .   8.05 2   8.5 .7
i 3 .     2   .   8.02 4   5   .6
i 3 .     2   .   8.02 5   .5  1.2
; KLEIN BOTTLE
;   Start Dur Amp   Frqc U   V
i 4 32    6   .0824 6.00 3   2
i 4 36    4   .     5.11 5.6 .4
i 4 +     4   .     6.05 2   8.5
i 4 .     2   .     6.02 4   5
i 4 .     2   .     6.02 5   .5
</CsScore>
</CsoundSynthesizer>
