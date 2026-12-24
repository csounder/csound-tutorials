<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-web2.csd: Webern Orchestra
; Howard Fredrics. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Howard Fredrics
; 4:02PM  2/13/1989
; mus329J

; Webern Orchestra

; Simple Gating Instrument with Chorus
; p4=amp      p5=pch1       p6=pch2       p7=risefac      p8=decfac
; p9=ofn1    p10=ofn2      p11=gatefn    p12=beathz      p13=gatehz
          instr     5, 6, 7, 8

igatehz   =         (p13 == 0 ? 1/p3 : p13)              ; DEFAULT TO ONCE PER NOTE
ihalfamp  =         p4/2
ipitch1   =         cpspch(p5)
ipitch2   =         cpspch(p6)
ibeatfreq =         p12
idetune2  =         ipitch2 + ibeatfreq

kgate     oscili    1, igatehz, p11                      ; p11 HAS GATING CONTROL Fn#
kenvlp    linen     1, p3*p7, p3, p3*p8                  ; p7,p8 ARE RISE, DECAY FACS

asig1     oscili    p4, ipitch1, p9                      ; SOUND ONE
astraight2 oscili    ihalfamp, ipitch2, p10              ; STRAIGHT SOUND TWO
adetune2  oscili    ihalfamp, idetune2, p10              ; DETUNED SOUND TWO
asig2     =         astraight2 + adetune2                ; SOUND TWO

aout1     =         asig1 * kgate
aout2     =         asig2 * (1-kgate)
aoutsig   =         (aout1 + aout2) * kenvlp             ; OUTPUT THE SUM

          outs      aoutsig, aoutsig
          endin

; Basic FM Instrument with Variable Vibrato
; p4=amp       p5=pch(fund)    p6=vibdel       p7=vibrate      p8=vibwth
; p9=rise      p10=decay       p11=max index   p12=car fac     p13=modfac
; p14=index rise  p15=index decay  p16=left channl factor p17=original p3
; p18=vibfn       p20=irisefn      p21=inrisefn
          instr     9, 10
; ; INITIALIZATION BLOCK:
kpitch    init      cpspch (p5)

itempo    =         p3/p17                               ; RATIO SECONDS/BEATS
idelay    =         p6 * itempo                          ; CONVERT BEATS TO SECS
irise     =         p9 * itempo
idecay    =         p10 * itempo
indxris   =         (p14 == 0 ? irise : p14 * itempo)
indxdec   =         (p15 == 0 ? idecay : p15 * itempo)
ivibfn    =         p18
irisefn   =         p20
inrisefn  =         (p21 == 0 ? irisefn : p21)
          if (p16 != 0) igoto panning                    ; IF A PANFAC, USE IT, ELSE
ilfac     =         .707                                 ; DEFAULT IS MONO (sqrt(.5))
irfac     =         .707
          igoto perform
panning:
ilfac     =         sqrt(p16)
irfac     =         sqrt(1-p16)
; ; PERFORMANCE BLOCK:
perform:
          if (p7 == 0 || p8 == 0) goto resume
kontrol   oscil1    idelay, 1, .2, 2                     ; VIB CONTROL
kvib      oscili    p8*kontrol, p7*kontrol, ivibfn       ; VIBRATO UNIT
kpitch    =         cpsoct(octpch(p5)+kvib)              ; VARYING FUND PITCH IN Hz
resume:
kamp      envlpx    p4, irise, p3, idecay, irisefn, 1, .01 ; irisefn FOR SHAPE OF CELLO
kindex    envlpx    p11, indxris, p3, indxdec, inrisefn, 1, .01

asig      foscili   kamp/3, kpitch, p12, p13, kindex, 1  ; p12=CARFAC,p13=MODFAC
          outs      asig*ilfac, asig*irfac
          endin
</CsInstruments>
<CsScore>
; Webern Score
; Howard Fredrics
; MUS329J
; 5:42PM  3/06/1989
; Tempo = 25 beats/min
t00 25
; Tempo = 50 beats/min
;  t00     50
; Simple Sine Function
f 1 0 512 10 1
; Ramp
f 2 0 513 7 0 512 1
; Exponential rise
; F03     0       513     5       .001    512     1
; Quarter Sine Wave in 128 locs + extended guard point
; F04     0       129     9       .25     1       0
; Quarter Cosine
; F05     0       129     9       .25     1       90
; Triangular Wave
; F06     0       512     10      1   0 .111   0  .04    0  .02    0 .012
; Sawtooth Wave
f 7 0 512 10 1 .5 .3 .25 .2 .167 .14 .125 .111
; Square Wave
f 8 0 512 10 1 0 .3 0 .2 0 .14 0 .111
; Narrow Pulse
f 9 0 512 10 1 1 1 1 .7 .5 .3 .1
; Exponential rise and decay
f 10 0 513 5 .1 128 1 384 .01
; Reverse pyramid
; F11     0       513     7       1       256     .01       256     1
; Trill Square
f 12 0 513 7 0 1 .01 1 1 254 1 1 .01 2 0
; Cello Exponential Rise for Amp
f 13 0 513 5 .001 51 1 102 .2 359 1
; Cello Exponential Rise for Index
f 14 0 513 5 .001 102 1 102 .6 308 1
; Cello Inv Exponential Rise for Amp
f 15 0 513 5 .001 51 1 308 .2 153 .05
; Bell Exponential Rise for Amp
f 16 0 513 5 .001 25 1 77 .6 210 .6 100 .7 100 .4
; Bell Exponential Rise for Amp
f 17 0 513 5 .001 25 1 77 .4 210 .4 150 .5 50 .2

; Basic FM Instrument with Variable Vibrato
;   p4=amp       p5=pch(fund)    p6=vibdel       p7=vibrate      p8=vibwth
;   p9=rise     p10=decay       p11=max index   p12=car fac     p13=mod fac
;  p14=index rise  p15=index decay  p16=left channel factor p17=original p3 p18=vibfn
; p20=irisefn p21=inrisefn
; P1     p2      p3   p4      p5   p6 p7 p8   p9  p10 p11 p12 p13 p14 p15 p16 p17  p18 p19  p20  p21

i 9 0    2.05 .549 6.03  .2 8 .083 1.9 .1  4   3 1 0   0   .8 np19 12 0   13 14
i 9 2    1.4  .763 8.00  .5 5 .005 .15 .2  1   . . .   .   .4 np19 1  pp3 2  2
i 9 3.34 .76  .549 6.11  .2 6 .02  .6  .1  3   1 1 .25 .3  .7 np19 .  .   13 14
i 9 4    1.5  .488 6.10  .5 5 .02  .4  .   .   . . .   .   .8 np19 .  .   .  .
i 9 9    3    .61  8.05  1  4 .015 1.5 1.5 5   3 1 .1  .1  .2 np19 .  .   2  14
i 9 15   .5   .366 8.09  .1 0 .    .4  .1  1   . . .45 .05 .4 np19 .  .   .  .
i 9 16.5 1    .412 9.02  .  . .    .4  .1  1.5 4 1 .   .   .3 np19 .  .   .  .
i 9 18   3    .366 10.01 1  5 .005 .08 .5  3   . . .1  2.1 .2 3    .  .   15 14
; Piano Soprano Voice
; p1 p2    p3   p4   p5   p6 p7 p8   p9  p10 p11 p12 p13 p14 p15 p16 p17  p18 p19 p20 p21
i 10 3.5   2.5  .275 7.02 .1 0  0    1.5 .5  6   1   1.4 .5  1   .2  np19 1   0   16  17
i 10 3.5   2.7  .305 6.01 .  .  .    .   .   .   .   .   .   .   .3  np19 .   pp3 .   .
i 10 .     2.9  .32  5.05 .  .  .    .   .   .   .   .   .   .   .   np19 .   .   .   .
i 10 8.66  3.33 .366 7.03 .  .  .    2   .3  9   .   .   .   .   .2  np19 .   pp3 .   .
i 10 8.66  3.5  .397 5.04 .  .  .    .   .   .   .   .   .   .   .3  np19 .   .   .   .
i 10 13.33 3.66 .275 6.11 .  2  .005 .5  .5  8   .   .   .   .   .2  np19 .   .   .   .
i 10 13.33 3.75 .29  6.06 .  .  .    .   .   .   .   .   .   .   .3
i 10 13.33 3.8  .305 6.00 .  .  .    .   .   .   .   .   .   .   .   .
i 10 13.33 3.9  .32  5.10 .  .  .    .   .   .   .   .   .   .   .   3.9  .   .   .   .
; Piano Lyric Voice
; Simple Gating Instrument with Chorus
;  p4=amp      p5=pch1       p6=pch2       p7=risefac      p8=decfac
;  p9=ofn1    p10=ofn2      p11=gatefn    p12=beathz      p13=gatehz
; p1 p2   p3  p4   p5   p6   p7  p8 p9 p10 p11 p12 p13
i 5  5.66 1.7 .488 7.06 7.06 .2  .3 8  9   10  1   .5
i 5  7.33 .7  .549 6.08 6.08 .1  .5 9  8   .   2   1.3
i 5  8    4   .58  7.07 7.07 .02 .5 8  7   .   4   .25
e
</CsScore>
</CsoundSynthesizer>
