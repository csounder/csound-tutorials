<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-mix-tilt.csd: Balance: Eight Bands and a Straight Line
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Balance: Eight Bands and a Straight Line
; made for this library by Dr.B & Dr.C, December 2026
; On an analyzer, a good mix falls by about 4.5 decibels in each octave. Bands that grow wider
; with the frequency collect 3 of these again, so 1.5 remain. This equalizer measures eight bands, compares them with such a line, and moves very slowly towards it.

giFreq    ftgen     0, 0, -8, -2, 60, 120, 250, 500, 1000, 2000, 4000, 8000

          opcode    Bands, aakk, aaakkkkkio        ; one band: measure it, correct it, and call the next one
aL, aR, ain, kamount, kslope, kmean, kshift, ktime, ibands, inum xin
ifreq     table     inum, giFreq
aband     butterbp  ain, ifreq, ifreq * .7
klev      rms       aband
klev      port      klev, .4
kdb       =         dbamp(klev + .00001)
kline     =         kmean - kslope * (inum - 3.5)  ; what this band should be
kwant     =         (kdb > -70 ? limit((kline - kdb) * kamount, -9, 9) : 0)
kgain     portk     kwant, ktime
aoL       eqfil     aL, ifreq, ifreq * .7, ampdb(kgain - kshift)
aoR       eqfil     aR, ifreq, ifreq * .7, ampdb(kgain - kshift)
ksum      =         kdb
kgains    =         kgain
          if inum < ibands - 1 then
aoL, aoR, kmore, kmoreg Bands     aoL, aoR, ain, kamount, kslope, kmean, kshift, ktime, ibands, inum + 1
ksum      +=        kmore
kgains    +=        kmoreg
          endif
          xout      aoL, aoR, ksum, kgains
          endop

          instr     1
kamount   init      .8                             ; How far towards the line, 0 to 1
kslope    init      1.5                            ; The line falls, in decibels for each octave, 0 to 5
ktime     init      1.5                            ; How slowly, in seconds, .2 to 10
kout      init      0                              ; Output, -12 to 12
aL, aR    diskin2   "mix-song.wav", 1, p2, 1
kmean     init      -30
kshift    init      0                              ; the eight corrections together are zero: only the balance changes
aoL, aoR, ksum, kgains Bands     aL, aR, (aL + aR) * .5, kamount, kslope, kmean, kshift, ktime, 8
kshift    =         kgains / 8
kmean     port      ksum / 8, 1, -30               ; the line lies in the middle of all eight
          outs      tanh(aoL * ampdb(kout)), tanh(aoR * ampdb(kout))
          endin

          instr     2                              ; the same music without the effect, to compare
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
