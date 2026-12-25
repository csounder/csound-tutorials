<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-seidel-trichords.csd: Trichords
; Dave Seidel. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sine
giSin     =         ftgen(1, 0, 2^19, 10, 1)

; array of transposition values
gktrans[] init      3
          instr     1999  ; the end
          event_i   "e", 0, 180
          endin

          instr     Player
idur      =         p3    ; duration
iamp      =         ampdb(p4) ; amplitude
ifn       =         p5    ; function table number
kfreq     =         p6    ; frequency
ipan      =         p7    ; pan (0 to 1)
irise     =         p8    ; env rise
ifall     =         p9    ; env fall
irange    =         p10   ; range (+/-)
irate     =         p11   ; rate
iidx      =         p12   ; transposition index

          seed      (0)
kenv      =         linen(iamp, irise, idur, ifall)
krnd      =         trandom(metro:k(rnd(irate)), 0-irange, irange)
aout      =         poscil3(kenv, (kfreq * gktrans[iidx]) + krnd, ifn)
aLeft, aRight pan2      aout, ipan
          outs      aLeft, aRight
          endin

          instr     Transposer
iidx      =         p4    ; transposition index
krate     =         p5    ; rate
ilo       =         p6    ; lower limit of transposition range
ihi       =         p7    ; upper limit of transposition range

          seed      (0)
kfreq     =         trandom(metro(krate), ilo, ihi)
gktrans[iidx] =         kfreq
          endin
</CsInstruments>
<CsScore>
i 1999 0 180  ; stops after 180 seconds
; middle pitch
;                                           pan  rise fall rng  rate
i "Player" 0 86400 -17 1 240 0.5 4 4 0.5 0.15 0
i "Player" 0 .     .   . .   .   . . .   .    .
i "Player" 0 .     .   . .   .   . . .   .    .

; high pitch
i "Player" 0 . -22 1 462.857143 0.3 . . 1.5 0.2 1
i "Player" 0 . .   . .          .   . . .   .   .
i "Player" 0 . .   . .          .   . . .   .   .

; low pitch
i "Player" 0 . -15 1 124.444444 0.7 . . 0.2 0.1 2
i "Player" 0 . .   . .          .   . . .   .   .
i "Player" 0 . .   . .          .   . . .   .   .

; middle
i "Transposer" 0 86400 0 0.05 0.935484 1.068966

; high
i "Transposer" 0 . 1 0.07 . .

; low
i "Transposer" 0 . 2 0.03 . .
</CsScore>
</CsoundSynthesizer>
