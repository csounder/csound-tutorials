<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 901b.csd: A Drum Becomes a Trumpet
; Brian Evans. From The Csound Book, chapter 9. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     901                      ; CHOWNING FM
imaxamp   =         ampdbfs(p4-96)           ; 96 DB IS FULL SCALE
icarrfreq =         p5
imodfreq  =         p6
ilowndx   =         p7
indxdiff  =         p8-p7
; AMPLITUDE ENVELOPE: LEVELS IN p9 TO p13, TIMES IN p14 TO p17
aampenv   linseg    p9, p14*p3, p10, p15*p3, p11, p16*p3, p12, p17*p3, p13
; INDEX ENVELOPE: LEVELS IN p18 TO p22, TIMES IN p23 TO p26
adevenv   linseg    p18, p23*p3, p19, p24*p3, p20, p25*p3, p21, p26*p3, p22
amodosc   oscili    (ilowndx+indxdiff*adevenv)*imodfreq, imodfreq, 1
acarosc   oscili    imaxamp*aampenv, icarrfreq+amodosc, 1
          outall    acarosc
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1 ; sine

; ins  strt  dur     dB  car  mod  I1  I2  a1   a2  a3   a4   a5  t1    t2    t3   t4   i1  i2  i3   i4   i5  t1    t2   t3   t4
i 901  0     .2      88  200  161  0   25  .75  .8  1    .15  0   .125  .125  .25  .5   1   0   0    0    0   .125  .25  .25  .25
i 901  +     0.2006  <   <    <    <   <   <    <   <    <    <   <     <     <    <    <   <   <    <    <   <     <    <    <
i 901  +     0.2008  <   <    <    <   <   <    <   <    <    <   <     <     <    <    <   <   <    <    <   <     <    <    <
i 901  +     0.2011  <   <    <    <   <   <    <   <    <    <   <     <     <    <    <   <   <    <    <   <     <    <    <
i 901  +     0.2016  <   <    <    <   <   <    <   <    <    <   <     <     <    <    <   <   <    <    <   <     <    <    <
i 901  +     0.2022  <   <    <    <   <   <    <   <    <    <   <     <     <    <    <   <   <    <    <   <     <    <    <
i 901  +     0.2031  <   <    <    <   <   <    <   <    <    <   <     <     <    <    <   <   <    <    <   <     <    <    <
i 901  +     0.2044  <   <    <    <   <   <    <   <    <    <   <     <     <    <    <   <   <    <    <   <     <    <    <
i 901  +     0.2063  <   <    <    <   <   <    <   <    <    <   <     <     <    <    <   <   <    <    <   <     <    <    <
i 901  +     0.2088  <   <    <    <   <   <    <   <    <    <   <     <     <    <    <   <   <    <    <   <     <    <    <
i 901  +     0.2125  <   <    <    <   <   <    <   <    <    <   <     <     <    <    <   <   <    <    <   <     <    <    <
i 901  +     0.2177  <   <    <    <   <   <    <   <    <    <   <     <     <    <    <   <   <    <    <   <     <    <    <
i 901  +     0.2250  <   <    <    <   <   <    <   <    <    <   <     <     <    <    <   <   <    <    <   <     <    <    <
i 901  +     0.2354  <   <    <    <   <   <    <   <    <    <   <     <     <    <    <   <   <    <    <   <     <    <    <
i 901  +     0.2500  <   <    <    <   <   <    <   <    <    <   <     <     <    <    <   <   <    <    <   <     <    <    <
i 901  +     0.2707  <   <    <    <   <   <    <   <    <    <   <     <     <    <    <   <   <    <    <   <     <    <    <
i 901  +     0.3000  <   <    <    <   <   <    <   <    <    <   <     <     <    <    <   <   <    <    <   <     <    <    <
i 901  +     0.3414  <   <    <    <   <   <    <   <    <    <   <     <     <    <    <   <   <    <    <   <     <    <    <
i 901  +     0.4000  <   <    <    <   <   <    <   <    <    <   <     <     <    <    <   <   <    <    <   <     <    <    <
i 901  +     0.4828  <   <    <    <   <   <    <   <    <    <   <     <     <    <    <   <   <    <    <   <     <    <    <
i 901  +     .6      88  440  440  0   5   0    1   .75  .66  0   .17   .17   .49  .17  0   1   .75  .66  0   .17   .17  .49  .17
</CsScore>
</CsoundSynthesizer>
