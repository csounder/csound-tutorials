<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-stereoizer.csd: Stereo from Mono
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1       ; EQ-Based Stereoizer

ilevl     =         p4*1.9  ; Output level

ain       soundin   "dl_break1.aif"

ain       =         ain*ilevl
a01       tonex     ain, 50, 2
ahp02     atonex    ain, 50, 2
a02       tonex     ahp02, 100, 2
ahp03     atonex    ain, 100, 2
a03       tonex     ahp03, 200, 2
ahp04     atonex    ain, 200, 2
a04       tonex     ahp04, 400, 2
ahp05     atonex    ain, 400, 2
a05       tonex     ahp05, 800, 2
ahp06     atonex    ain, 800, 2
a06       tonex     ahp06, 1600, 2
ahp07     atonex    ain, 1600, 2
a07       tonex     ahp07, 3200, 2
ahp08     atonex    ain, 3200, 2
a08       tonex     ahp08, 6400, 2
ahp09     atonex    ain, 6400, 2
a09       tonex     ahp09, 12800, 2
a10       atonex    ain, 12800, 2
          outs1     a01 + a03 + a05 + a07 + a09
          outs2     a02 + a04 + a06 + a08 + a10

          endin
</CsInstruments>
<CsScore>
;   Strt Leng Levl
i 1 0.00 1.47 1.00
e
</CsScore>
</CsoundSynthesizer>
