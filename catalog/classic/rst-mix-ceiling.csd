<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-mix-ceiling.csd: The Last One: Loudness and a Ceiling
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; The Last One: Loudness and a Ceiling
; made for this library by Dr.B & Dr.C, December 2026
; Two things happen at the end of every mastering. The music is brought to a loudness,
; and nothing may go beyond the ceiling. The limiter sees every peak before it arrives.

giAhead   =         8                                   ; it looks 8 blocks ahead, that is 5.8 milliseconds

          opcode    Ceiling, aa, aak                    ; nothing gets through that is louder than kceil
aL, aR, kceil xin
kneed[]   init      32
khold[]   init      32
kn        init      0
kpeak     max_k     max(abs(aL), abs(aR)), 1, 1
kneed[kn] =         min(1, kceil / max(kpeak, .00001))  ; the gain that this block needs
kmin      =         1
kj        =         0
          while kj < giAhead + 1 do                     ; the smallest gain of everything that is on its way
kmin      =         min(kmin, kneed[(kn - kj + 32) % 32])
kj        +=        1
          od
khold[kn] =         kmin
kmean     =         0
kj        =         0
          while kj < giAhead do                         ; and the way there, as a soft slope
kmean     +=        khold[(kn - kj + 32) % 32] / giAhead
kj        +=        1
          od
kn        =         (kn + 1) % 32
kback     init      1
kback     =         min(kmean, kback + (1 - kback) * .006) ; back again, slowly
again     =         interp(kback)
adL       delay     aL, giAhead * ksmps / sr
adR       delay     aR, giAhead * ksmps / sr
          xout      adL * again, adR * again
          endop

          opcode    Loudness, k, aak                    ; as the ear hears it: less bass, a little more treble. In LUFS
aL, aR, ktime xin
awL       rbjeq     butterhp:a(aL, 60), 1700, 1.585, .7, 1, 8
awR       rbjeq     butterhp:a(aR, 60), 1700, 1.585, .7, 1, 8
kpow      =         k(tone:a(awL * awL + awR * awR, .16 / .4))
kslow     portk     kpow, ktime
          xout      10 * log10(max(kslow, .0000001)) - .7
          endop

          instr     1
kgoal     init      -14                                 ; Loudness, in LUFS, -24 to -6
kceil     init      -1                                  ; Ceiling, in decibels, -6 to 0
kslow     init      3                                   ; How slowly it finds the loudness, .5 to 20
aL, aR    diskin2   "mix-song.wav", 1, p2, 1
klouds    Loudness  aL, aR, kslow
kgain     =         (klouds > -50 ? limit(kgoal - klouds, -12, 24) : 0)
kgain     port      kgain, .5
aoL, aoR  Ceiling   aL * interp(ampdb(kgain)), aR * interp(ampdb(kgain)), ampdb(kceil)
          outs      aoL, aoR
          endin

          instr     2                                   ; the same music without the effect, to compare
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
