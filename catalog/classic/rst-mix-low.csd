<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-mix-low.csd: The Low End: a Push and a Hole
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; The Low End: a Push and a Hole
; made for this library by Dr.B & Dr.C, December 2026
; More bass does not come from more of everything below 200 Hz. It comes from a push at one place,
; a hole a little above it, an even level, and a few overtones that tell the ear where the bass is.

          opcode    Level, k, aakk  ; how loud is it, in decibels? attack and release in milliseconds
a1, a2, katt, krel xin
kpeak     max_k     max(abs(a1), abs(a2)), 1, 1
kenv      init      0
ktime     =         (kpeak > kenv ? katt : krel)
kenv      =         kpeak + (kenv - kpeak) * exp(-ksmps * 1000 / (sr * max(ktime, .1)))
          xout      dbamp(kenv + .000001)
          endop

          opcode    Split, aa, ak   ; one sound becomes two bands. Added together, they are flat again
ain, kfreq xin
alow      butterlp  ain, kfreq
alow      butterlp  alow, kfreq
ahigh     butterhp  ain, kfreq
ahigh     butterhp  ahigh, kfreq
          xout      alow, ahigh
          endop

          instr     1
kpush     init      5               ; Push, in decibels, 0 to 12
kfreq     init      58              ; Push at, 30 to 120
khole     init      4               ; The hole above it, in decibels, 0 to 12
keven     init      .4              ; How even, 0 to 1
kgrit     init      .25             ; Overtones for small loudspeakers, 0 to 1
kmono     init      1               ; The bass stands in the middle, 0 to 1
aL, aR    diskin2   "mix-song.wav", 1, p2, 1
aL1, aLx  Split     aL, 180         ; the low end, and the rest
aR1, aRx  Split     aR, 180
amid      =         (aL1 + aR1) * .5
aside     =         (aL1 - aR1) * .5 * (1 - kmono)
klev      Level     amid, amid, 15, 140
kgain     =         limit((-20 - klev) * keven * .5, -12, 6) * limit((klev + 60) / 20, 0, 1)
amid      =         amid * interp(ampdb(kgain))
apush     eqfil     amid, kfreq, kfreq * .8, ampdb(kpush)
abite     butterhp  tanh(apush * 4) - tanh(apush * 1.2), 120
apush     =         apush + butterlp:a(abite, 900) * kgrit * .5
aLx       eqfil     aLx, 260, 200, ampdb(-khole) ; make room for the warmth, and not for the mud
aRx       eqfil     aRx, 260, 200, ampdb(-khole)
          outs      tanh(apush + aside + aLx), tanh(apush - aside + aRx)
          endin

          instr     2               ; the same music without the effect, to compare
aL, aR    diskin2   "mix-song.wav", 1, p2, 1
          outs      aL, aR
          endin
</CsInstruments>
<CsScore>
i 1 0    9.2
i 2 9.2  4.6
i 1 13.8 4.6
e
</CsScore>
</CsoundSynthesizer>
