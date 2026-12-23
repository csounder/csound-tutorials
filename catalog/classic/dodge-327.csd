<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; dodge-327.csd: Endless Glissando in Ten Voices
; Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FIG 3.27.ORC

          instr     1
i1        =         1/p3
i2        =         p5/3
i3        =         p4

a1        oscili    i2, i1, 1, 0
a2        oscili    i3, i1, 2, 0
a1        oscili    a1, a2, 3
a2        oscili    i2, i1, 1, .1
a3        oscili    i3, i1, 2, .1
a2        oscili    a2, a3, 3
a3        oscili    i2, i1, 1, .2
a4        oscili    i3, i1, 2, .2
a3        oscili    a3, a4, 3
a4        oscili    i2, i1, 1, .3
a5        oscili    i3, i1, 2, .3
a4        oscili    a4, a5, 3
a5        oscili    i2, i1, 1, .4
a6        oscili    i3, i1, 2, .4
a5        oscili    a5, a6, 3
a6        oscili    i2, i1, 1, .5
a7        oscili    i3, i1, 2, .5
a6        oscili    a6, a7, 3
a7        oscili    i2, i1, 1, .6
a8        oscili    i3, i1, 2, .6
a7        oscili    a7, a8, 3
a8        oscili    i2, i1, 1, .7
a9        oscili    i3, i1, 2, .7
a8        oscili    a8, a9, 3
a9        oscili    i2, i1, 1, .8
a10       oscili    i3, i1, 2, .8
a9        oscili    a9, a10, 3
a10       oscili    i2, i1, 1, .9
a11       oscili    i3, i1, 2, .9
a10       oscili    a10, a11, 3
          outall    a1+a2+a3+a4+a5+a6+a7+a8+a9+a10
          endin
</CsInstruments>
<CsScore>
; C FIG 3.27.SCR
; C must read in a floating point function gen.100
; C CREATED VIA 327FUNC.ORC 327FUNC.SCO

f 1 0 2049 1 "bellfunc.aif" 0 0 0
f 2 0 512 5 1 512 .001
f 3 0 512 9 1 1 0
f 0 1
f 0 2
f 0 3
f 0 5
f 0 8
f 0 13
f 0 21
f 0 34
f 0 55
f 0 89
i 1 0.000 120.000 3900 .244
</CsScore>
</CsoundSynthesizer>
