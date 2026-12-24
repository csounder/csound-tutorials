<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mikelson-distort.csd: The distort1 Opcode
; Hans Mikelson. From The Csound Catalog: Mikelson Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

iamp      =         p4
ifqc      =         cpspch(p5)
itab1     =         p6

asig      oscil     iamp, ifqc, itab1
aout      distort1  asig, 1, 1, .5, .5

          outs      aout/38551

          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1

;   Sta Dur Amp   Fqc  Table
i 1 0.0 1.0 10000 8.00 1
</CsScore>
</CsoundSynthesizer>
