<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-func.csd: Sixteen Tables
; Joe Ciarcia. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1
afuncs    oscili    .854, 300, p4
          outall    afuncs
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1
f 2 0 8192 7 1 4096 1 0 -1 4096 -1
f 3 0 8192 7 1 8192 -1
f 4 0 8192 7 0 4096 1 0 -1 4096 0
f 5 0 32 10 1
f 6 0 64 10 1
f 7 0 128 10 1
f 8 0 256 10 1
f 9 0 512 10 1
f 10 0 1024 10 1
f 11 0 2048 10 1
f 12 0 4096 10 1
f 13 0 8192 10 1
f 14 0 16384 10 1
f 15 0 32768 10 1
f 16 0 65536 10 1

i 1 0 3 1
f 0 3.5
s
i 1 0 3 2
f 0 3.5
s
i 1 0 3 3
f 0 3.5
s
i 1 0 3 4
f 0 3.5
s
i 1 0 3 5
f 0 3.5
s
i 1 0 3 6
f 0 3.5
s
i 1 0 3 7
f 0 3.5
s
i 1 0 3 8
f 0 3.5
s
i 1 0 3 9
f 0 3.5
s
i 1 0 3 10
f 0 3.5
s
i 1 0 3 11
f 0 3.5
s
i 1 0 3 12
f 0 3.5
s
i 1 0 3 13
f 0 3.5
s
i 1 0 3 14
f 0 3.5
s
i 1 0 3 15
f 0 3.5
s
i 1 0 3 16
e
</CsScore>
</CsoundSynthesizer>
