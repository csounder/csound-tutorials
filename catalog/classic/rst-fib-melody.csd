<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-fib-melody.csd: Fibonacci Melody
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Fibonacci Melody
; made for this library by Dr.B & Dr.C, December 2026
; Add the last two notes, and if the sum is larger than your scale, begin again below. 1, 1, 2, 3, 5, 8, 13 ... modulo 7
; comes back after 16 notes, modulo 8 after 12, modulo 10 after 60. A second voice reads the same row three times slower.

giScale   ftgen     0, 0, 8, -2, 0, 2, 3, 5, 7, 9, 10

          opcode    Tone, k, kk         ; a step of the scale, in half steps above the root
kdeg, kup xin
kst       table     kdeg % 7, giScale
kout      =         kst + 12 * (int(kdeg / 7) + kup)
          xout      kout
          endop

          instr     1
icps      =         p4                  ; Pitch
iamp      =         p5                  ; Loudness
ktempo    init      6                   ; Notes in a second, 1 to 16
kmod      init      7                   ; The number to divide by, 3 to 13
kbri      init      3                   ; Brightness, 0 to 8
kleg      init      1.6                 ; Length of the notes, .3 to 6
ka        init      0
kb        init      1
kc        init      0
kd        init      1
kn        init      0
ktick     metro     ktempo
          if ktick == 1 then
kst       Tone      kb, 1
kacc      =         (kb == 0 ? 1 : .7)  ; the zero is the root, and it gets the accent
          event     "i", 11, 0, kleg / ktempo, iamp * kacc, icps * semitone(kst), kbri, .35
kt        =         (ka + kb) % int(kmod)
ka        =         kb
kb        =         kt
          if kn % 3 == 0 then           ; the slow voice, below
kst       Tone      kd, 0
          event     "i", 11, 0, kleg * 3 / ktempo, iamp * .8, icps * semitone(kst), kbri * .5, .7
kt        =         (kc + kd) % int(kmod)
kc        =         kd
kd        =         kt
          endif
kn        =         kn + 1
          endif
          endin

          instr     11
aenv      linsegr   0, .004, 1, p3, .15, .2, 0
kenv      expseg    1, .5, .1, 5, .05
amod      poscil    p6 * kenv * p5, p5 * 2
asig      poscil    p4 * .35, p5 + amod
aL, aR    pan2      asig * aenv, p7
          outs      aL, aR
          endin
</CsInstruments>
<CsScore>
i 1 0  6 146.83 .8
i 1 6  6 130.81 .8
i 1 12 5 146.83 .8
e
</CsScore>
</CsoundSynthesizer>
