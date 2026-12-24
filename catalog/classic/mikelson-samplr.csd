<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mikelson-samplr.csd: Marimba Drum Kit
; Hans Mikelson. From The Csound Catalog: Mikelson Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; SINGLE TRIGGER DRUM SAMPLES
          instr     3

idur      =         p3+p9
p3        =         p3+p9
iamp      =         p4
ifqc      =         cpspch(p5)
ibase     =         cpspch(8.09)
iwav      =         p6
iatk      =         p7
idcy      =         p8
irel      =         p9

kamp      linseg    0, iatk, 1, idur-iatk-idcy, 1, idcy, 0
asamp1    loscil    iamp, ifqc, iwav, ibase

          outs      asamp1*kamp, asamp1*kamp

          endin
</CsInstruments>
<CsScore>
f 1 0 0 1 "marimba.aif" 0 4 0
f 2 0 0 1 "marimba.aif" 0 4 0
f 3 0 0 1 "marimba.aif" 0 4 0
f 4 0 0 1 "marimba.aif" 0 4 0
f 5 0 0 1 "marimba.aif" 0 4 0

;   Sta Dur Amp  Pitch Wav Atk  Dcy Rel
i 3 0   .2  .381 8.09  1   .002 .1  .1
i 3 +   .   .405 .     2   .    .   .
i 3 .   .   .524 .     3   .    .   .
i 3 .   .   .381 .     2   .    .   .
i 3 .   .   .405 .     1   .    .   .
i 3 .   .   .428 .     2   .    .   .
i 3 .   .   .428 .     3   .    .   .
i 3 .   .   .428 .     2   .    .   .
i 3 .   .   .476 8.09  1   .002 .1  .1
i 3 .   .   .476 .     2   .    .   .
i 3 .   .   .595 .     3   .    .   .
i 3 .   .   .476 .     2   .    .   .
i 3 .   .   .476 .     1   .    .   .
i 3 .   .   .476 .     2   .    .   .
i 3 .   .   .595 .     3   .    .   .
i 3 .   .   .476 .     2   .    .   .
i 3 .   .   .476 8.09  1   .002 .1  .1
i 3 .   .   .476 .     2   .    .   .
i 3 .   .   .595 .     3   .    .   .
i 3 .   .   .381 .     2   .    .   .
i 3 .   .   .381 .     1   .    .   .
i 3 .   .1  .381 .     2   .    .   .2
i 3 .   .   .476 .     4   .    .   .
i 3 .   .2  .476 .     3   .    .   .1
i 3 .   .   .381 .     2   .    .   .
i 3 .   .   .476 8.09  1   .002 .1  .1
i 3 .   .1  .476 .     2   .    .   .2
i 3 .   .   .476 .     4   .    .   .
i 3 .   .   .595 .     3   .    .   .
i 3 .   .   .476 .     5   .    .   .
i 3 .   .2  .381 .     2   .    .   .1
i 3 .   .   .381 .     1   .    .   .
i 3 .   .1  .381 .     2   .    .   .2
i 3 .   .   .476 .     4   .    .   .
i 3 .   .2  .476 .     3   .    .   .1
i 3 .   .   .381 .     2   .    .   .
i 3 .   .   .476 8.09  1   .002 .1  .1
i 3 .   .1  .476 .     2   .    .   .2
i 3 .   .   .476 .     4   .    .   .
i 3 .   .   .595 .     3   .    .   .
i 3 .   .   .476 .     5   .    .   .
i 3 .   .   .381 .     2   .    .   .
i 3 .   .   .381 .     3   .    .   .
i 3 .   .   .381 .     1   .    .   .
i 3 .   .1  .381 .     2   .    .   .2
i 3 .   .   .476 .     4   .    .   .
i 3 .   .2  .476 .     3   .    .   .1
i 3 .   .   .381 .     2   .    .   .0
i 3 .   .   .381 8.07  1   .002 .1  .1
i 3 .   .1  .333 .     2   .    .   .2
i 3 .   .   .333 .     4   .    .   .
i 3 .   .   .405 .     3   .    .   .
i 3 .   .   .381 .     5   .    .   .
i 3 .   .   .333 .     2   .    .   .
i 3 .   .   .333 .     3   .    .   .
i 3 .   .   .333 .     1   .    .   .
i 3 .   .   .333 .     2   .    .   .
i 3 .   .   .357 .     4   .    .   .
i 3 .   .2  .357 .     3   .    .   .1
i 3 .   .   .333 .     2   .    .   .0
i 3 .   .   .476 8.09  1   .002 .1  .1
i 3 .   .1  .476 .     2   .    .   .2
i 3 .   .   .476 .     4   .    .   .
i 3 .   .   .595 .     3   .    .   .
i 3 .   .   .476 .     5   .    .   .
i 3 .   .   .381 .     2   .    .   .
i 3 .   .   .381 .     3   .    .   .
i 3 .   .   .381 .     1   .    .   .
i 3 .   .1  .381 .     2   .    .   .2
i 3 .   .   .476 .     4   .    .   .
i 3 .   .2  .476 .     3   .    .   .1
i 3 .   .   .381 .     2   .    .   .0
i 3 .   .   .381 8.07  1   .002 .1  .1
i 3 .   .1  .333 .     2   .    .   .2
i 3 .   .   .333 .     4   .    .   .
i 3 .   .   .405 .     3   .    .   .
i 3 .   .   .381 .     5   .    .   .
i 3 .   .   .333 .     2   .    .   .
i 3 .   .   .333 .     3   .    .   .
i 3 .   .   .333 .     1   .    .   .
i 3 .   .   .333 .     2   .    .   .
i 3 .   .   .357 .     4   .    .   .
i 3 .   .2  .357 .     3   .    .   .1
i 3 .   .   .333 .     2   .    .   .0
</CsScore>
</CsoundSynthesizer>
