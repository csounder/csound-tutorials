<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-wh.csd: Whistles
; Kopyc. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gie0      =         0.00001

; SOME WHISTLE INSTRUMENTS

          instr     1
; A DESCENDING WHEW...

kamp      expseg    gie0, p3/10, p4, p3 - p3/10, gie0
kpch      expseg    p5, p3/10, p5+100, p3 - p3/10, p5/4
anse      rand      kamp
awhis     reson     anse, kpch, 2, 2

arevb     reverb    awhis, 1
arev      =         arevb / 2.3

asig      =         (awhis + arev) / 2
klpan     linseg    1, p3, .5
          outs      (asig * klpan)/13653, (asig * (1- klpan))/13653
          endin

          instr     2
; AN ASCENDING WHIT

kamp      expseg    gie0, p3/10, p4, p3 - p3/10, gie0
kpch      expseg    p5, p3/10, p5-100, p3 - p3/10, p5*4
anse      rand      kamp
awhis     reson     anse, kpch, 2, 2

arevb     reverb    awhis, 1
arev      =         arevb / 2.3

asig      =         (awhis + arev) / 2
klpan     linseg    0, p3, .5
          outs      (asig * klpan)/13653, (asig * (1- klpan))/13653
          endin

          instr     3
; A WHISTLY WARBLE

kamp      expseg    gie0, p3/5, p4, p3 - p3/5, gie0
kpch      expseg    p5, p3/10, p5+100, p3 - p3/10, p5-200
kwamt     linseg    1, p3/2, 0, p3/3, 0

kwfreq    =         10 - (kwamt * 3)
kwarb     oscil     kwamt * 100, kwfreq, 1

anse      rand      kamp

kcenf     =         kpch + kwarb
af1       reson     anse, kcenf, kwarb, 1
af2       reson     af1, kcenf, kwarb, 1
afund     reson     af2, kcenf, kwarb, 1

koctf     =         kcenf * 2
ao1       reson     anse, koctf, kwarb, 1
ao2       reson     ao1, koctf, kwarb, 1
aoct      reson     ao2, koctf, kwarb, 1

aplus     =         afund + aoct
awhis     balance   aplus, anse

arevb     reverb    awhis, 1
arev      =         arevb / 2.3

asig      =         (awhis/2 + arev) / 2
klpan     linseg    0, p3, .5
          outs      asig/13653, asig/13653
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1

; Instr Time Dur Amp   Pch
i 1     0    1   25000 1500
i 1     1    .5  10000 3000
i 2     1.5  .5  25000 3000
i 2     2    .5  25000 3000
i 2     2.5  .5  20000 3200
i 3     2    5   10000 1000
e
</CsScore>
</CsoundSynthesizer>
