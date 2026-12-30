<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-bjorck-moving-grey-2.csd: Moving Grey, Part II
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

; INSTRUMENT 2  - clicking instrument
; based on an instrument by Kim Cascone

          instr     2

ifrq1     =         p4                             ; start frq of filter sweep
ifrq2     =         p5                             ; end frq of filter sweep

krnd      randi     81, .2                         ; generates a random frequency for the filter and adsr
; krnd   poisson 1.42      ;poisson noise generator instead of randi
aclk      =         p3*krnd                        ; freq of filter and adsr env

apls      oscil     7000, aclk, 3                  ; generates pulse with inharmonic env from f3
abp       butterbp  apls, 5000, 1100               ; filters pulse
abp       =         abp*3                          ; boosts output from filter
anoise    oscil     abp, aclk, 8                   ; gives filtered signal same waveshape as pulse
kswp      expon     ifrq1, p3*.9, ifrq2            ; controls filter sweep

afilt     reson     anoise, kswp, 20               ; filter sweep

afilt2    oscil     afilt, 1/p3, 10                ; amp-modulates output from filter
; kpan    randi  1, .5
kpan      linseg    0, p3*.5, 1, p3*.3, .5         ; pan envelope
afilt2    =         afilt2*.03                     ; scales final filter output

krtl      =         sqrt(2)/2*cos(kpan)+sin(kpan)  ; constant power panning
krtr      =         sqrt(2)/2*cos(kpan)-sin(kpan)  ; from C.Roads "CM Tutorial"

al        =         afilt2*krtl
ar        =         afilt2*krtr

          outs      al/32768, ar/32768

garvbsig  =         garvbsig+(afilt2*.2)

gacomb    =         gacomb+(afilt2*.9)

          endin

; INSTRUMENT 4 --- noise instrument
; modified kim cascone instr

          instr     4

kfreq     =         p5
kpanrt    =         p6
kramp     linseg    0, p3*.5, p4, p3*.5, 0         ; amp of randi
kenv1     linen     p4, p3/.1, p3, p3/.1           ; freq of randi
anoise    randi     kramp, kenv1                   ; noise generator
kpan      oscil     1, kpanrt, 11                  ; lfo pan
aosc      oscil     anoise, kfreq+(kpan*5), 11     ; anoise fed into aosc
aosc2     reson     aosc, p5, 96, 2                ; bandpass filter
aosc      =         aosc2*1                        ; scales output

krtl      =         sqrt(2)/2*cos(kpan)+sin(kpan)  ; constant power panning
krtr      =         sqrt(2)/2*cos(kpan)-sin(kpan)  ; from C.Roads "CM Tutorial" pp460

al        =         aosc*krtl
ar        =         aosc*krtr

          outs      al/32768, ar/32768

garvbsig  =         garvbsig+(aosc*.1)

          endin

; GLOBAL REVERB

          instr     99

a1        reverb2   garvbsig, p4, p5
          outs      a1/32768, a1/32768

garvbsig  =         0

          endin

; GLOBAL COMBDELAY

          instr     97

ar1       comb      gacomb, p4, p5
ar2       comb      gacomb, p4, p5/4
al1       comb      gacomb, p4, p5*.66
al2       comb      gacomb, p4, p5/2

a1        =         ar1+(ar2*.5)
a2        =         (al1*.2)+(al2*.8)
          outs      a1/32768, a2/32768

gacomb    =         0

          endin
</CsInstruments>
<CsScore>
; Moving Grey Part I
; Composed by Andreas Bjorck
; for Dr. Boulanger's Csound class, Berklee College of Music, Fall 2000
; A sound landscape/space inspired by Kim Cascone's blueCube, based
; on modified versions of his instruments from that piece.

f 3 0 512 9 10 1 0 16 1.5 0 22 2 0 23 1.5 0  ; inharm wave
f 8 0 512 5 256 512 1  ; exp env
f 10 0 512 7 0 50 1 50 .5 300 .5 112 0  ; adsr
f 11 0 16384 10 1  ; sine wave

t 0 56

; reverb
; p1  p2   p3   p4   p5
; instr strt dur rvbtime hfdif
i 99    0    220  18      .3

; comb delay line
; p1         p2   p3   p4 p5
; instr strt dur dltime loopt
i 97    0    220  6      1

; clicking instr
; p1       p2 p3   p4        p5
; instr strt dur frq1 frq2
i 2     40   1   100  40
i 2     47   1   200  60
i 2     54   2   300  40
i 2     63   1   2000 6088
; i2 60  2  6000 2088
i 2  69  10 2000 400
i 2  84  16 40   400
i 2  104 16 1400 800

i 2 125 3   1400 7342
i 2 133 1.2 180  40
i 2 142 1   160  40
i 2 149 0.8 80   20

; Noise instr
; p1     p2   p3   p4      p5  p6
; instr strt dur envamp kfreq panrate
i 4     0    44  400    110   .5
i 4     1    45  300    340   .4
i 4     2    46  240    400   .6

i 4 10 3 100 932  .3
i 4 13 4 200 800  .41
i 4 17 5 250 1140 .9

i 4 27 2 60  930  .7
i 4 29 4 80  800  .41
i 4 33 4 100 1130 1

i 4 57 30 120 270 .7
i 4 60 30 80  932 .3
i 4 63 30 200 110 .41
i 4 65 30 200 340 .21
i 4 67 30 300 600 .56
i 4 70 30 100 500 .33

i 4 92  90 120 40   .01
i 4 94  3  80  932  .3
i 4 97  4  60  800  .41
i 4 101 2  100 1140 .21

i 4 119 91 120 360 .3
i 4 122 80 100 60  .01

i 4 161 3 100 932  .3
i 4 164 4 140 800  .41
i 4 168 5 200 1140 .91

i 4 180 4  80  932  .3
i 4 180 4  40  466  .2
i 4 184 5  100 800  .41
i 4 184 5  50  400  .31
i 4 189 6  130 1140 .91
i 4 189 6  65  570  .81
i 4 196 16 100 932  .1
i 4 198 14 50  466  .05
e
</CsScore>
</CsoundSynthesizer>
