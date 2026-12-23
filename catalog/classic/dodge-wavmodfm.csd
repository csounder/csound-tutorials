<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; dodge-wavmodfm.csd: Waveshaping, Ring Modulation and FM
; Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; waveshape mod from music 11 primer
; 9/13/89

          instr     1
k1        expseg    .01, .2, 1, p3-.4, .9, .2, 02
k2        oscil     1, 2/p3, 3
a1        foscili   k1*p4, p5, 5, 1.0005, k1*1.5, 1
a2        oscili    k1*p4, p5, 6
          outall    a1*k2 + a2*(1-k2)
          endin
</CsInstruments>
<CsScore>
f 1 0 512 10 1
f 2 0 513 7 0 256 1 256 .75
f 3 0 512 7 1 256 0 256 1
f 4 0 512 7 0 256 1 0 -1 256 0
f 5 0 512 7 1 512 -1
f 6 0 512 10 0 1.5 .25 .1 .1 .4

i 1 0  10 .229  100
i 1 .2 10 .114  141.4
i 1 .4 10 .0763 199.8
s
i 1 0    .2 .153 146.8
i 1 .2   .  .    196
i 1 .4   .  .    277.2
i 1 .6   .  .    207.6
i 1 .8   .  .    246.9
i 1 1    1  .    130.8
i 1 1.95 .1 .229 207.6
i 1 1.95 .1 .229 246.9
e
</CsScore>
</CsoundSynthesizer>
