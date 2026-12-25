<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-phaser-from-allpass.csd: Phaser from All-Pass Filters
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    AP, a, akk
          setksmps  1
asig, kfr, kbw xin
ad[]      init      2
kR        =         exp(-3.1415927*kbw/sr)
kw        =         2*cos(kfr*2*3.1415927/sr)
kR2       =         kR*kR
aw        =         asig + kR*kw*ad[0] - kR2*ad[1]
ay        =         aw - (kw/kR)*ad[0] + (1/kR2)*ad[1]
ad[1]     =         ad[0]
ad[0]     =         aw
          xout      ay
          endop

          opcode    Phaser, a, akkkk
as, kfr, kmin, kmax, kQ xin
km        =         kmin < kmax ? kmin : kmax
kmx       =         kmax > kmin ? kmax : kmin
km        =         km > 0 ? km : 0
kmx       =         kmx < sr/2 ? kmx : sr/2
kwdth     =         kmax/4 - km
kmd       oscili    kwdth, kfr
kmd       =         km + (kmd + kwdth)/2
as1       AP        as, kmd, kmd/kQ
as2       AP        as1, kmd*2, kmd*2/kQ
as3       AP        as2, kmd*4, kmd*4/kQ
          xout      as3+as
          endop

          instr     1
kcps      =         cpsmidinn(p4)
asig      =         vco2:a(.25, kcps)+vco2:a(.2, kcps*1.5)
asig      =         linenr:a(asig, .05, .3, .01)
aph       Phaser    asig, p5, p6, p7, p8
          outall    (aph*.35)*.72
          endin
</CsInstruments>
<CsScore>
i 1 0 7 45 .25 100 8000  1.5
i 1 7 8 38 .1  60  12000 4
e
</CsScore>
</CsoundSynthesizer>
