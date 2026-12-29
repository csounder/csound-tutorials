<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-mix-overtop.csd: Over the Top
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Over the Top
; made for this library by Dr.B & Dr.C, December 2026
; Three bands, and each one is squeezed from both sides: what is loud comes down, and what is soft comes up.
; This is the sound of a great deal of electronic music. A little of it opens a mix, and all of it eats the mix.

          opcode    Level, k, aakk                         ; how loud is it, in decibels? attack and release in milliseconds
a1, a2, katt, krel xin
kpeak     max_k     max(abs(a1), abs(a2)), 1, 1
kenv      init      0
ktime     =         (kpeak > kenv ? katt : krel)
kenv      =         kpeak + (kenv - kpeak) * exp(-ksmps * 1000 / (sr * max(ktime, .1)))
          xout      dbamp(kenv + .000001)
          endop

          opcode    Split, aa, ak                          ; one sound becomes two bands. Added together, they are flat again
ain, kfreq xin
alow      butterlp  ain, kfreq
alow      butterlp  alow, kfreq
ahigh     butterhp  ain, kfreq
ahigh     butterhp  ahigh, kfreq
          xout      alow, ahigh
          endop

          opcode    Squeeze, k, kkkk                       ; the gain in decibels: down above one line, up below another
klev, khi, klo, kratio xin
kgain     =         0
          if klev > khi then
kgain     =         (khi - klev) * (1 - 1 / kratio)
          elseif klev < klo then
kgain     =         min((klo - klev) * (1 - 1 / kratio), 30)
kgain     =         kgain * limit((klev + 84) / 24, 0, 1)  ; silence stays silent
          endif
          xout      kgain
          endop

          instr     1
kdepth    init      .5                                     ; Depth, 0 to 1
ktime     init      1                                      ; Time: small is quick, .1 to 5
kratio    init      4                                      ; Ratio, 1.5 to 20
khi       init      -24                                    ; Lines: Down above, -48 to -6
klo       init      -36                                    ; Lines: Up below, -60 to -20
klow      init      0                                      ; Bands: Low, -18 to 18
kmid      init      0                                      ; Bands: Middle, -18 to 18
khigh     init      0                                      ; Bands: High, -18 to 18
kf1       init      120                                    ; Crossing: Low to middle, 50 to 400
kf2       init      2500                                   ; Crossing: Middle to high, 800 to 8000
kout      init      0                                      ; Output, -18 to 12
aL, aR    diskin2   "mix-song.wav", 1, p2, 1
aL1, aLx  Split     aL, kf1                                ; low, and the rest
aR1, aRx  Split     aR, kf1
aL2, aL3  Split     aLx, kf2                               ; middle and high
aR2, aR3  Split     aRx, kf2
aL1a, aL1b Split     aL1, kf2                              ; the low band makes the same detour, and stays in phase
aR1a, aR1b Split     aR1, kf2
aL1       =         aL1a + aL1b
aR1       =         aR1a + aR1b
k1        Level     aL1, aR1, 10 * ktime, 160 * ktime
k2        Level     aL2, aR2, 5 * ktime, 120 * ktime
k3        Level     aL3, aR3, 2 * ktime, 80 * ktime
kg1       Squeeze   k1, khi, klo, kratio
kg2       Squeeze   k2, khi, klo, kratio
kg3       Squeeze   k3, khi, klo, kratio
ag1       =         interp(ampdb((kg1 + 10) * kdepth + klow)) ; <- the depth turns the gain, not a mix of dry and wet
ag2       =         interp(ampdb((kg2 + 10) * kdepth + kmid))
ag3       =         interp(ampdb((kg3 + 10) * kdepth + khigh))
kall      =         ampdb(kout)
aoL       =         (aL1 * ag1 + aL2 * ag2 + aL3 * ag3) * kall
aoR       =         (aR1 * ag1 + aR2 * ag2 + aR3 * ag3) * kall
          outs      tanh(aoL), tanh(aoR)
          endin

          instr     2                                      ; the same music without the effect, to compare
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
