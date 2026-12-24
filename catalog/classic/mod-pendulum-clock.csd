<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-pendulum-clock.csd: Spinning Pendulum around a Clock
; Takahiko Tsuchiya. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Spinning Pendulum around Clock v01
; Takahiko Tsuchiya, Summer 2011
; Please be warned that the scanned synth in this piece is not completely stable.
; Your headphones / speakers may explode.

; global variables
gitempo   =         20
garvbl    init      0
garvbr    init      0
gadlyl    init      0
gadlyr    init      0
          turnon    21
          turnon    22

; f-tables
ginitp    ftgen     1, 0, 128, 7, 0, 64, 1, 64, 0
gintvl    ftgen     2, 0, 128, -7, 0, 128, 0
gimass    ftgen     3, 0, 128, -7, 1, 128, 1
gicntf    ftgen     4, 0, 128, -7, 0, 128, 2
gidamp    ftgen     5, 0, 128, -7, 1, 128, 1
gitrjc    ftgen     6, 0, 128, -5, .001, 128, 128
gispmt1   ftgen     7, 0, 16384, -23, "128-string"
gispmt2   ftgen     8, 0, 16384, -23, "128-stringcircular"
gisine    ftgen     9, 0, 4096, 10, 1
gisaw     ftgen     10, 0, 4096, 7, -1, 4096, 1
gibisq    ftgen     11, 0, 512, 7, -1, 256, -1, 0, 1, 256, 1

; instruments
          instr     1999           ; the end
          event_i   "e", 0, 45
          endin

          instr     1              ; scanned synth harm voices
irate     =         rnd(.05)+.005
kmass     =         2
kstfev    expseg    1, rnd(.3), rnd(1), rnd(1)+10, 2
kstiff    =         0.1            ; irate*kmass*kstfev
kcntrf    =         0.1            ; irate*kmass*rnd(1)
kdamp     =         -0.01
ileft     =         .1
iright    =         .5
kx        =         0
ky        =         0
ain       =         0
idisp     =         0
          scanu     1, irate, 2, 3, 7, 4, 5, kmass, kstiff, kcntrf, kdamp, ileft, iright, kx, ky, ain, idisp, 1
          scanu     1, irate, 2, 3, 8, 4, 5, kmass, kstiff, kcntrf, kdamp, ileft, iright, kx, ky, ain, idisp, 2

iamp      =         ampdbfs(0)
kaenv     madsr     2, 0, 1, .5
iampsc    =         p6
kamp      =         iamp*kaenv*iampsc
ifrq1     =         cpspch(p4)
ifrq2     =         cpspch(p5)
idur      =         (p3*60/gitempo/2)/2 - 0.2
itransit  =         p3*60/gitempo * .02
klfoamp   =         .2
klfo      oscil     klfoamp, .5, 9
kfrq      expseg    ifrq1, idur, ifrq1, itransit, ifrq2, idur, ifrq2
asig1     scans     kamp, kfrq+klfo, 6, 1
asig2     scans     kamp, kfrq+klfo, 6, 2

ilpfqcnt  =         400+rnd(100)
klpev     madsr     1, .5, .7, 1
klpflw    =         p4-7
klplfo    oscil     .1, .15, 9
klpfrq    =         ilpfqcnt*klpev*klpflw*(klplfo+1)
asig1     butlp     asig1, klpfrq
asig2     butlp     asig2, klpfrq
asig1     butlp     asig1, klpfrq
asig2     butlp     asig2, klpfrq

kbrfrq    =         450
kbrbd     =         600
asig1     butbr     asig1, kbrfrq, kbrbd
asig2     butbr     asig2, kbrfrq, kbrbd

ipan      =         rnd(1)
kpan      expseg    ipan, p3*60/gitempo, 1-ipan
asig1     clip      asig1, 0, 32767
asig2     clip      asig2, 0, 32767
          outs      asig1*kpan, asig2*(1-kpan)

idlysnd   =         .8
gadlyl    =         gadlyl + (asig1*idlysnd)
gadlyr    =         gadlyr + (asig2*idlysnd)
irvbsnd   =         .9
garvbl    =         garvbl + (asig1*irvbsnd)
garvbr    =         garvbr + (asig2*irvbsnd)
          endin

          instr     4              ; bass
kgain     =         ampdbfs(-30)
kampenv   madsr     8, 0, 1, 8
kalfo     oscil     0.3, .1, 9
kamp      =         kgain * kampenv*(kalfo+1)
ifrq      =         cpspch(p4)
idetune   =         1.005
asig1     oscil     kamp, ifrq/idetune, 10
asig2     oscil     kamp, ifrq*idetune, 10
asig3     oscil     kamp, ifrq/2, 9
asig1     =         asig1 + asig3
asig2     =         asig2 + asig3

ilpfq     =         450
klpev     madsr     1.5, .5, .7, 1
asig1     butlp     asig1, ilpfq*klpev
asig2     butlp     asig2, ilpfq*klpev
asig1     butlp     asig1, ilpfq*klpev
asig2     butlp     asig2, ilpfq*klpev

asig1     clip      asig1, 0, 32767
asig2     clip      asig2, 0, 32767
          outs      asig1, asig2

idlysnd   =         .8
gadlyl    =         gadlyl + (asig1*idlysnd)
gadlyr    =         gadlyr + (asig2*idlysnd)
irvbsnd   =         .8
garvbl    =         garvbl + (asig1*irvbsnd)
garvbr    =         garvbr + (asig2*irvbsnd)
          endin

; effects
          instr     21             ; delay
ilpt      =         60/gitempo*.1  ; delay time (cycle)
irvbt     =         10             ; feedback
adly1     comb      gadlyl, irvbt, ilpt
adly2     comb      gadlyr, irvbt, ilpt
adly1     clip      adly1, 0, 32767
adly2     clip      adly2, 0, 32767
          outs      adly1, adly2
gadlyl    =         0
gadlyr    =         0

isndrvb   =         0
garvbl    =         garvbl + (adly1*isndrvb)
garvbr    =         garvbr + (adly2*isndrvb)
          endin

          instr     22             ; verb
arvb1, arvb2 freeverb  garvbl, garvbr, .95, .1
arvb1     clip      arvb1, 0, 32767
arvb2     clip      arvb2, 0, 32767
          outs      arvb1, arvb2
garvbl    =         0
garvbr    =         0
          endin
</CsInstruments>
<CsScore>
; f0 99
t 0 20  ; BPM

; dur pitch1 pitch2 amp
i 1 0 0  8.12 8.11 0
i . + .
i . . 2  .    .    .5
i . . 1  .    .    .8
i . . 1  .    .    <
i . . 2  .    .    1
i . . 3  .    .    <
i . . 5
i . . 8
i . . 13 .    .    .5
i . . 8  .    .    <
i . . 5
i . . 3
i . . 2  8.11 8.12
i . . 1  .    .    1
i . . 1  .    .    <
i . . 2
i . . 3
i . . 5
i . . 8
i . . 13 .    .    .6

i 1 0 0  8.07 8.08 0
i . + .
i . . 5  .    .    .06
i . . 3  .    .    <
i . . 2
i . . 1  .    .    .7
i . . 1  .    .    <
i . . 2
i . . 3  .    .    .9
i . . 5  .    .    <
i . . 8
i . . 13 .    .    .5
i . . 8  8.08 8.07 <
i . . 5
i . . 3
i . . 2
i . . 1  .    .    1
i . . 1
i . . 2
i . . 3
i . . 5
i . . 8

i 1 0 0  8.04 8.03 0
i . + .
i . . 13 .    .    .6
i . . 8  .    .    <
i . . 5
i . . 3
i . . 2
i . . 1  .    .    .9
i . . 1  .    .    <
i . . 2
i . . 3
i . . 5  .    .    .5
i . . 8  .    .    <
i . . 13 9.03 9.04 .7
i . . 8  .    .    <
i . . 5
i . . 3
i . . 2  .    .    .9
i . . 1
i . . 1
i . . 2
i . . 3

i 4    0 0  1.00
i .    + .
i .    . 11 7.12
i .    . .  7.08
i .    . .  7.04
i .    . .  6.12
i .    . .  6.08
i .    . .  6.04
i .    . .  6.00
i 1999 0 45  ; stops after 45 seconds
</CsScore>
</CsoundSynthesizer>
