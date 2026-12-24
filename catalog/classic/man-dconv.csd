<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-dconv.csd: Noise through a Changing Table
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
itable    init      1
iseed     init      .6
isize     init      ftlen(itable)
kfq       line      1, p3, 10

kout      randi     1, kfq, 0*.001+iseed, 1
          tablew    kout, 0, itable
kout      randi     1, kfq, 1*.001+iseed, 1
          tablew    kout, 1, itable
kout      randi     1, kfq, 2*.001+iseed, 1
          tablew    kout, 2, itable
kout      randi     1, kfq, 3*.001+iseed, 1
          tablew    kout, 3, itable
kout      randi     1, kfq, 4*.001+iseed, 1
          tablew    kout, 4, itable
kout      randi     1, kfq, 5*.001+iseed, 1
          tablew    kout, 5, itable
kout      randi     1, kfq, 6*.001+iseed, 1
          tablew    kout, 6, itable
kout      randi     1, kfq, 7*.001+iseed, 1
          tablew    kout, 7, itable
kout      randi     1, kfq, 8*.001+iseed, 1
          tablew    kout, 8, itable
kout      randi     1, kfq, 9*.001+iseed, 1
          tablew    kout, 9, itable
kout      randi     1, kfq, 10*.001+iseed, 1
          tablew    kout, 10, itable
kout      randi     1, kfq, 11*.001+iseed, 1
          tablew    kout, 11, itable
kout      randi     1, kfq, 12*.001+iseed, 1
          tablew    kout, 12, itable
kout      randi     1, kfq, 13*.001+iseed, 1
          tablew    kout, 13, itable
kout      randi     1, kfq, 14*.001+iseed, 1
          tablew    kout, 14, itable
kout      randi     1, kfq, 15*.001+iseed, 1
          tablew    kout, 15, itable

asig      rand      .305, .5, 1
asig      butlp     asig, 5000
asig      dconv     asig, isize, itable

          outall    asig *.5
          endin
</CsInstruments>
<CsScore>
f 1 0 16 10 1
i 1 0 10
e
</CsScore>
</CsoundSynthesizer>
