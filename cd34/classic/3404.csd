<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3404.csd: Prelude
; John ffitch. From The Csound Book, CD-ROM chapter 34. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gasnd     init      0

          instr     4, 5              ; THE DRUM
; THE ONLY DIFFERENCE BETWEEN THE TWO DRUMS HERE IS THE BASE FREQUENCY
          if        p1==5 igoto high
i2        =         cpspch(p8)
          igoto     common
high:
i2        =         cpspch(20)
common:
i1        =         1/p3              ; ONCE PER DURATION - FOR ENVELOPES
i3        =         (p4+p5)           ; THESE THREE ASSIGNMENTS BALANCE THE THREE
i4        =         (p4+p5)/3         ; BRANCHES OF THE DRUM INSTRUMENT
i5        =         (p4+p5)/2.1
; BRANCH 1 - NOISE
a1        oscili    i3,i1,2           ; GENERATE STEEP EXPONENTIAL ENVELOPE
a1        randi     a1,p6/2           ; GENERATE BAND OF NOISE WITH FREQ. GIVEN BY THE SCORE
a1        oscili    a1,500,4          ; USE NOISE BAND FOR AMP INPUT - RING MOD.
; BRANCH 2 - INHARM
a2        oscili    i4,i1,2           ; STEEP ENVELOPE WITH LOWER AMPLITUDE THAN A1
a2        oscili    a2,i2*.1,3        ; GENERATE INHARMONIC PARTIALS - 1,1.6,2.2,2.3
; BRANCH 3 - FUND
a3        oscili    i5,i1,1           ; DECAY OF F1 IS LESS STEEP THAN F2
a3        oscili    a3,i2,4           ; GENERATES FUNDAMENTAL TONE
; GLOBAL ENVELOPE TO PREVENT CLICKING
a4        linseg    1,p3-.05,1,.05,0,.01,0
a5        =         a4*(a1+a2+a3)
a6        =         a5*p7
a7        =         a5*(1-p7)
          outch     1, a6, 2, a7
; DELAY THESE SIGNALS TO PROVIDE A LITTLE OF THE EFFECT
a8        delay1    a7*p7
a9        delay1    a7*(1-p7)
          outch     1, a8, 2, a9
gasnd     =         gasnd + a5 * 0.25
          endin

          instr     10                ; MARIMBA
; SIMPLE MARIMBA
i5        =         p5+800/32768*1.2
i1        =         cpsoct(p4)
i2        =         log(i1)/10.0 - p6
k1        expseg    .0001,.03,i5,p3-.03,.001 ; ENV
k25       linseg    1,.03,1,p3-.03,3
k1        =         k25*k1
k10       linseg    2.25,.03,3,p3-.03,2 ; POWER TO PARTIALS
a1        gbuzz     k1,i1,k10,0,35,4
a2        reson     a1,500,50,1       ; FILT
a3        reson     a2,1500,100,1     ; FILT
a4        reson     a3,2500,150,1     ; FILT
a5        reson     a4,3500,150,1     ; FILT
a6        balance   a5,a1
i6        =         p6
ga7       =         a6*i2
ga8       =         a6*(1-i2)
          outch     1, ga7, 2, ga8
gasnd     =         gasnd + a6 * 0.1
          endin

          instr     99                ; REVERB
asig      reverb    gasnd, p4
          outch     1, asig, 2, asig
gasnd     =         0
          endin
</CsInstruments>
<CsScore>
f1   0  1024  5 1 1024 .004                     ; DECAY
f2   0  1024  5 1 1024 .00012                   ; STEEPER DECAY
f3   0  1024  9 10 1 0 16 1.5 0 22 2 0 23 1.5 0 ; INHARMONIC PARTIALS 10, 16, 22, 23
f4   0  1024  9 1 1 0                           ; SINE

; ins  strt  dur   amp       accent  noise  pan        pitch
i 4    0.08  0.8   0.007324  0.3955  770    1          6
i 4    0.08  0.8   0.007324  0       1010   1          6
; ins  strt  dur   time
i 99   0.08  4.96  1
; ins  strt  dur   amp       accent  noise  pan        pitch
i 4    0.32  0.8   0.009048  0       674    0.941176   6.23529
i 4    0.32  0.8   0.009048  0.1831  1028   0.941176   6.23529
i 4    0.56  0.8   0.01077   0       592    0.882353   6.47059
i 4    0.56  0.8   0.01077   0       903    0.882353   6.47059
i 4    0.88  0.8   0.01307   0.249   853    0.803922   6.78431
; ins  strt  dur   pitch  accent  bias
i 10   0.88  1.2   7.7    0.3955  0.2
i 10   0.88  1.2   10.1   0       0.2
; ins  strt  dur   amp       accent  noise  pan        pitch
i 4    0.96  0.8   0.01364   0       1009   0.784314   6.86275
i 4    1.12  0.8   0.01479   0       701    0.745098   7.01961
; ins  strt  dur   pitch  accent  bias
i 10   1.12  1.2   6.74   0       0.188235
i 10   1.12  1.2   10.28  0.1831  0.188235
; ins  strt  dur   amp       accent  noise  pan        pitch
i 4    1.2   0.8   0.01537   0       1054   0.72549    7.09804
i 4    1.36  0.8   0.01652   0.1831  519    0.686275   7.2549
; ins  strt  dur   pitch  accent  bias
i 10   1.36  1.2   5.92   0       0.176471
i 10   1.36  1.2   9.03   0       0.176471
; ins  strt  dur   amp       accent  noise  pan        pitch
i 4    1.44  0.8   0.01709   0       727    0.666667   7.33333
i 4    1.6   0.8   0.01824   0.3955  924    0.627451   7.4902
i 4    1.68  0.8   0.01881   0       859    0.607843   7.56863
; ins  strt  dur   pitch  accent  bias
i 10   1.68  1.2   8.53   0.249   0.160784
; ins  strt  dur   amp       accent  noise  pan        pitch
i 4    1.76  0.8   0.01939   0       1010   0.588235   7.64706
; ins  strt  dur   pitch  accent  bias
i 10   1.76  1.2   10.09  0       0.156863
i 10   1.92  1.2   7.01   0       0.14902
; ins  strt  dur   amp       accent  noise  pan        pitch
i 4    2     0.8   0.02111   0.1831  699    0.529412   7.88235
i 4    2     0.8   0.02111   0       1053   0.529412   7.88235
; ins  strt  dur   pitch  accent  bias
i 10   2     1.2   10.54  0       0.145098
i 10   2.16  1.2   5.19   0.1831  0.137255
i 10   2.24  1.2   7.27   0       0.133333
; ins  strt  dur   amp       accent  noise  pan        pitch
i 4    2.32  0.8   0.02341   0       521    0.45098    8.19608
; ins  strt  dur   pitch  accent  bias
i 10   2.4   1.2   9.24   0.3955  0.12549
i 10   2.48  1.2   8.59   0       0.121569
; ins  strt  dur   amp       accent  noise  pan        pitch
i 4    2.56  0.8   0.02513   0.249   734    0.392157   8.43137
i 4    2.56  0.8   0.02513   0       928    0.392157   8.43137
; ins  strt  dur   pitch  accent  bias
i 10   2.56  1.2   10.1   0       0.117647
; ins  strt  dur   amp       accent  noise  pan        pitch
i 4    2.64  0.8   0.02571   0       854    0.372549   8.5098
i 4    2.72  0.8   0.02628   0       1016   0.352941   8.58824
; ins  strt  dur   pitch  accent  bias
i 10   2.8   1.2   6.99   0.1831  0.105882
i 10   2.8   1.2   10.53  0       0.105882
; ins  strt  dur   amp       accent  noise  pan        pitch
i 4    2.96  0.8   0.028     0.1831  681    0.294118   8.82353
i 4    2.96  0.8   0.028     0       1038   0.294118   8.82353
; ins  strt  dur   pitch  accent  bias
i 10   3.12  1.2   5.21   0       0.0901961
; ins  strt  dur   amp       accent  noise  pan        pitch
i 4    3.2   0.8   0.02973   0.3955  564    0.235294   9.05882
i 4    3.36  0.8   0.03088   0       844    0.196078   9.21569
i 4    3.36  0.8   0.03088   0       916    0.196078   9.21569
; ins  strt  dur   pitch  accent  bias
i 10   3.36  1.2   7.34   0.249   0.0784314
i 10   3.36  1.2   9.28   0       0.0784314
; ins  strt  dur   amp       accent  noise  pan        pitch
i 4    3.44  0.8   0.03145   0       907    0.176471   9.29412
; ins  strt  dur   pitch  accent  bias
i 10   3.44  1.2   8.54   0       0.0745098
; ins  strt  dur   amp       accent  noise  pan        pitch
i 4    3.52  2.4   0.03203   0.1831  944    0.156863   9.37255
; ins  strt  dur   pitch  accent  bias
i 10   3.52  1.2   10.16  0       0.0705882
; ins  strt  dur   amp       accent  noise  pan        pitch
i 4    3.68  2.24  0.03317   0       875    0.117647   9.52941
i 4    3.76  2.16  0.03375   0       999    0.0980392  9.60784
; ins  strt  dur   pitch  accent  bias
i 10   3.76  1.2   6.81   0.1831  0.0588235
i 10   3.76  1.2   10.38  0       0.0588235
; ins  strt  dur   amp       accent  noise  pan        pitch
i 4    3.92  2     0.0349    0.249   737    0.0588235  9.76471
i 4    3.92  2     0.0349    0       1072   0.0588235  9.76471
; ins  strt  dur   pitch  accent  bias
i 10   4     1.2   5.64   0.3955  0.0470588
; ins  strt  dur   amp       accent  noise  pan        pitch
i 4    4.16  1.76  0.03662   0       468    0          10
; ins  strt  dur   pitch  accent  bias
i 10   4.16  1.2   8.44   0       0.0392157
i 10   4.16  1.2   9.16   0       0.0392157
i 10   4.24  1.2   9.07   0       0.0352941
i 10   4.32  1.2   9.44   0.1831  0.0313725
i 10   4.48  1.2   8.75   0       0.0235294
i 10   4.56  1.2   9.99   0       0.0196078
i 10   4.72  1.2   7.37   0.249   0.0117647
i 10   4.72  1.2   10.72  0       0.0117647
i 10   4.96  0.96  4.68   0       0
; ins  strt  dur   time
i 99   4.96  4     5
</CsScore>
</CsoundSynthesizer>
