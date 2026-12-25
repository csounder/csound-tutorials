<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-bell-in-the-mist.csd: Bells and Grains, 2001
; Greg Rippin. From The Csound Catalog: Books, Concerts and Workshops. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Greg Rippin
; NYU
; 3/20/01

; dedicated reverb for bell instrument (4)
garvbl    init      0
garvbr    init      0

          instr     4                                           ; based on Risset bell instrument
idur      =         p3
iamp      =         p4
ifrq      =         cpspch(p5)
ipan      =         p6
klfoc     linseg    0, idur*.25, 0, idur*.25, iamp*.002, idur*.5, iamp*.001 ; lfo delay control
klfot     oscil     klfoc, 6, 3                                 ; tremelo lfo
klfov     oscil     klfoc*.1, ifrq*.01, 3                       ; vibrato lfo
kenv      oscil     iamp, 1/idur, 8
asig      oscil     kenv+klfot, ifrq+klfov, 3
aoutl     =         asig*ipan
aoutr     =         asig*(1-ipan)
          outs      aoutl/32768, aoutr/32768
garvbl    =         garvbl+(.1*aoutl)
garvbr    =         garvbr+(.1*aoutr)
          endin

          instr     5                                           ; drone
idur      =         p3
iamp      =         p4
ifrq      =         p5
igrndur   =         .1
kenv      oscil     1, 1/idur, 7
kfrq      linseg    ifrq, idur/3, ifrq, idur/6, 1.1*ifrq, idur/6, ifrq, idur/3, ifrq
; left channel
agrainl   grain     iamp*kenv, kfrq, 2000*kenv, 1000, 40*kenv, igrndur, 3, 7, igrndur*2
anoisel   rand      2*iamp*kenv
afiltl    butterbp  anoisel, kfrq, 200
addl      =         (agrainl + afiltl)
; right channel
agrainr   grain     iamp*kenv, kfrq*1.01, 2000*kenv, 1000, 40*kenv, igrndur, 3, 7, igrndur*2
anoiser   rand      iamp*kenv
afiltr    butterbp  anoiser, kfrq, 200
addr      =         (agrainr + afiltr)
          outs      addl/32768, addr/32768
          endin

          instr     6                                           ; wash
idur      =         p3
iamp      =         p4
ifrq      =         cpspch(p5)
kenv      expseg    .001, .2*idur, 1, .05*idur, 1, .75*idur, .001
koct      linseg    0, idur*.1, 0, idur*.8, 6, idur*.1, 6
kfrq      expseg    .9*ifrq, .1*idur, ifrq, .8*idur, ifrq, .1*idur, .8*ifrq
kpan      line      0, idur, 1
ain       fof       15000*kenv, 100, kfrq, koct, 20, .01, .02, .007, 5, 3, 9, idur
afilt     butterlp  ain, ifrq*.85
          outs      (afilt*kpan)/32768, (afilt*(1-kpan))/32768
          endin

          instr     99                                          ; dedicated verb for bell
arvbl     reverb    garvbl, 3
arvbr     reverb    garvbr, 3.1
          outs      arvbl/32768, arvbr/32768
garvbl    =         0
garvbr    =         0
          endin
</CsInstruments>
<CsScore>
; Greg Rippin
; NYU
; 3/20/01

f 3 0 4096 10 1  ; sinewave
f 7 0 4097 20 2 1  ; grain window
f 8 0 512 5 1 512 .00097  ; envelope from Risset's bell instrument
f 9 0 1024 19 .5 .5 270 .5  ; sigmoid for fof grain envelopes

; dedicated reverb for bell
; start dur
i 99 0 40

; drone start dur amp frq
i 5     0     40  5   100

; l bell start  dur  amp  frq pan
i 4 15 10 15000 7.02 .5
i . 19 10 .     .    .
i . 23 10 .     .    .
i . 27 10 .     .    .
i . 31 10 .     .    .
i . 35 10 .     .    .
i . 39 1  .     .    .

; wash start dur amp  frq
i 6    24    8   8000 7.08
i .    28.5  5   .    7.093
i .    29.5  5   .    7.06
i .    30    5   .    8.06
i .    37    8   .    7.08

; bell   start  dur  amp  frq pan beat voice
</CsScore>
</CsoundSynthesizer>
