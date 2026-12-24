<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-king5.csd: Four Buzzes in a Chorus
; King. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1
kamp1     line      ampdbfs(p5), p3, 0
kamp2     line      0, p3, ampdbfs(p5)
as1a      oscil     20, cpspch(p4), 1
as1b      oscil     20, cpspch(p4)*1.4987, 2
as1c      delay     as1b, .02
as1       =         as1a+as1c
at1       atone     as1, cpspch(p4)
as2a      oscil     20, cpspch(p4)*1.4987, 2
as2b      oscil     20, cpspch(p4), 1
as2c      delay     as2a, .025
as2       =         as2a+as2c
at2       atone     as2, cpspch(p4)
ab1a      gbuzz     20, at1, 5, 0, 1, 1
ab1b      gbuzz     20, at1, 5, 0, 1, 2
ab1       delay     ab1b, .015
aport1    tone      ab1, 100
ab2a      gbuzz     20, at1, 5, 0, 1, 1
ab2b      gbuzz     20, at2, 5, 0, 2, 2
ab2       delay     ab2b, .03
aport2    tone      ab2, 100
ag1       gain      aport1, kamp2
ag2       gain      aport2, kamp1
add       oscil     20, 1/cpspch(p4), 1
addp      =         add+50
av1       vdelay    ag1, addp, 100
av2       vdelay    ag2, addp, 200
asuml     =         ag1+av1
asumr     =         ag2+av2
          outs      asuml, asumr
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 10 5 7 4 5 3 4 2 4 1 4
f 2 0 8192 10 1 9 1 7 1 5 1 3 1 1
t 0 150
i 1 0   3 7.02 -45
i 1 .5  4 7.06 -46
i 1 .6  5 6.09 -47
i 1 .75 6 6.06 -48
i 1 2   . 8.02 -48
i 1 2.5 . 5.06 -44
i 1 0   3 6.09 -49
i 1 4   4 7.01 -48
i 1 6   6 7.02 -45
</CsScore>
</CsoundSynthesizer>
