<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-djamesfmfilt.csd: FM through Two Resonators
; David James. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FM FILTER ORCHESTRA
; P3  = DURATION
; P4  = AMPLITUDE
; P5  = PITCH IN PCH
; P6  = STARTING MOD TO CAR RATIO
; P7  = ENDING MOD TO CAR RATIO
; P8  = FUNCTION NUMBER FOR RATIO CHANGE
; P9  = STARTING INDEX LEVEL
; P10 = ENDING INDEX LEVEL
; P11 = FUNCTION NUMBER FOR RATIO CHANGE
; P12 = STARTING CENTER FREQUENCY
; P13 = ENDING CENTER FREQ
; P14 = FUNCTION NUMBER FOR CF CHANGE
; P15 = STARTING BAND WIDTH
; P16 = ENDING BAND WIDTH
; P17 = FUNCTION NUMBER FOR BW CHANGE

          instr     1
ipitch1   =         cpspch(p5)
ipitch2   =         ipitch1 * 1.001
ipitch3   =         ipitch1 * 0.998
imodbase  =         (p6 <= p7 ? p6 : p7)
imodmax   =         (p6 <= p7 ? p7 : p6)
indxbase  =         (p9 <= p10 ? p9 : p10)
indxmax   =         (p9 <= p10 ? p10 : p9)
kmodchg   oscil1i   0.00, (imodmax - imodbase), p3, p8
kmod      =         imodbase + kmodchg
kndxchg   oscil1i   0.00, (indxmax - indxbase), p3, p11
kndx      =         indxbase + kndxchg
afm1      foscili   (p4*.45), ipitch1, 1, kmod, kndx, 1
afm2      foscili   (p4*.35), ipitch2, 1, kmod, kndx, 1
afm3      foscili   (p4*.32), ipitch3, 1, kmod, kndx, 1
afmttl    =         afm1+afm2+afm3
aosc1     oscil     (p4 *.45), ipitch1, 1
aosc2     oscil     (p4 *.35), ipitch2, 1
aosc3     oscil     (p4 *.32), ipitch3, 1
aoscttl   =         aosc1+aosc2+aosc3
afm       =         afmttl - aoscttl
; print     ipitch1,ipitch2,ipitch3
; print     imodbase,imodmax,indxbase,indxmax
icfbase   =         (p12 <= p13 ? p12 : p13)
icfmax    =         (p12 <= p13 ? p13 : p12)
kcfchg    oscil1i   0.00, (icfmax - icfbase), p3, p14
kcf       =         icfbase + kcfchg
ibwbase   =         (p15 <= p16 ? p15 : p16)
ibwmax    =         (p15 <= p16 ? p16 : p15)
kbwchg    oscil1i   0.00, (ibwmax - ibwbase), p3, p17
kbw       =         ibwbase + kbwchg
aflt1     reson     afm, kcf, kbw, 1
aflt2     reson     afm, (kcf*.9), (kbw*1.11), 1
abal      balance   (aflt1+aflt2), afm
asig      envlpx    abal, .2, p3, (p3*.39), 5, 1, .01
          outall    asig
          endin
</CsInstruments>
<CsScore>
; FM FILTER SCORE
; FUNCTIONS
; SINE WAVE
f 1 0.0 4096 10 1
; EVERYTHING
f 2 0.0 512 7 1 512 1
; HALF
f 3 0.0 512 7 .5 512 .5
; LINEAR FALL
f 4 0.0 513 7 1 512 0 1 0
; LINEAR RISE
f 5 0.0 513 7 0 512 1 1 1
; FALL THEN RISE
f 6 0.0 513 7 1 256 0 256 1 1 1
; RISE THEN FALL
f 7 0.0 513 7 0 256 1 256 0 1 0
; ALL OVER THE PLACE
f 8 0.0 513 7 .5 63 .95 50 0 50 .3 50 .85 50 .80 50 .03 50 1 50 .12 50 .10 50 .5
; ALSO ALL OVER THE PLACE
f 9 0.0 513 7 .5 63 .95 50 .02 50 .3 50 .85 50 .80 50 .06 50 .98 50 .03 50 .10 50 .5
; Instrument Cards
; i s dr amp pch 6-8=m/c-s,e,f# 9-11=il-s,e,f# 12-14=cf-s,e,f#15-17=bw-s,e,f#
; p1 p2   p3   p4   p5   p6 p7 p8 p9 10 11 p12  13   14 15  16  17
i 1  0.00 4.00 .124 7.00 1  2  5  1  16 5  1000 3000 3  100 400 6
i 1  2.00 1.00 .148 6.10 9  1  5  1  9  5  3000 5000 1  400 100 5
s
i 1 0.00 4.00 .124 7.00 1 2 5 1 16 5 1000 3000 3 100 400 6
i 1 2.00 1.00 .148 6.10 9 1 5 1 9  5 3000 5000 1 400 100 5
s
i 1 0.00  4.00  .124  7.00 1  2  5 1 16 5 1000 3000 3 100  400 6
i 1 2.00  1.00  .148  6.10 9  1  5 1 9  5 3000 5000 1 400  100 5
i 1 4.00  2.00  .161  5.09 7  17 3 3 1  9 4000 2000 2 500  300 1
i 1 4.50  3.00  .167  8.09 2  14 2 2 8  4 7000 3000 3 900  200 4
i 1 5.00  1.00  .173  7.04 5  3  1 5 5  5 9000 1000 5 1400 500 5
i 1 5.50  2.00  .088  6.07 3  8  1 8 3  9 4000 2000 8 2300 700 9
i 1 6.00  4.00  .0896 5.09 8  5  2 5 2  8 5000 3000 3 900  200 4
i 1 4.00  6.00  .161  7.09 5  3  3 2 1  1 1100 5000 5 1200 900 5
i 1 8.00  4.00  .124  8.09 3  2  5 3 2  9 5000 8000 2 300  700 6
i 1 11.00 4.00  .0494 6.01 14 1  5 7 5  2 1000 5000 5 600  500 5
i 1 12.00 5.00  .0742 7.00 13 1  3 3 8  5 4000 8000 8 300  300 4
i 1 13.00 3.00  .124  5.10 8  1  2 5 3  7 5000 3000 3 300  200 1
i 1 14.00 8.00  .0989 6.09 5  1  1 6 14 2 1000 5000 4 600  500 3
i 1 15.00 13.00 .0927 7.04 3  1  1 3 17 6 8000 2000 5 100  700 4
i 1 16.00 21.00 .0897 4.09 2  1  4 5 11 4 1000 3000 6 100  200 7
i 1 17.00 8.00  .173  6.04 3  1  1 3 14 6 1000 2000 5 100  700 4
i 1 18.00 13.00 .161  4.09 2  1  4 5 17 4 1000 3000 6 100  200 7
i 1 20.00 13.00 .0927 5.04 3  1  1 3 17 6 500  2000 5 100  700 4
i 1 23.00 21.00 .0897 3.09 2  1  5 5 9  4 1000 3000 6 100  200 7
i 1 30.00 4.00  .124  6.09 1  2  5 1 16 5 1000 3000 3 100  400 6
i 1 32.00 1.00  .148  6.07 9  1  5 1 9  5 3000 5000 1 400  100 5
s
e
</CsScore>
</CsoundSynthesizer>
