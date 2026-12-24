<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-bool-filts.csd: A Nervous Filter
; MJ Caselden. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; This Csound file was written by MJ Caselden. The file basically fills a wavetable with an approximate squarewave, and then
; uses randi to modulate the frequency of a cutoff filter in reson.

          instr     1
iLen      =         p3
iAmp      =         p4
iFrq      =         cpspch(p5)
iCut      =         p8

iRndAmt   =         p6
iRndFrq   =         p7

kRnd      randi     iRndAmt*iCut, iRndFrq
kEnv      linseg    0, iLen/4, 1, iLen/2, 1, iLen/4, 0
kPan      line      0, iLen/2, 1

aSig      oscil     iAmp*kEnv, iFrq, 1
aFilt     reson     aSig, iCut+kRnd, 90

          outs      (aFilt*kPan)/7282, (aFilt*(1-kPan))/7282
          endin
</CsInstruments>
<CsScore>
; square wave
f 1 0 2048 10 1 0 0.33 0 0.2 0 0.143 0 0.111 0 0.091

; inst# start iLen iAmp iFrq iRndAmt iRndFreq iCut
i 1     0     4    1    7.02 0.5     10       100
i 1     3     4    2    7.04 0.3     10       500
i 1     6     4    2    7.06 0.4     10       1000
</CsScore>
</CsoundSynthesizer>
