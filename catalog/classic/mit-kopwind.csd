<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-kopwind.csd: Wind from Distant Lands
; Kopyc. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gimaxamp  =         32000

          instr     1
; THE WIND -- FROM FAR, DISTANT LANDS ACROSS THE SEA
; DOWN MOUNTAINS, THROUGH TREES...

; p3            =         duration
; p4            =         amplitude (1 = full-volume)
; p5            =         basic wind frequency register (cps)

kdist     expon     1000, p3, 1
kfswp     expon     20000, p3, p5
aran      randi     p4, p5
awind     tone      aran, kfswp

arevb     reverb    awind, 1
arev      =         arevb / 9

; DISTANCE CUE
kdryamt   =         1 / kdist
krevamt   =         1/ sqrt(kdist)

asig      =         (awind * kdryamt) + (arev * krevamt) * gimaxamp

; PANNING
kpwrl     linseg    .4, p3, 0
alsig     =         asig * kpwrl
arsig     =         asig * (1 - kpwrl)
          outs      alsig/32768, arsig/32768
          endin
</CsInstruments>
<CsScore>
; TEST SCORE FOR FM EXPERIMENTS

; SINE TABLE
f 1 0 8192 10 1

; Instr Time Dur CarAmp CarPch
i 1     0    5   1      10000
i 1     3    2   .5     5000
e
·
</CsScore>
</CsoundSynthesizer>
