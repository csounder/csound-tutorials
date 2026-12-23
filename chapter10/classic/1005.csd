<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1005.csd: A Resonant Lowpass Filter
; Hans Mikelson. From The Csound Book, chapter 10. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1005       ; TABLE BASED REZZY SYNTH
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
axn       oscil     iamp, ifqc, itabl1            ; OSCILLATOR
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
f3   0  256   7 1 256 -1            ; sawtooth
f4   0  256   7 -1 128 1 128 -1     ; triangle

; SAWTOOTH, WITH MORE AND MORE RESONANCE
; ins   strt  dur  amp   pch   fco  rez  wave
i 1005  0     2    0.12  7.00  100  5    3
i 1005  2     2    0.12  7.00  100  20   3
i 1005  4     2    0.12  7.00  100  40   3

; SQUARE, TRIANGLE, AND SAWTOOTH AGAIN
; ins   strt  dur  amp   pch   fco  rez  wave
i 1005  6     2    0.12  6.07  100  20   2
i 1005  8     2    0.12  7.00  100  20   4
i 1005  10    2    0.12  6.07  100  40   3
</CsScore>
</CsoundSynthesizer>
