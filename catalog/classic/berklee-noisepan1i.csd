<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-noisepan1i.csd: Gliding Noise
; Olivier Karfis. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; pan noise instrument 1

          instr     1

istrtnote =         cpspch(p4)
igliss    =         p5
inote     =         cpspch(p6)
iptchstrt =         inote-istrtnote
kbw       =         p7
istrtpos  =         p8
ipantime  =         p9
istereopos =         p10
iamp      =         ampdbfs(p11)
irvgain   =         p12

kcfs      line      iptchstrt, igliss, 0            ; PITCH GLISSANDO
kloca     line      istrtpos, ipantime, istereopos  ; START TIME IN
anoise    rand      10000
apitch    reson     anoise, inote-kcfs, kbw, 1      ; RESON FILTER PITCH AND BW
afin      gain      apitch, iamp

          outs      afin*kloca, afin*(1-kloca)
garvsig   =         afin*p12

          endin

          instr     99                              ; STEREO REVERB INSTRUMENT

garvbsig  init      0

idur      =         p3
irvbtime  =         p4

asig      reverb    garvbsig, irvbtime
          outs      asig, asig
          endin
</CsInstruments>
<CsScore>
; noisepani2.sco with reverb

f 1 0 1024 10 1

; ins strt dur ipchstrt igliss inote kbw istrtpos ipantime istereopos iamp  revsend
i 1   0    2   4.0      2      10.0  20  0.1      1        0.5        -24.9 .5
i 1   2.   3   3.0      3      3.7   20  1        2.5      0.5        -24.9 .
i 1   5.2  6   8.0      5      6.0   5   1        6        0.1        -24.9 .
i 1   11.3 1   5.0      .5     3.0   20  .1       1        1          -24.9 .
i 1   12.4 5   5.7      4      5.9   10  1        5        .1         -24.9 .

; ins strt dur rvbtime
i 99  0    20  4.0
e
</CsScore>
</CsoundSynthesizer>
