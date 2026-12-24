<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; smaragdis-graintoot.csd: A Grain TOOTorial
; Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1
kamp      line      0, p3, 32000
agr       grain     kamp, 1000, 10, 0, 0, .05, 1, 2, .05
          outall    agr/37664
          endin

          instr     2
agr       grain     0, 1000, 10, 32000, 0, .05, 1, 2, .05
          outall    agr/37664
          endin

          instr     3
kfreq     line      0, p3, 6000
agr       grain     20000, kfreq, 10, 0, 0, .05, 1, 2, .05
          outall    agr/37664
          endin

          instr     4
kfreqoff  line      0, p3, 6000
agr       grain     10000, 100, 10, 0, kfreqoff, .05, 1, 2, .05
          outall    agr/37664
          endin

          instr     5
kdens     line      1, p3, 200
agr       grain     5000, 1000, kdens, 0, 0, .005, 1, 2, .005
          outall    agr/37664
          endin

          instr     6
klen      line      .001, p3, .2
agrl      grain     20000, 1000, 10, 0, 0, klen, 1, 2, .2
          outall    agrl/37664
          endin

          instr     7
agr       grain     32000, 1000, 10, 0, 0, .05, 1, 3, .05
          outall    agr/37664
          endin

          instr     8
agr       grain     2000, 1/.55, 40, 30000, 2/.55, .1, 4, 2, .1
          outall    agr/37664
          endin

          instr     9
ktri      oscil     3000, 1/p3, 3
a1        grain     ktri, 1000, 100, 100, 1000, .1, 1, 2, .1
a2        grain     ktri, 600, 80, 50, 1000, .1, 1, 2, .1
a3        grain     ktri, 200, 130, 10, 1000, .1, 1, 2, .1
a4        line      0, p3, 1
a5        pow       a4, 2, 1
a6        vdelay    (a1+a2+a3), a5, 1.1
a7        reverb2   a6, 1.5, .2
          outall    ((a6*(a5-.1) + a7*(.9-a5-.1)/4))/37664
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1
f 2 0 1024 20 2
f 3 0 1024 7 0 512 1 512 0
f 4 0 16384 1 "hamlet.aif" .01 1 1

i 1 1 1
s
i 2 1 1
s
i 3 1 1
s
i 4 1 5
s
i 5 1 5
s
i 6 1 5
s
i 7 1 1
s
i 8 1 5
s
i 9 0 3
</CsScore>
</CsoundSynthesizer>
