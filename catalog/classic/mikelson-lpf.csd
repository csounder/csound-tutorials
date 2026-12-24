<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mikelson-lpf.csd: A Resonant Filter in One Equation
; Hans Mikelson. From The Csound Catalog: Mikelson Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; RESONANT LOW-PASS FILTER
; CODED: HANS MIKELSON  2/7/97

          instr     1  ; REZZY SYNTH BASED ON DIFF EQS
          setksmps  1

idur      =         p3
kamp      linseg    0, .01*p3, p4, .98*p3, p4, .01*p3, 0
ifqc      =         cpspch(p5)
ires      =         p7/1000

kfco      linseg    .1*p6, p3, p6
kres      =         ires

; THE DIFFERENCE EQUATION COEFFICIENTS

kb        =         1/kfco/kres
kk        =         10000/kfco

aynm1     init      0
aynm2     init      0
axn       oscil     kamp, ifqc, 3

; THE DIFFERENCE EQUATION: Yn=((b+2k)Yn-1 - kYn-2 + Xn)/(1+b+k)

ayn       =         ((kb+2*kk)*aynm1-kk*aynm2+axn)/(1+kb+kk)
aynm2     =         aynm1
aynm1     =         ayn
          outall    ayn
          endin
</CsInstruments>
<CsScore>
; REZZY SAWTOOTH SYNTH
; CODED: HANS MIKELSON 2/7/97
; SAWTOOTH

f 3 0 256 7 1 256 -1

; SCORE

t 0 300

;   IDUR IAMP IPCH FILTER CUT-OFF RESONANCE
i 1 0    2    .183 7.00   1000    5
i 1 +    1    .183 7.03   1000    10
i 1 .    .    .183 7.05   800     15
i 1 .    .    .183 7.02   1000    20
i 1 .    .    .183 8.00   1200    25
i 1 .    .    .183 7.03   1000    30
i 1 .    .    .183 7.05   500     60
i 1 .    2    .183 7.00   1000    5
i 1 .    1    .183 7.03   1000    10
i 1 .    .    .183 7.05   800     15
i 1 .    .    .183 7.02   1000    20
i 1 .    .    .183 8.00   1200    25
i 1 .    .    .183 7.03   1000    30
i 1 .    .    .183 7.05   500     60
i 1 0    8    .183 5.00   200     30
i 1 +    .    .183 4.10   200     30
i 1 .    .    .183 5.00   1000    100

e
</CsScore>
</CsoundSynthesizer>
