<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-drummodel-snare.csd: Snare with Its Own Rhythm
; Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     3

; snare

idur      =         p3
iamp      =         p4
ipulse    =         p5
ienv      =         p6
ienv2     =         p7
irhytable =         p8
ipan      =         p9

; NOISE

asound    rand      1

; filternoise

as1       butterbp  asound, 210, 55

; one envelope (usually sharp for noise)

kenv2     phasor    ipulse
kenv2     table     kenv2*ftlen(ienv2), ienv2

; mix signals

asound    =         as1*.9 + asound*.8*kenv2

; another envelope

kenv      phasor    ipulse
kenv      tablei    kenv*ftlen(ienv), ienv

; GET RHYTHMS

krhythm   phasor    ipulse/ftlen(irhytable)
krhythm   table     krhythm*ftlen(irhytable), irhytable

; MIX SIGNAL

asound    =         asound*kenv*krhythm*iamp

; PANNING

aL        =         asound*ipan
aR        =         asound*(1-ipan)

          outs      aL/32768, aR/32768

          endin
</CsInstruments>
<CsScore>
; envelopes

f 10 0 2048 7 0 10 1 700 0
f 11 0 2048 5 .01 3 1 445 .01 1400 .01

; rhythm

f 33 0 16 2 0 0 1 0 0 1 0 1 0 0 1 0 0 1 1 0

; in star dur amp   pulse env1 env2 rhythm pan
i 3  0    8   28000 8     10   11   33     .3
</CsScore>
</CsoundSynthesizer>
