<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; book-jurepw.csd: Pulse Width, One Period at a Time
; Luis Jure. From The Csound Catalog: Csound Book Authors. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; PWM.ORC
; luis jure
; 01/1998
          instr     1                                  ; PW MODULATED BY ENVELOPE

ifreq     =         p5
idur      =         1/ifreq
isamp     =         1/sr
krel      line      .9, p3, .5                         ; MOD ENVELOPE (CHANGE THIS TO YOUR TASTE)
kenv      linseg    0, p3*.1, p4, p3*.7, p4, p3*.2, 0  ; AMP ENVELOPE (id.)
cicle:
ir        =         i(krel)
ipos      =         idur*ir
ineg      =         idur-ipos
a1        linseg    1, ipos, 1, isamp, -1, ineg, -1
          timout    0, idur, label
          reinit    cicle
label:
          outall    a1*kenv
          endin

          instr     2                                  ; PW MODULATED BY LFO

ifreq     =         p5                                 ; FUNDAMENTAL PITCH
idur      =         1/ifreq
isamp     =         1/sr
idpth     =         p6                                 ; MODULATION DEPTH - VARY BETWEEN 0 (NO MOD) AND .5
ifr       =         p7                                 ; MODULATION FREQUENCY

klfo      oscil     idpth, ifr, 1
krel      =         .5 + klfo
kenv      linseg    0, p3*.1, p4, p3*.7, p4, p3*.2, 0

cycle:
ir        =         i(krel)
ipos      =         idur*ir
ineg      =         idur-ipos
a1        linseg    1, ipos, 1, isamp, -1, ineg, -1
          timout    0, idur, label
          reinit    cycle

label:
          outall    a1*kenv
          endin
</CsInstruments>
<CsScore>
; PWM.SCO

f 1 0 1024 9 .5 1 0

i 1 0 3 .854 150
i 2 4 4 .854 150 0  1
i 2 + . .    .   .2 3
i 2 . . .    .   .3 2
i 2 . . .    .   .4 1.5
</CsScore>
</CsoundSynthesizer>
