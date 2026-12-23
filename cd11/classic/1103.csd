<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1103.csd: A Module with Four Graphs
; Jean Piché. From The Csound Book, CD-ROM chapter 11. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gkcutoff  init      1000
gkdelay   init      .005
gkfeed    init      0
gkpan     init      .5

          instr     199               ; READS THE GRAPHS, AS CECILIA DID
gkcutoff  oscil1i   0, 1, p3, 11
gkdelay   oscil1i   0, 1, p3, 12
gkfeed    oscil1i   0, 1, p3, 13
gkpan     oscil1i   0, 1, p3, 14
          endin

          instr     1                 ; THE MODULE: SOURCE, FILTER AND FLANGER
kenv      linseg    0, .5, .16, p3-1.5, .16, 1, 0
a1        vco2      kenv, cpspch(p4)
a2        vco2      kenv, cpspch(p4)*1.005
a3        vco2      kenv, cpspch(p5)
a4        vco2      kenv, cpspch(p6)*.997
asig      =         a1+a2+a3+a4
asig      moogladder asig, gkcutoff, .3
aflang    flanger   asig, a(gkdelay), gkfeed, .05
aout      =         (asig+aflang)*.6
          outch     1, aout*sqrt(1-gkpan), 2, aout*sqrt(gkpan)
          endin
</CsInstruments>
<CsScore>
f11  0  1025  -5 200 300 6000 300 500 200 9000 224 150    ; graph 1, exponential: cutoff frequency
f12  0  1025  -7 .001 256 .012 256 .002 256 .02 256 .0005 ; graph 2, linear: delay of the flanger
f13  0  1025  -7 0 200 .85 600 .3 224 .9                  ; graph 3, linear: feedback
f14  0  1025  -8 .5 200 .1 300 .9 300 .3 224 .5           ; graph 4, spline: position

; THE GRAPHS
; ins  strt  dur
i 199  0     16

; THE MODULE: ONE NOTE, AS WITH THE KEYWORD #min
; ins  strt  dur  pch1  pch2  pch3
i 1    0     16   6.00  6.07  7.03
</CsScore>
</CsoundSynthesizer>
