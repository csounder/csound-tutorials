<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-finaltoot25a.csd: Piece for Four Toots
; Haddad. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     22
irvbgain  =         p11
istart    =         .9                     ; VIB.START
isus      =         istart+.9              ; VIB.SUS
irel      =         .7                     ; VIB.REL
iattack   =         .5
iseed     =         p8                     ; ISEED=EMPH.
iamp      =         ampdb(p4)              ; P4=AMP IN DB
kdirect   =         p5                     ; P5=PITCH
imeth     =         p6                     ; P6=METHOD BEING USED
ilforate  =         p7                     ; P7=LFO RATE,RANDOM RATE
itab      =         2
itablesize =         8
ibalance  =         p10

          if (ibalance==1) kgoto lefttoright
          if (ibalance== 0) kgoto righttoleft
          if (ibalance==.5) kgoto center

lefttoright:
k4        linseg    ibalance, p3*.333, 0, p3*.333, 1, p3*.333, .5
          kgoto contin
righttoleft:
k4        linseg    ibalance, p3*.333, 1, p3*.333, 0, p3*.333, .5
          kgoto contin
center:
k4        linseg    ibalance, p3*.333, 0, p3*.333, 1, p3*.333, .5
          kgoto contin

contin:
kindex    phasor    ilforate
kpitch    table     kindex * itablesize, itab

k2        linseg    0, istart, isus, irel, p4
k1        oscili    k2, p9, 1              ; P9=VIB RATE
kamp      linseg    0, p3*.1, iamp, p3*.9, 0 ; AMP ENV.
asig      oscili    kamp, cpspch(kpitch)+k1, 1 ; AUDIO OSC
          outs      ((asig + iattack)*k4)/32768, ((asig+iattack)*(1-k4))/32768
garvbsig  =         (asig+iattack)*irvbgain
          endin

          instr     20
irvbgain  =         p10
ifunc     =         p8                     ; P8=WAVEFORM
ibalance  =         p9                     ; PANNING= 1=LEFT .5=MID 0=RIGHT
iamp      =         ampdb(p4)              ; P4=AMP IN DB
inote     =         cpspch(p5)             ; P5=FREQ.
iscale    =         iamp*.345
          if (ibalance==1) kgoto lefttoright
          if (ibalance== 0) kgoto righttoleft
          if (ibalance==.5) kgoto center

lefttoright:
k4        linseg    ibalance, p3*.333, 0, p3*.333, 1, p3*.333, .5
          kgoto contin
righttoleft:
k4        linseg    ibalance, p3*.333, 1, p3*.333, 0, p3*.333, .5
          kgoto contin
center:
k4        linseg    ibalance, p3*.333, 0, p3*.333, 1, p3*.333, .5
          kgoto contin

contin:
k1        linen     iscale, p6, p3, p7     ; P6=ATTACK TIME
a3        oscili    k1, inote*.996, ifunc  ; P7=RELEASE TIME
a2        oscili    k1, inote*1.004, ifunc
a1        oscili    k1, inote, ifunc
a1        =         a1+a2+a3
          outs      (a1*k4)/32768, (a1*(1-k4))/32768
garvbsig  =         a1*irvbgain
          endin

          instr     21
irvbgain  =         p10
ibalance  =         p9
ifunc     =         p8                     ; P8=WAVETABLE
iparm1    =         .7                     ; PLUCK STRECHED
iamp      =         ampdb(p4)              ; P4=AMP IN DB
inote     =         cpspch(p5)
iattack   =         p6                     ; P5=FREQ.
iscale    =         iamp*.333              ; SCALE AMP AT INIT.
istart    =         iattack*.333           ; VIB. START
isus      =         istart*.555            ; VIB.SUS
irel      =         .07
          if (ibalance==1) kgoto lefttoright
          if (ibalance== 0) kgoto righttoleft
          if (ibalance==.5) kgoto center

lefttoright:
k4        linseg    ibalance, p3*.333, 0, p3*.333, 1, p3*.333, .5
          kgoto contin
righttoleft:
k4        linseg    ibalance, p3*.333, 1, p3*.333, 0, p3*.333, .5
          kgoto contin
center:
k4        linseg    ibalance, p3*.333, 0, p3*.333, 1, p3*.333, .5
          kgoto contin
contin:                                    ; vib.rel
asig1     pluck     ampdb(p4), p5, p5, 0, 2, 1
k3        linseg    0, istart, isus, irel, p4 ; P6=ATTACK FOR NOTE
k2        oscil     k3, p7, ifunc          ; P7=VIB RATE
k1        linen     iscale, p6, p3, p9
a2        oscili    k1, inote*1.004+k2, ifunc
a1        oscili    k1, inote+k2, ifunc
a1        =         a1 + a2
          outs      ((a1 + (asig1*.5))*k4)/32768, ((a1+(asig1*.5))*(1-k4))/32768
garvbsig  =         (a1+(asig1*.5))*irvbgain
          endin

          instr     23
irvbgain  =         p13
iamp      =         ampdb(p4)              ; P4=AMP IN DB
inote     =         cpspch(p5)             ; P5=FREQ.
inote2    =         cpspch(p9)             ; PEND REL. NOTE
ifunc     =         p10                    ; P10=WAVETABLE
ifunc2    =         p11                    ; P11=CROSSFADE TABLE
ifad      =         p3-(p12*p3)            ; P12=FADE TIME
ifad2     =         p3-ifad
iattack   =         p6
irel      =         p7
iscale    =         iamp*.333              ; SCALES AMP AT INIT.
ibalance  =         p8                     ; P8=PANNING 0=RIGHT.5=CEN.1=LEFT
          if (ibalance==1) kgoto lefttoright
          if (ibalance== 0) kgoto righttoleft
          if (ibalance==.5) kgoto center

lefttoright:
k4        linseg    ibalance, p3*.333, 0, p3*.333, 1, p3*.333, .5
          kgoto contin
righttoleft:
k4        linseg    ibalance, p3*.333, 1, p3*.333, 0, p3*.333, .5
          kgoto contin
center:
k4        linseg    ibalance, p3*.333, 0, p3*.333, 1, p3*.333, .5
          kgoto contin
contin:
k2        linen     iscale, p6, p3, p7
k1        line      p5, p3, p9
a2        oscili    k2, inote+k1, ifunc2
a1        oscili    k2, inote+k1, ifunc
kfade     linseg    1, ifad, 0, ifad2, 1
afunc1    =         kfade*a1
afunc2    =         (1-kfade)*a2
          outs      ((afunc1+afunc2)*k4)/32768, ((afunc1+afunc2)*(1-k4))/32768
garvbsig  =         (afunc1+afunc2)*irvbgain
          endin

          instr     77
garvbsig  init      0
idur      =         p3
irvbtime  =         p4
asig      reverb    garvbsig, irvbtime
          outs      asig/32768, asig/32768
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1  ; SINE
f 2 0 8 -2 8.03 8.05 8.07 8.08 8.10 9.00 9.02 9.03
f 3 0 1024 10 1 1 .25 .3 .125 1  ; SAW
f 4 1 1024 10 1 0 1 0 0 1 0 1  ; SQUARE
; ins strt dur  rvbtime
i 77  0    18.3 1.4
t 0 67 5 99 7 60
; METHOD 2- LFO INDEX OF TABLES
; ins start dur amp index method lfort. rndseed vib.rt. ibalance rvbgain
i 22  0     3   77  0     2      5      0       0       1        .2
i 22  2.4   2   73  3     2      3      .       .
i 22  3.9   3   77  2     2      10     .       .
i 22  6.4   2   69  0     2      7      .       .
i 22  11    2   77  2     2      8      0       .

; ins start dur amp freq. atck rel. func balance rvbgain
i 20  1.5   2   65  8.03  .5   .7   4    1       .2
i 20  3.9   2   76  7.10  .2   .5   3    0       .
i 20  5.4   2   77  7.10  .5   .2   1    .5      .
i 20  6.3   3   79  8.03  .3   .5   3    1       .
i 20  7     3   75  8.04  .2   .4   1    0       .
i 20  8.5   2   78  8.05  .3   .3   4    .5      .
i 20  10    3   76  7.11  .2   .4   3    .5      .
i 20  11    2   79  8.00  .2   .7   4    1       .

; ins  start  dur  amp  freq.  atck.  vib rt.  func  bal.       rvbtime
i 21 2.75 3 77 7.05 .3 7  3 1  .2
i 21 4.5  2 80 7.07 .2 7  1 0  .
i 21 5.8  3 75 7.09 .4 6  4 .5 .
i 21 6    3 77 7.11 .3 8  1 1  .
i 21 8    3 77 7.10 .4 9  4 0  .
i 21 9.5  2 78 8.03 .5 8  3 .5 .
i 21 11   2 79 8.00 .2 .7 4 1  .

; ins  start  dur  amp  freq.  atck.  rel.  bal.  inote2  ifunc  ifunc2  xfade x     rvbtime
i 23 3    2 77 9.00 .3 .7 1  8.11 1 4 .3 .2
i 23 6.4  2 79 8.04 .3 .5 .5 8.10 4 3 .7 .
i 23 8.3  3 80 8.00 .4 .2 1  8.04 1 4 .7 .
i 23 11   2 77 8.00 .4 .6 .5 9.00 4 3 .7 .
i 23 12.9 4 79 7.00 .3 .8 1  7.01 3 4 .9 .

e
</CsScore>
</CsoundSynthesizer>
