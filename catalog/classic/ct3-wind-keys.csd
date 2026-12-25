<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-wind-keys.csd: Wind in the Distance
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gimaxamp  =         32000

          instr     1
knote     =         cpsmidinn(p4)
iveloc    =         1*p5/127
kgate     linenr    iveloc*12, 0, .2, .01
kdist     expon     1000, 5, 1
kfswp     expon     20000, 5, 10000
aran      randi     1, knote
awind     tone      aran, kfswp

arevb     reverb    awind, 1
arev      =         arevb / 9

; DISTANCE CUE
kdryamt   =         1 / kdist
krevamt   =         1/ sqrt(kdist)

asig      =         (awind * kdryamt) + (arev * krevamt) * gimaxamp

kpwrl     linseg    .4, 5, 0
alsig     =         asig * iveloc
arsig     =         asig * (1 - iveloc)
          outs      (alsig*kgate)/68267, (arsig*kgate)/68267
          endin
</CsInstruments>
<CsScore>
; TEST SCORE FOR FM EXPERIMENTS

; SINE TABLE
f 1 0 8192 10 1
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
