<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-pdclip.csd: Phase Distortion Clip
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; test instrument for pdclip opcode
          instr     3

idur      =         p3
iamp      =         p4
ifreq     =         p5
ifn       =         p6

kenv      linseg    0, .05, 1.0, idur - .1, 1.0, .05, 0
aosc      oscil     1.0, ifreq, ifn

kmod      expseg    0.00001, idur, 1.0
aout      pdclip    aosc, kmod, 0.0, 1.0

          outall    kenv*aout*iamp
          endin
</CsInstruments>
<CsScore>
f 1 0 16385 10 1
f 2 0 16385 10 1 .5 .3333 .25 .5

; pdclipped sine wave
i 3 0 3 .458 440 1
i 3 + 3 .458 330 1
i 3 + 3 .458 220 1
s

; pdclipped composite wave
i 3 0 3 .458 440 2
i 3 + 3 .458 330 2
i 3 + 3 .458 220 2
e
</CsScore>
</CsoundSynthesizer>
