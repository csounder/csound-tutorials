<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1006.csd: Pulse-Width Modulation
; Hans Mikelson. From The Csound Book, chapter 10. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1006       ; TABLE BASED PWM REZZY SYNTH
          setksmps  1                  ; THE FILTER NEEDS EVERY SINGLE SAMPLE
iamp      =         p4
ifqc      =         cpspch(p5)
irez      =         p7
itabl1    =         p8
kaenv     linseg    0, .01, 1, p3-.02, 1, .01, 0  ; AMPLITUDE ENVELOPE
kfco      linseg    .1*p6, .5*p3, p6, .5*p3, .1*p6 ; FREQUENCY SWEEP
; THIS RELATIONSHIP ATTEMPTS TO SEPARATE FREQ FROM RES.
ka1       =         100/irez/sqrt(kfco)-1
ka2       =         1000/kfco
; INITIALIZE YN-1 AND YN-2 TO ZERO
aynm1     init      0
aynm2     init      0
; PWM OSCILLATOR
ksine     oscil     1.5, ifqc/440, 1
ksquare   oscil     ifqc*ksine, ifqc, 2
axn       oscil     iamp, ifqc+ksquare, itabl1
; REPLACE THE DIFFERENTIAL EQUATION WITH A DIFFERENCE EQUATION.
ayn       =         ((ka1+2*ka2)*aynm1-ka2*aynm2+axn)/(1+ka1+ka2)
aynm2     =         aynm1
aynm1     =         ayn
          outall    ayn*kaenv
          endin
</CsInstruments>
<CsScore>
f1   0  1024  10 1                  ; sine
f2   0  256   7 -1 128 -1 0 1 128 1 ; square

; ins   strt  dur  amp   pch   fco  rez  wave
i 1006  0     8    0.12  7.05  100  10   2
</CsScore>
</CsoundSynthesizer>
