<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-random-chord.csd: A Chord That Trembles
; Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; bug - probably the tone again

; 'randchrd.orc'

          instr     1

krandamp  randh     p5*2.5, p6, p5/10000
krandpan  randh     0.5, p6, p5/15000
; ksmoothamp port    krandamp, 0.01
ksmoothamp port      krandamp, 0.04
ksmoothpan port      krandpan, 0.03
atri      oscili    p4, p5, 1
afiltered tone      atri, ksmoothamp + p5*0.8

aoutl     =         (ksmoothpan + 0.5) * afiltered
aoutr     =         (0.5 - ksmoothpan) * afiltered

          outs      aoutl, aoutr

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 9 1 1 0 3 0.111111 180 5 0.04 0 7 0.02 180 9 0.012 0 11 0.008 180

i 1 0 10 .305 110 8
i 1 0 10 .305 165 8
i 1 0 10 .305 220 8
i 1 0 10 .305 440 8
i 1 0 10 .305 523 8
i 1 0 10 .305 660 8
i 1 0 10 .305 784 8

e
</CsScore>
</CsoundSynthesizer>
