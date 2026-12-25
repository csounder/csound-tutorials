<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-mallet-modes.csd: A Mallet Hits an Object
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    hit, a, iiiii
ihard, ifrq1, iq1, ifrq2, iq2 xin
ashock    mpulse    3, 0  ; initial impulse
; modes of beater-object interaction
aexc1     mode      ashock, ifrq1, iq1
aexc2     mode      ashock, ifrq2, iq2
aexc      =         ihard*(aexc1+aexc2)/2
; "Contact" condition : when aexc reaches 0,
; the excitator looses contact with the
; resonator, and stops influencing it
aexc      limit     aexc, 0, 3*ihard
          xout      aexc
          endop

          opcode    ring, a, aiiii
aexc, ifrq1, iq1, ifrq2, iq2 xin
ares1     mode      aexc, ifrq1, iq1
ares2     mode      aexc, ifrq2, iq2
ares      =         (ares1+ares2)/2
          xout      aexc+ares
          endop

          instr     1
astrike   hit       p4, 80, 8, 180, 3
aout      ring      astrike, p5, 60, p5*p6, 53
          outall    aout*.5
          endin
</CsInstruments>
<CsScore>
i 1 0.00 2 .1 440 1.432
i 1 0.35 2 .1 330 1.432
i 1 0.70 2 .1 550 1.432
i 1 1.05 2 .1 440 1.432
i 1 1.40 2 .1 660 2.76
i 1 1.75 2 .1 495 2.76
i 1 2.10 2 .1 440 2.76
i 1 2.45 2 .1 330 2.76
i 1 2.80 2 .1 220 5.4
i 1 3.15 2 .1 330 5.4
i 1 3.50 2 .1 440 5.4
i 1 3.85 2 .1 220 5.4
e
</CsScore>
</CsoundSynthesizer>
