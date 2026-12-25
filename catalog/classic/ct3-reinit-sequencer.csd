<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-reinit-sequencer.csd: A Sequencer from reinit
; Aidan Collins. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; Aidan Collins
; 12.04, revised 2.25.05
; reinit table look up instrument.

garvb     init      0

          instr     1
; get score information
iamp      =         p4
ifnotes   =         p5
ifdyn     =         p6
ioct      =         8
imethp    =         p7  ; parameter value of pluck opcode
isndlvl   =         p8

irt       =         1   ; change this value to a <1 to speed up, > 1 to slow

; declicker
kenvc     linen     1, .01, p3, .01

; lookup length of tables
; The number at index 0 is the arbitrary set pattern length

inum      table     0, ifnotes
inumd     table     0, ifdyn

idxn      init      1
idxr      init      1

; make slow shallow pan around placement location
klfo      oscil     0.1, 0.2, 30
kpan      =         klfo + 0.7

; read other tables at rate of 1/length
kdxn      init      0
kdxd      init      0

kdxn      phasor    (1/inum)*(1/irt), 0
kdxd      phasor    (1/inumd)*(1/irt), 0

start:

; and just take an i rate of the phasors here

; need to do i() in a seperate step, was messing up first loop of cycle when i() was in another expression

intemp    =         i(kdxn)
idtemp    =         i(kdxd)

idxn      =         intemp*inum +1
idxd      =         idtemp*inumd +1

; get note
iprint    =         intemp
inote     table     idxn, ifnotes
icps      =         cpspch(inote+ioct)

; get dynamic table info
ilvl      table     idxd, ifdyn
ilvl      =         ilvl

; radomness for note env.
irand     random    .05, .2

; get gap time (rhythm)
itime     =         1*irt

          timout    0, itime, resume
          reinit    start

resume:

kline     line      icps*10, itime, icps*2
kenv      expseg    .0001, itime*0.05, ilvl, itime*0.9, ilvl, itime*0.05, .001
kenv2     expseg    .0001, itime*irand, ilvl, itime*(1-(2*irand)), ilvl, itime*irand, .001

ap        pluck     iamp*kenv, (icps), icps, 30, 3, imethp
ap2       pluck     iamp*kenv2, (icps*.5), icps*.99, 30, 3, imethp

ap        butterlp  ap, kline
ap2       butterlp  ap2, kline*2

garvb     =         (ap+ap2)*.2*kenvc*isndlvl

          outs      (ap+ap2)*0.5*kpan*kenvc, (ap+ap2)*0.5*(1-kpan)*kenvc
          endin

          instr     11

ar        nreverb   garvb, 4, 1

          outs      ar, ar

garvb     =         0

          endin
</CsInstruments>
<CsScore>
; note tables

f 61 0 8 -2 3 0.07 0.02 0.00 0 0 0 0
f 62 0 8 -2 3 0.07 0.00 0.02 0 0 0 0
f 63 0 8 -2 4 0.07 0.00 0.02 0.00 0 0 0

; dynamics
f 71 0 8 -2 3 1 1 1 0 0 0 0
f 72 0 8 -2 3 1 0.001 1 0 0 0 0
f 73 0 8 -2 4 1 0.001 1 0.001 0 0 0

; waveforms
f 30 0 4096 10 1
f 31 0 1024 9 1 3 0 3 1 0 9 .3333 180

; i start dur amp  note dyn meth  sndlvl
i 1 0     6   .854 61   71  0.001 .2
i . +     6   .    62   72  0.002 .3
i . +     8   .    63   73  0.003 .5

i 11 0 40
; f0 20000
</CsScore>
</CsoundSynthesizer>
