<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-filters.csd: Write Your Own Reson
; MIT, examples from the class. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; TWO INSTRUMENTS TO DO SECOND ORDER DIGITAL FILTERING
; SCORE DATA:  P5 = CENTER FREQ,   P6 = BANDWIDTH  (CPS)

          instr     1
          setksmps  1
ayt1      init      0
ayt2      init      0

i3        =         exp(-6.283185*p6/sr)
i2        =         4*i3*cos(6.283185*p5/sr)/(1+i3)
i1        =         (1-i3)*sqrt(1-i2*i2/(4*i3))  ; FOR SCALE 1

; i4       =         (i3+1)
; i1       =         sqrt((1-i3)/i4*(i4*i4-i2*i2)            ;FOR SCALE 2

asig      rand      p4

afilt     =         i1*asig + i2*ayt1 - i3*ayt2
ayt2      =         ayt1
ayt1      =         afilt

aout      linen     afilt, .01, p3, .01
          outall    aout*15.9
          endin

          instr     2
          setksmps  1
asig      rand      p4
afilt     reson     asig, p5, p6, 1
aout      linen     afilt, .01, p3, .01
          outall    aout*15.9
          endin
</CsInstruments>
<CsScore>
i 1 0 3 .2 500 200
i 2 4 3 .2 500 200
e
</CsScore>
</CsoundSynthesizer>
