<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-fltr.csd: Buzz, Filter, Balance
; Van Duyne. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; FILTER INSTRUMENTS

          instr     1
ipch      =         cpspch(p5)
iq        =         sr/2
k1        linen     p6, .1, p3, .1
k0        oscil     ipch/30, 6, 1
a1        gbuzz     k1, ipch+k0, iq/ipch-1, 1, .65, 1  ; f1 0 8192 11 1 1
a2        reson     a1, 500, 100, 1
a3        balance   a2, a1
          outall    a3
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 11 1 1

i 1 0   .5 0 7.09 1.25
i 1 .6  1  . .    .
i 1 1.8 2  . .    .
i 1 4   5  . .    .
e
</CsScore>
</CsoundSynthesizer>
