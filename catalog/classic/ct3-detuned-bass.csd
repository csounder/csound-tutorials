<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-detuned-bass.csd: Detuned Bass
; René Nyffenegger. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1
ifrq      init      cpspch(p5)
ilen      init      p3
iamp      init      p4

k2        expseg    3000, 0.08, 9000, ilen, 1

ksweep    =         k2-3000

a1        oscil     iamp*0.40, ifrq*0.998-.12, 1
a2        oscil     iamp*0.40, ifrq*1.002-.12, 2
a3        oscil     iamp*0.40, ifrq*1.002-.12, 1
a4        oscil     iamp*0.70, ifrq-.24, 2

aall      =         a1+a2+a3+a4
a6        butterlp  aall, ksweep
a8        butterlp  a6, ksweep
a9        butterhp  a8, 65
a10       butterhp  a9, 65
a11       butterlp  a10, 1000
asig      linen     a11, p6, ilen, p7
          outall    asig
          endin
</CsInstruments>
<CsScore>
f 1 0 2048 10 1 1 1 1 .7 .5 .3 .1  ; pulse
f 2 0 1024 10 1

i 1 0 .4     .9 5.00 .02 .01
i 1 + .      .  5.02 .   .
i 1 + .26667 .  5.04 .   .
i 1 + .26667 .  5.05 .   .
i 1 + .26667 .  5.07 .   .
</CsScore>
</CsoundSynthesizer>
