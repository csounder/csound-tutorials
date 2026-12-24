<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-drummodel-808-kick.csd: Kick from a Ringing Filter
; Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1

ifrstart  =         p4
ifrend    =         p5
iattack   =         p6
idecay    =         p7
imult     =         p8

kfreq     expseg    ifrstart, 7, ifrstart, idecay, ifrend

kamp      linseg    0, 7-iattack, 0, iattack, 1, idecay, 0

aimp      mpulse    .9, 100

aflt      moogvcf   aimp, kfreq, 0.999

arms      =         aflt*imult*kamp

          outall    arms*.86

          endin
</CsInstruments>
<CsScore>
t 0 126

; Bass Drum

; instr time frstart attack   mult
;  number length frend  decay

i 1 0 20 200 10 0.01 0.3 20
i 1 1 .  .   .  .    .   .
i 1 2 .  .   .  .    .   .
i 1 3 .  .   .  .    .   .

i 1 4 . . . . . .
i 1 5 . . . . . .
i 1 6 . . . . . .
i 1 7 . . . . . .

i 1 8  . . . . . 20
i 1 9  . . . . . .
i 1 10 . . . . . .
i 1 11 . . . . . .

i 1 12 . 170 20 . 0.2 25
i 1 13 . .   .  . .   .
i 1 14 . .   .  . .   .
i 1 15 . .   .  . .   .

e
</CsScore>
</CsoundSynthesizer>
