<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-noisesweep.csd: Noise Sweep
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1  ; Noise With Filter Sweep.

ileng     =         p3
ilevl     =         p4*.488
ivcf1     =         p5
ivcf2     =         p6
iband     =         p7

k1        expseg    ivcf1, ileng, ivcf2
k2        linseg    0, .01, 1, ileng-.02, 1, .01, 0
anoise    rand      ilevl
a1        reson     anoise, k1, iband, 2
          outall    a1*k2

          endin
</CsInstruments>
<CsScore>
;   Strt Leng Levl Vcf1  Vcf2 Bandwidth
i 1 0.00 4.00 0.50 10000 500  25
e
</CsScore>
</CsoundSynthesizer>
