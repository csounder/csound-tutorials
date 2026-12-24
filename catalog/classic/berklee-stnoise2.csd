<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-stnoise2.csd: Stereo Noise Chords
; Joe Ciarcia. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
anoise    randi     .247, 22000
kenv      linseg    20000, .5, 60, p3 - 2.5, 1700, 2, 1000
afilt     reson     anoise, 0, kenv, 2
anoise2   randi     .371, 22000
afilt2    reson     anoise2, 0, 60, 2
kpan      linseg    1, .5, 0, p3 - 2.5, .5, .7, .35, .7, .65, .6, .5

aleft     =         (afilt * kpan) + (afilt2 * (1 - kpan))
aright    =         (afilt * (1 - kpan)) + (afilt2 * kpan)

kamp      linseg    1, p3 - 2, 1, 2, 0

          outs      aleft * kamp, aright * kamp
          endin
</CsInstruments>
<CsScore>
i 1 0     8
i 1 8.5   4
i 1 12.9  3
i 1 16.5  6.75
i 1 22.75 5.3
e
</CsScore>
</CsoundSynthesizer>
