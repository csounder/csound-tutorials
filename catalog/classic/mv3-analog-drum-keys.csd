<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-analog-drum-keys.csd: Four Electronic Drums
; Unknown author. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
knos      linseg    1, .01, 0, 10, 0
kamp      expon     .305, .5, .0001
a1        oscil     kamp/2, 100, 3
a2        oscil     kamp, 50, 3
a3        rand      5000
aout      =         (a1+a2+knos*a3)

iamp      =         1*p5/127
kamp      linenr    iamp, 0, 2, .01
          outs      kamp*aout, kamp*aout
          endin

          instr     2
kamp      linseg    1, .2, 0, 10, 0
ans       rand      .305
a1        oscil     .061*kamp, 180, 3
a2        oscil     .061*kamp, 200, 3
afn1      reson     ans, 500, 100
afn2      reson     ans, 1000, 200
afn3      reson     ans, 1500, 400

anss      =         kamp*(afn1 + afn2 + afn3 + 10*ans)
aout      =         (anss + a2 + a1)/75

iamp      =         1*p5/127
kamp      linenr    iamp, 0, .1, .01
          outs      kamp*aout, kamp*aout
          endin

          instr     3
kamp      expon     1, 1, .00001
ans       rand      .305
afn1      reson     ans, 2500, 100
afn2      reson     ans, 3000, 200
afn3      reson     ans, 4000, 400

aout      =         kamp*(afn1 + afn2 + afn3)/75
iamp      =         1*p5/127
kamp      linenr    iamp, 0, .1, .01
          outs      kamp*aout, kamp*aout
          endin

          instr     4
inote     =         cpsmidinn(p4)
iamp      =         1*p5/127
kamp      linenr    iamp, 0, .5, .01

kp        expon     inote, .5, 240
ka        line      .153, 1, 0
a1        oscil     ka, kp, 3

          outs      kamp*a1, kamp*a1
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 7 1 4096 0
f 2 0 4096 7 0 512 1 512 0 512 1 1024 -1 512 0 512 -1 512 0
f 3 0 4096 10 1
f 4 0 4096 7 -.5 96 .5 4000 -.5

f 100 0 128 7 0 128 1

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 4 0   0.66 48 100
i 4 0.6 0.66 55 80
i 4 1.2 0.66 60 90
i 4 1.8 0.66 63 85
i 4 2.4 0.66 67 95
i 4 3   0.66 72 110
i 4 3.6 0.66 70 90
i 4 4.2 1.32 67 80
i 4 5.4 3    48 85
i 4 5.4 3    60 85
i 4 5.4 3    63 85
i 4 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
