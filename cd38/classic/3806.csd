<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3806.csd: Fifty Attacks in One Second
; James Mobberley. From The Csound Book, CD-ROM chapter 38. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2                 ; FIFTY PIANO ATTACKS
          seed      p7
icount    =         0
while icount < p4 do
iwhere    =         icount/p4         ; 0 AT THE FIRST NOTE, 1 AFTER THE LAST
istart    =         p3*iwhere
ibeg      random    -12, 12           ; A DIFFERENT GLISSANDO EVERY TIME
iend      random    -12, 12
ipan      random    0, 1
ipan2     random    0, 1
; THE ATTACK SHARPENS: FROM A HAIRPIN TO A HARD EDGE
irise     =         .5-.49*iwhere
          event_i   "i", 3, istart, p5, ibeg, iend, irise, p6*(.4+.6*iwhere), ipan, ipan2
icount    =         icount+1
od
          endin

          instr     3                 ; ONE ATTACK, WITH LOSCIL
kpitch    linseg    p4, p3, p5
kenv      linseg    0, p3*p6, p7, p3*(1-p6), 0
asig      loscil    1, 220*semitone(kpitch), 4, 220
asig      =         asig*kenv
kpan      linseg    p8, p3, p9
          outch     1, asig*(1-kpan), 2, asig*kpan
          endin
</CsInstruments>
<CsScore>
f4   0  262144 1 "grand.flac" 0 0 0 ; PIANO, A3 (3.17 SECONDS)

; FIFTY ATTACKS OF .2 SECONDS IN ONE SECOND, TWICE
; ins  strt  dur  attacks  each  amp  seed
i 2    0     1    50       .2    .3   1
i 2    2     1    50       .2    .3   2

; THE FIRST ONE IN SLOW MOTION
; ins  strt  dur  attacks  each  amp  seed
i 2    4     6    50       .2    .5   1

; 500 ATTACKS IN 10 SECONDS
; ins  strt  dur  attacks  each  amp  seed
i 2    11    10   500      .3    .25  3
</CsScore>
</CsoundSynthesizer>
