<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-mix-excite.csd: Exciter: Air and Weight
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Exciter: Air and Weight
; made for this library by Dr.B & Dr.C, December 2026
; An equalizer can only raise what is there. An exciter makes something new:
; overtones above the highs, and overtones of the bass, so that a small loudspeaker can suggest it.

          instr     1
kair      init      .4                                 ; Air: How much, 0 to 1
kfreq     init      3500                               ; Air: Made from, 1500 to 9000
kdrive    init      6                                  ; Air: Drive, 1 to 30
keven     init      .4                                 ; Air: Odd or even, 0 to 1
kweight   init      .3                                 ; Weight: How much, 0 to 1
kbass     init      110                                ; Weight: Made from below, 50 to 250
konly     init      0                                  ; Hear only the new tones, 0 to 1
aL, aR    diskin2   "mix-song.wav", 1, p2, 1
ahL       butterhp  aL, kfreq                          ; only the top goes into the bent curve
ahR       butterhp  aR, kfreq
anL       =         tanh(ahL * kdrive + keven) - tanh(a(keven)) ; off center: even overtones
anR       =         tanh(ahR * kdrive + keven) - tanh(a(keven))
anL       butterhp  anL, kfreq * 1.5                   ; keep only what is new, above
anR       butterhp  anR, kfreq * 1.5
abass     butterlp  aL + aR, kbass
abass     butterlp  abass, kbass
aup       =         abs(abass) - tanh(abass * 3) * .3  ; the bass, folded: twice and three times its frequency
aup       butterhp  aup, kbass
aup       butterlp  aup, 900
anL       =         anL * kair * .35 + aup * kweight * 1.4
anR       =         anR * kair * .35 + aup * kweight * 1.4
          outs      aL * (1 - konly) + anL, aR * (1 - konly) + anR
          endin

          instr     2                                  ; the same music without the effect, to compare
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
