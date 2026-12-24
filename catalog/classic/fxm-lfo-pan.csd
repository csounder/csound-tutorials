<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-lfo-pan.csd: A Pulse That Moves
; Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvb     init      0

          instr     141  ; lfo pan - am pulser
idur      =         p3
iamp      =         ampdb(p4)
ifrq      =         cpspch(p5)
ifun      =         p6
iatk      =         p7
irel      =         p8
iatkfun   =         p9
imodpth   =         p10
imodfrq   =         p11
imodfun   =         p12
ipanfrq   =         p13
irvbsnd   =         p14
kenv      envlpx    iamp, iatk, idur, irel, iatkfun, .7, .01
kpan      oscil     .5, ipanfrq, 1
klfo      oscil     imodpth, imodfrq, imodfun
asig      oscil     klfo*kenv, ifrq, ifun
kpanlfo   =         kpan+.5
          outs      (asig*kpanlfo)/13107, (asig*(1-kpanlfo))/13107
garvb     =         garvb+(asig*irvbsnd)
          endin

          instr     199
idur      =         p3
irvbtim   =         p4
ihiatn    =         p5
arvb      nreverb   garvb, irvbtim, ihiatn
          outs      arvb/13107, arvb/13107
garvb     =         0
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1
f 2 0 4096 10 1 .5 .333 .25 .2 .166 .142 .125 .111 .1 .09 .083 .076 .071 .066 .062
; f3  0 4097 20   2  1
f 9 0 513 5 .001 128 .8 128 .6 256 1
; f16 0 513 7 0 256 1 256  0
f 17 0 513 7 0 10 1 246 1 10 0 246 0
; f18 0 513 7 0 10  1  502 0

;     st dur rvbtim hfroll
i 199 0  18  2      .8
; ins strt dur amp frq  fn atk rel atkfun modpth modfrq modfun panfrq rvbsnd
i 141 0    6   80  8.09 2  .01 .01 9      1      4      17     1      .1
i 141 6    6   70  7.09 2  .01 .01 9      1      8      17     .5     .1
i 141 12   6   70  7.09 2  .01 .01 9      1      12     17     .25    .1
</CsScore>
</CsoundSynthesizer>
