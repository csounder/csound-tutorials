<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-six-slider-bank.csd: Morph between Two Chords of Filters
; Unknown author. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ;Create a table of MIDI pitch numbers
; ;Those MIDI pitches become the center fequency of bandpass filters
gipitchtable ftgen     44, 0, 8, -2, 1, 1, 1, 1, 1, 1, 1, 1
gimorph1  ftgen     4, 0, 8, -2, 60, 65, 70, 75, 80, 85, 90, 95
gimorph2  ftgen     5, 0, 8, -2, 60, 64, 67, 71, 74, 79, 84, 88
giftfn    ftgen     9, 0, 2, -2, gimorph1, gimorph2

          instr     1

ain       pinkish   .8
kftndx    init      0  ; morph
          ftmorf    kftndx, giftfn, gipitchtable

kcf1      table     0, gipitchtable
a1        reson     ain, cpsmidinn(kcf1), 15

kcf2      table     1, gipitchtable
a2        reson     ain, cpsmidinn(kcf2), 15

kcf3      table     2, gipitchtable
a3        reson     ain, cpsmidinn(kcf3), 15

kcf4      table     3, gipitchtable
a4        reson     ain, cpsmidinn(kcf4), 15

kcf5      table     4, gipitchtable
a5        reson     ain, cpsmidinn(kcf5), 15

kcf6      table     5, gipitchtable
a6        reson     ain, cpsmidinn(kcf6), 15

ares      =         a1+a2+a3+a4+a5+a6
asig      balance   ares, ain
          outs      asig, asig
          endin
</CsInstruments>
<CsScore>
f 2 0 8192 10 1
i 1 0 36
</CsScore>
</CsoundSynthesizer>
