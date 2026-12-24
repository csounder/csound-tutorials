<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-scanner.csd: Random Path through Eight Waves
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1           ; Random interpolation between 8 waveforms

ilevl     =         p4          ; Output level
ipitch    =         cpspch(p5)  ; Pitch
irate     =         p6          ; Random rate
idet      =         p7          ; Detune

iseed     =         rnd(1)
adclick   linseg    0, .002, 1, p3-.004, 1, .002, 0
a0        randi     .5, irate, iseed
a0        =         a0 + .5
a11       table     a0, 50, 1, 0, 1
a22       table     a0, 50, 1, .125, 1
a33       table     a0, 50, 1, .25, 1
a44       table     a0, 50, 1, .375, 1
a55       table     a0, 50, 1, .5, 1
a66       table     a0, 50, 1, .625, 1
a77       table     a0, 50, 1, .75, 1
a88       table     a0, 50, 1, .875, 1
ipitch    =         ipitch + idet
a1        oscil     a11, ipitch, 1, -1
a2        oscil     a22, ipitch, 2, -1
a3        oscil     a33, ipitch, 3, -1
a4        oscil     a44, ipitch, 4, -1
a5        oscil     a55, ipitch, 5, -1
a6        oscil     a66, ipitch, 6, -1
a7        oscil     a77, ipitch, 7, -1
a8        oscil     a88, ipitch, 8, -1
asum      =         a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8
          outall    asum*adclick*ilevl

          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 10
f 2 0 1024 10 10 9
f 3 0 1024 10 10 0 8
f 4 0 1024 10 10 0 0 7
f 5 0 1024 10 10 0 0 0 6
f 6 0 1024 10 10 0 0 0 0 5
f 7 0 1024 10 10 0 0 0 0 0 4
f 8 0 1024 10 10 0 0 0 0 0 0 3

f 50 0 4096 -7 1 512 0 3072 0 512 1

;   Strt Leng Levl Pitch Rate Detune
i 1 0.00 4.00 0.25 07.00 8.00 0.00
i 1 .    .    .    .     9.00 0.30
i 1 .    .    .    .     11.0 0.50
i 1 .    .    .    .     7.00 0.80
e
</CsScore>
</CsoundSynthesizer>
