<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-suppressed-memory.csd: Suppressed Memory
; Choi. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gadrysig  init      0

          instr     001
idur      =         p3
iamp      =         ampdb(p4)
ifrq      =         cpspch(p5)
iatk      =         p6
irel      =         p7
ivibdel   =         p8
imoddpt   =         p9
imodfrq   =         p10
iharm     =         p11
iwetamt   =         p12
idryamt   =         1-p12
kenv      linen     iamp+10, iatk, idur, irel
kvibenv   linseg    0, ivibdel, 1, idur-ivibdel, .3
klfo      oscil     kvibenv*imoddpt, imodfrq, 1
asig      buzz      kenv, ifrq+klfo, iharm, 1
gadrysig  =         gadrysig + asig*iwetamt
          outall    (asig*idryamt)/8623
          endin

          instr     002

kband     line      p5, p3, p6
aenv      linseg    0, p3*.01, 1, p3*.8, .6, 1.2, 0
anoise    rand      p4
abp       butterbp  anoise, 329.628, kband
          outall    (abp*aenv)/8623
          endin

          instr     003
idur      =         p3
iamp      =         ampdb(p4)
ifrq      =         cpspch(p5)
ifun      =         p6
iatk      =         p7
irel      =         p8
iatkfun   =         p9
index1    =         p10
index2    =         p11
iwetamt   =         p12
idryamt   =         1-p12
kenv      envlpx    iamp, iatk, idur, irel, iatkfun, .7, .01
kmodswp   expon     index1, idur, index2
kbuzswp   expon     20, idur, 1
asig3     foscil    kenv, ifrq, 1, 1, kmodswp, ifun
asig2     buzz      kenv, ifrq*.99, kbuzswp+1, ifun
asig1     pluck     iamp*.5, ifrq*.5, ifrq, 0, 1
gadrysig  =         gadrysig + (asig1+asig2+asig3)*iwetamt
amix      =         asig1+asig2+asig3
          outall    (amix*idryamt)/8623
          endin

          instr     004
iamp      =         ampdb (p4)
ifrq      =         cpspch (p5)
agrain    grain     iamp, ifrq, 55, iamp, 10, .05, 1, 3, 1
          outall    agrain/8623
          endin

          instr     005
irevtime  =         p4
areverb   reverb    gadrysig, irevtime
          outall    (areverb+gadrysig)/8623
gadrysig  =         0
          endin
</CsInstruments>
<CsScore>
; Function  1 uses the GEN10 subroutine to compute a sine wave

f 1 0 4096 10 1
f 3 0 4097 20 2 1
f 9 0 513 5 .001 128 .8 128 .6 256 1
f 10 0 513 5 .01 64 1 64 .5 64 .99 64 .6 64 .98 64 .7 64 .97 32 .8 32 1

; ins st dur amp frq  atk  rel lfodel lfodpth lfofrq harm1 reverb_amt
i 1   0  12  67  5.04 1.5  2.3 2      2.2     5.2    8     0
i 1   0  12  63  5.07 .9   2.4 1.5    2       6      5     0
i 1   0  12  65  5.11 2.01 2.5 .18    2.4     5      5     0
i 1   0  12  62  5.04 2.4  2.3 1.6    2.3     5.6    7     0
i 1   15 12  67  5.04 1.5  2.3 2      2       5.2    5     0
i 1   15 12  62  5.07 .9   2.4 1.5    2.1     6      5     0
i 1   15 12  64  5.11 1.81 2.5 .18    2       5      6     0
i 1   15 12  63  6.04 2.4  2.3 2.6    2.3     5.6    7     0
i 1   30 12  67  5.04 1.5  2.3 2      2.2     5.2    8     0
i 1   30 12  63  5.07 .9   2.4 1.5    2       6      5     0
i 1   30 12  65  5.11 2.01 2.5 .18    2.4     5      5     0
i 1   30 12  62  5.04 2.4  2.3 1.6    2.3     5.6    7     0

; ins st dur amp  xmin xmax
i 2   27 13  1750 0    667

; ins st dur amp frq  fun atk rel atkfun indx1 indx2 reverb_amt
i 3   0  32  45  4.07 1   10  6   10     10    60    .75
i 3   30 10  46  3.11 1   11  10  10     10    60    .75

; ins st dur amp frq

; ins st dur rt60
i 5   0  36  2
</CsScore>
</CsoundSynthesizer>
