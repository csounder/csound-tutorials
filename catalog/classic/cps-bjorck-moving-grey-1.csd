<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-bjorck-moving-grey-1.csd: Moving Grey, Part I
; Andreas Björck. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Moving Grey Part I
; Composed by Andreas Bjorck
; for Dr. Boulanger's Csound class, Berklee College of Music, Fall 2000
; A sound landscape/space inspired by Kim Cascone's blueCube, based
; on modified versions of his instruments from that piece.

; sr        =         44100
; kr        =         44100
; ksmps     =         1

garvbsig  init      0

gasig     init      0

gacomb    init      0

; INSTRUMENT 1 - FM instrument

          instr     1
ifreq     =         p4
iamp      =         ampdb(p5)
iatt      =         p6*p3
; idec     =         ampdb(p7)
irel      =         p8*p3
isus      =         p3-(iatt+irel)

indxa     =         p9*p3
indxmax   =         p10
indxr     =         p11*p3
indxend   =         p12

imoda     =         p13*p3
imodl     =         p14
imodr     =         p15*p3
imodend   =         p17
imodst    =         p16
imods     =         p3-(imoda+imodr)

ipan1     =         p18
ipantime  =         p19
ipan2     =         p20

irvbsnd   =         p21
idlysnd   =         p22

kamp      linseg    0, iatt, iamp, isus, iamp, irel, 0 ; amplitude envelope
kndx      linseg    0, indxa, indxmax, indxr, indxend ; envelope controlling mod index
kmod      expseg    imodst, imoda, imodl, imods, imodl, imodr, imodend ; envelope controling mod frequency

afm1      foscil    kamp, ifreq, 1, kmod, kndx, 11
afm2      foscil    kamp, ifreq*1.003, 1.003, kmod*.003, kndx, 11
afm3      foscil    kamp, ifreq*1.002, 1.002, kmod*1.002, kndx, 11 ; 7 Detuned FM oscils
afm4      foscil    kamp, ifreq*.997, .997, kmod*.997, kndx, 11
afm5      foscil    kamp, ifreq*.998, .998, kmod*.998, kndx, 11
afm6      foscil    kamp, ifreq*.999, .999, kmod*.999, kndx, 11
afm7      foscil    kamp, ifreq*1.001, 1.001, kmod*1.001, kndx, 11

kpan      linseg    ipan1, ipantime, ipan2         ; pan envelope

krtl      =         sqrt(2)/2*cos(kpan)+sin(kpan)  ; constant power panning
krtr      =         sqrt(2)/2*cos(kpan)-sin(kpan)  ; from C.Roads "CM Tutorial"

afm       =         (afm1+afm2+afm3+afm4+afm5+afm6+afm7)*.5

al        =         afm*krtl
ar        =         afm*krtr

          outs      (al/5650)*0.339, (ar/5650)*0.339

garvbsig  =         garvbsig+(afm*irvbsnd)

gasig     =         gasig+(afm*idlysnd)

          endin

; INSTRUMENT 2  -  Drop/Clicking instrument
; based on an instrument by Kim Cascone

          instr     2

ifrq1     =         p4                             ; start frq of filter sweep
ifrq2     =         p5                             ; end frq of filter sweep

krnd      randi     1.02, .242                     ; generates a random frequency for the filter and adsr
; krnd   poisson 1.42      ;poisson noise generator instead of randi
aclk      =         p3*krnd                        ; freq of filter and adsr env

apls      oscil     7000, aclk, 3                  ; generates pulse with inharmonic env from f3
abp       butterbp  apls, 5000, 1100               ; filters pulse
abp       =         abp*3                          ; boosts output from filter
anoise    oscil     abp, aclk, 8                   ; gives filtered signal same waveshape as pulse
kswp      expon     ifrq1, p3*.9, ifrq2            ; controls filter sweep

afilt     reson     anoise, kswp, 20               ; filter sweep

afilt2    oscil     afilt, 1/p3, 10                ; amp-modulates output from filter
kpan      randi     1, .5                          ; random panning
; kpan      linseg    0,p3*.5,1, p3*.3, .5    ;pan
afilt2    =         afilt2*.03                     ; scales final filter output

krtl      =         sqrt(2)/2*cos(kpan)+sin(kpan)  ; constant power panning
krtr      =         sqrt(2)/2*cos(kpan)-sin(kpan)  ; from C.Roads "CM Tutorial"

al        =         afilt2*krtl
ar        =         afilt2*krtr

          outs      (al/5650)*0.339, (ar/5650)*0.339

garvbsig  =         garvbsig+(afilt2*.15)

gacomb    =         gacomb+(afilt2*.9)

          endin

; INSTRUMENT 3  -  S&H instrument
; based on an instrument by Kim Cascone

          instr     3
krtenv    expseg    p5, p3/2, p6, p3/2, p9         ; envelope changing the frq of randh and clk osc
krt       =         krtenv                         ; THIS IS THE FRQ OF THE RANDH OUTPUT & CLK OSC
isd       =         p4                             ; p4 HOLDS THE VALUE OF THE SEED OF RANDH UG
krnenv    line      p7, p3, p8                     ; pitch env
krn       randh     krnenv, krt, isd               ; NOISE INPUT TO S&H
kclk      oscil     80, krt, 14                    ; KCLK CLOCKS THE S&H -- f14 IS A DUTY CYCLE WAVE
ksh       samphold  krn, kclk                      ; S&H
a2        oscil     300, ksh, 11                   ; SINE OSC CONTROLLED BY S&H;;;amp=600
a3        oscil     a2, 1/p3, 10                   ; f10=ADSR -- a3 IS THE OUTPUT
; kpan     oscil     1,.04,17     ;lfo pan
kpan      linseg    1, p3*.33, 0, p3*.66, -1       ; envelope pan

kenv      linen     .3, p3/3, p3, p3/4             ; amp env controlling output

krtl      =         sqrt(2)/2*cos(kpan)+sin(kpan)  ; constant power panning
krtr      =         sqrt(2)/2*cos(kpan)-sin(kpan)  ; from C.Roads "CM Tutorial"

a3        =         a3*kenv

al        =         a3*krtl
ar        =         a3*krtr

          outs      (al/5650)*0.339, (ar/5650)*0.339

garvbsig  =         garvbsig+(a3*.08)
gacomb    =         gacomb+(a3*.9)
          endin

; INSTRUMENT 4  -  noise instrument
; based on an instrument by Kim Cascone

          instr     4

kfreq     =         p5

kramp     linseg    0, p3*.7, p4, p3*.3, 0         ; amp of randi
kenv1     linen     p4, 5, p3, 5                   ; freq of randi
anoise    randi     kramp, kenv1                   ; noise generator
aosc      oscil     anoise, kfreq, 11              ; anoise fed into aosc
kpan      oscil     1, .5, 1                       ; pan lfo
kcf       line      p7, p3, p8
kbw       line      p8, p3, p7
aosc2     reson     aosc, p5, 96, 2                ; bandpass filter

aosc      =         aosc2*.8                       ; scales output

krtl      =         sqrt(2)/2*cos(kpan)+sin(kpan)  ; constant power panning
krtr      =         sqrt(2)/2*cos(kpan)-sin(kpan)  ; from C.Roads "CM Tutorial"

al        =         aosc*krtl
ar        =         aosc*krtr

          outs      (al/5650)*0.339, (ar/5650)*0.339

garvbsig  =         garvbsig+(aosc*.033)

          endin

; GLOBAL REVERB

          instr     99

a1        reverb2   garvbsig, p4, p5
          outs      (a1/5650)*0.339, (a1/5650)*0.339

garvbsig  =         0

          endin

; GLOBAL DELAY

          instr     98

a1        delay     gasig, p4                      ; DELAY=1.25
a2        delay     gasig, p4*2                    ; DELAY=2.50
          outs      (a1/5650)*0.339, (a2/5650)*0.339

gasig     =         0

          endin

; GLOBAL COMBDELAY

          instr     97

ar1       comb      gacomb, p4, p5
ar2       comb      gacomb, p4, p5/4
al1       comb      gacomb, p4, p5*.66
al2       comb      gacomb, p4, p5/2

a1        =         ar1+(ar2*.5)
a2        =         (al1*.2)+(al2*.8)
          outs      (a1/5650)*0.339, (a2/5650)*0.339

gacomb    =         0

          endin
</CsInstruments>
<CsScore>
; Moving Grey Part I
; Composed by Andreas Bjorck
; for Dr. Boulanger's Csound class, Berklee College of Music, Fall 2000
; A sound landscape/space inspired by Kim Cascone's blueCube, based
; on modified versions of his instruments from that piece.

f 1 0 2048 9 1 1 0  ; sine lo-res
f 2 0 512 5 4096 512 1  ; exp env
f 3 0 512 9 10 1 0 16 1.5 0 22 2 0 23 1.5 0  ; inharm wave
f 4 0 512 9 1 1 0  ; sine
f 8 0 512 5 256 512 1  ; exp env
f 9 0 512 5 1 512 1  ; constant value of 1
f 10 0 512 7 0 50 1 50 .5 300 .5 112 0  ; ADSR
f 11 0 16384 10 1  ; SINE WAVE hi-res
f 13 0 1024 7 0 256 1 256 0 256 -1 256 0  ; triangle
f 14 0 512 7 1 17 1 0 0 495  ; pulse for S&H clk osc
f 15 0 512 7 0 512 1 0  ; ramp up;;;left=>right
f 16 0 512 7 1 512 0 0  ; ramp down;;;right=>left
f 17 0 1024 7 .5 256 1 256 .5 256 0 256 .5  ; triangle with offset
f 18 0 512 5 1 512 256  ; reverse exp env
f 20 0 1024 10 1 0 0 0 .7 .7 .7 .7 .7 .7  ; approaching square

t 0 56

; reverb
; p1  p2   p3   p4   p5
; instr strt dur rvbtime hfdif
i 99    0    200  16      .3

; delay line
; p1  p2   p3   p4
; instr strt dur dltime
i 98    0    200  .708

; comb delay line
; p1         p2   p3   p4 p5
; instr strt dur dltime loopt
i 97    0    200  5      1

; FM instr
; inst strt  dur  freq  amp   att dec  rel      ndxa ndxl ndxr ndxrl    moda modl modr  modst  modend pan1 pantime pan2 rvbsnd dlysnd
;   1    2    3     4    5     6   7   8         9    10   11   12      13  14    15    16     17  18  19  20   21  22

i 1 0  60 50   60 .05 90 .08 .3 1.42 .3 1.33 .2 1.2  .5 1    .42  -1 10 0  0   0
i 1 0  55 100  60 .05 90 .08 .3 1.42 .3 1.33 .2 1.2  .5 1    .42  1  10 0  0   0
i 1 13 16 768  33 .05 90 .1  .3 12   .3 19   .2 9    .5 2.87 70   -1 16 1  .05 .5
i 1 30 18 1024 44 .06 90 .1  .3 42   .3 72   .2 .013 .5 12   .042 1  18 -1 .06 .3

i 1 80   .08 880 55 .05 90 .08 .3 1 .3 1 .1 1 1 1 1 -1  10 -1  .1 .40
i 1 80.5 .   840 <  .05 90 .08 .3 1 .3 1 .1 1 1 1 1 -.7 10 -.7 .1 .40
i 1 81   .   800 <  .05 90 .1  .3 1 .3 1 .1 1 1 1 1 -.4 16 -.4 .1 .5
i 1 81.5 .   760 <  .05 90 .1  .3 1 .3 1 .1 1 1 1 1 -.1 18 -.1 .1 .3
i 1 82   .   720 <  .05 90 .08 .3 1 .3 1 .1 1 1 1 1 .4  10 .4  .1 .40
i 1 82.5 .   800 <  .05 90 .08 .3 1 .3 1 .1 1 1 1 1 .7  10 .7  .1 .40
i 1 83   .   820 <  .05 90 .1  .3 1 .3 1 .1 1 1 1 1 .4  16 .4  .1 .5
i 1 83.5 .   880 40 .0  90 .1  .3 1 .3 1 .1 1 1 1 1 0   18 0   .1 .3

; clicking instr
; p1       p2 p3   p4        p5
; instr strt dur frq1  frq2
i 2     54   12  2500  2000
i 2     64   14  400   7000
i 2     76   8   4000  200
i 2     91   3   120   140
i 2     98   5   10000 5000
i 2     101  4   2000  1400
i 2     105  3   200   80
i 2     115  25  9000  100

; S&H instr
; P1  p2   p3     p4     p5    p6   p7      p8 p9
; i strt dur iseed  clk clk2 rnamp1 rnamp2 clk3
i 3 90   20  .00067 12  2    7000   2000   24  ; clk2 was 20

; Noise instr
; p1     p2   p3   p4      p5
; instr strt dur envamp kfreq
i 4     50   23  300    200
i 4     77   16  250    440
i 4     86   14  280    820
i 4     94   3   280    1200
i 4     97   7   260    1000
i 4     105  40  300    80

e
</CsScore>
</CsoundSynthesizer>
