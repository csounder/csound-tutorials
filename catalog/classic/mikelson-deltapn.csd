<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mikelson-deltapn.csd: A Delay Counted in Samples
; Hans Mikelson. From The Csound Catalog: Mikelson Collection. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1

iamp      =         p4
ifqc      =         cpspch(p5)
itab      =         p6
itim1     =         p7/sr

asig      oscil     iamp, ifqc, itab
alfo1     oscil     10, 2, 1

alfo      =         alfo1+19

atmp      delayr    itim1
adel      deltapn   alfo
          delayw    asig

          outs      asig, adel

          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1

i 1 0 1 .305 7.00 1 35
</CsScore>
</CsoundSynthesizer>
