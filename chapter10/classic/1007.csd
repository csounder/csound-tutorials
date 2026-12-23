<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1007.csd: TB-303 Emulator
; Hans Mikelson. From The Csound Book, chapter 10. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1007               ; TB-303 EMULATOR
          setksmps  1                  ; ONE CONTROL PERIOD FOR EVERY SAMPLE
idur      =         p3
iamp      =         p4
ifqc      =         cpspch(p5)
irez      =         p7
itabl1    =         p8
kaenv     linseg    0, .01, 1, p3-.02, 1, .01, 0    ; AMPENV
kfco      linseg    p6, .5*p3, .2*p6, .5*p3, .1*p6  ; FRQSWEEP
ka1       =         100/irez/sqrt(kfco)-1  ; ATTEMPTS TO SEPARATE...
ka2       =         1000/kfco              ; ...FREQ. FROM RES.
aynm1     init      0                      ; INITIALIZE YN-1 TO ZERO
aynm2     init      0                      ; INITIALIZE YN-2 TO ZERO
axn       oscil     iamp, ifqc, itabl1     ; OSC
; REPLACE THE DIFFERENTIAL EQUATION WITH A DIFFERENCE EQUATION.
ayn       =         ((ka1+2*ka2)*aynm1-ka2*aynm2+axn)/(1+ka1+ka2)
atemp     tone      axn, kfco
aclip1    =         (ayn-atemp)/3
aclip     tablei    aclip1, 7, 1, .5
aout      =         aclip*.6+atemp
aynm2     =         aynm1
aynm1     =         ayn
          outall    kaenv*aout             ; AMP ENVELOPE AND OUTPUT
          endin
</CsInstruments>
<CsScore>
f1   0  1024  10 1                                       ; sine
f2   0  256   7 -1 128 -1 0 1 128 1                      ; square
f3   0  256   7 1 256 -1                                 ; sawtooth
f4   0  256   7 -1 128 1 128 -1                          ; triangle
f5   0  256   7 1 64 1 0 -1 192 -1                       ; pulse
f7   0  1024  8 -.8 42 -.78 400 -.7 140 .7 400 .78 42 .8 ; distortion curve

r 4 NN                 ; play it four times
t 0 400
; ins   strt  dur  amp   pch   fco  rez  wave
i 1007  0     1    0.15  6.07  5    50   3
i 1007  +     .    <     6.07  <    .    3
i 1007  .     .    <     6.05  <    .    3
i 1007  .     .    <     6.02  <    .    3
i 1007  .     .    <     6.07  <    .    3
i 1007  .     .    <     6.02  <    .    3
i 1007  .     .    <     6.10  <    .    3
i 1007  .     .    0.24  6.06  100  20   3
</CsScore>
</CsoundSynthesizer>
