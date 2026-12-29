<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-mix-glue.csd: Glue for the Whole Mix
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Glue for the Whole Mix
; made for this library by Dr.B & Dr.C, December 2026
; A compressor for the sum of everything. It takes only two or three decibels, slowly, and it does not listen to the bass.
; So all the instruments breathe together, and the kick does not make the singer softer.

          opcode    Level, k, aakk  ; how loud is it, in decibels? attack and release in milliseconds
a1, a2, katt, krel xin
kpeak     max_k     max(abs(a1), abs(a2)), 1, 1
kenv      init      0
ktime     =         (kpeak > kenv ? katt : krel)
kenv      =         kpeak + (kenv - kpeak) * exp(-ksmps * 1000 / (sr * max(ktime, .1)))
          xout      dbamp(kenv + .000001)
          endop

          instr     1
kline     init      -20             ; The line, -45 to 0
kratio    init      3               ; Ratio, 1.1 to 10
kknee     init      8               ; How soft the bend is, 0 to 24
katt      init      20              ; Times: Attack, .5 to 100
krel      init      180             ; Times: Release, 30 to 1200
kbass     init      130             ; It does not hear what is below, 20 to 400
kwarm     init      .3              ; Warmth, 0 to 1
kpar      init      1               ; Dry or pressed, 0 to 1
kup       init      5               ; Output, 0 to 18
aL, aR    diskin2   "mix-song.wav", 1, p2, 1
aeL       butterhp  aL, kbass       ; the ear, and not the sound, loses its bass
aeR       butterhp  aR, kbass
klev      Level     aeL, aeR, katt, krel
kover     =         klev - kline
          if 2 * abs(kover) <= kknee then ; inside the bend
kred      =         (1 / kratio - 1) * (kover + kknee / 2) ^ 2 / (2 * max(kknee, .01))
          elseif kover > 0 then
kred      =         (1 / kratio - 1) * kover
          else
kred      =         0
          endif
again     =         interp(ampdb(kred + kup) * kpar + (1 - kpar))
aoL       =         aL * again
aoR       =         aR * again
kd        =         1 + kwarm * 2
aoL       =         aoL * (1 - kwarm) + tanh(aoL * kd) / kd * kwarm * 1.3
aoR       =         aoR * (1 - kwarm) + tanh(aoR * kd) / kd * kwarm * 1.3
          outs      tanh(aoL), tanh(aoR)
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
