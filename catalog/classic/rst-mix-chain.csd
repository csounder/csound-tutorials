<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-mix-chain.csd: The Whole Chain
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; The Whole Chain
; made for this library by Dr.B & Dr.C, December 2026
; Five workers in a row: tone, glue, air, width, and a ceiling. Each one has one or two knobs.
; The last switch brings back the rough mix, at exactly the same loudness, so that nobody is fooled.

          opcode    Level, k, aakk                      ; how loud is it, in decibels? attack and release in milliseconds
a1, a2, katt, krel xin
kpeak     max_k     max(abs(a1), abs(a2)), 1, 1
kenv      init      0
ktime     =         (kpeak > kenv ? katt : krel)
kenv      =         kpeak + (kenv - kpeak) * exp(-ksmps * 1000 / (sr * max(ktime, .1)))
          xout      dbamp(kenv + .000001)
          endop

          opcode    Split, aa, ak                       ; one sound becomes two bands. Added together, they are flat again
ain, kfreq xin
alow      butterlp  ain, kfreq
alow      butterlp  alow, kfreq
ahigh     butterhp  ain, kfreq
ahigh     butterhp  ahigh, kfreq
          xout      alow, ahigh
          endop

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
kall      init      1                                   ; Before or after, at the same loudness, 0 to 1
klow      init      -2                                  ; Tone: Low, -9 to 9
kmud      init      -3                                  ; Tone: At 300 Hz, -9 to 9
kring     init      -8                                  ; Tone: At 2900 Hz, -15 to 9
kair      init      5                                   ; Tone: High, -9 to 12
kglue     init      .5                                  ; Glue, 0 to 1
knew      init      .35                                 ; Exciter, 0 to 1
kwide     init      1.6                                 ; Width, 0 to 3
kgoal     init      -14                                 ; Loudness, in LUFS, -24 to -6
aL, aR    diskin2   "mix-song.wav", 1, p2, 1
a1        rbjeq     aL, 90, ampdb(klow), .7, 1, 10      ; 1. tone: two shelves and two bells
a2        rbjeq     aR, 90, ampdb(klow), .7, 1, 10
a1        eqfil     a1, 300, 250, ampdb(kmud)
a2        eqfil     a2, 300, 250, ampdb(kmud)
a1        eqfil     a1, 2900, 400, ampdb(kring)
a2        eqfil     a2, 2900, 400, ampdb(kring)
a1        rbjeq     a1, 7000, ampdb(kair), .7, 1, 8
a2        rbjeq     a2, 7000, ampdb(kair), .7, 1, 8
klev      Level     butterhp:a(a1, 130), butterhp:a(a2, 130), 20, 180 ; 2. glue
again     =         interp(ampdb(-max(0, klev + 26) * .66 * kglue))
a1        =         a1 * again
a2        =         a2 * again
ah1       butterhp  a1, 3500                            ; 3. new overtones
ah2       butterhp  a2, 3500
a1        =         a1 + butterhp:a(tanh(ah1 * 8 + .4), 5200) * knew * .25
a2        =         a2 + butterhp:a(tanh(ah2 * 8 + .4), 5200) * knew * .25
amid      =         (a1 + a2) * .5                      ; 4. the side without its bass, and wider
aside     butterhp  (a1 - a2) * .5, 160
aside     =         aside * kwide
a1        =         amid + aside
a2        =         amid - aside
kl1       Loudness  a1, a2, 3                           ; 5. the loudness that you want ...
kl0       Loudness  aL, aR, 3
kg1       port      (kl1 > -50 ? limit(kgoal - kl1, -12, 24) : 0), .5
kg0       port      (kl0 > -50 ? limit(kgoal - kl0, -12, 24) : 0), .5
ka        port      kall, .02, 1
a1        =         a1 * interp(ampdb(kg1) * ka) + aL * interp(ampdb(kg0) * (1 - ka))
a2        =         a2 * interp(ampdb(kg1) * ka) + aR * interp(ampdb(kg0) * (1 - ka))
a1, a2    Ceiling   a1, a2, ampdb(-1)                   ; ... and the ceiling
          outs      a1, a2
          endin

          instr     2                                   ; the rough mix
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
