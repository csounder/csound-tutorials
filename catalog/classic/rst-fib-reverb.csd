<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-fib-reverb.csd: Fibonacci Reverb
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Fibonacci Reverb
; made for this library by Dr.B & Dr.C, December 2026
; Four delay lines feed each other. Their lengths are the Fibonacci numbers 987, 1597, 2584 and 4181 samples.
; Two neighbors in this row never have a common divisor, so the echoes hardly ever fall on each other.

          seed      0
giVoice   ftgen     0, 0, 0, 1, "hamlet.aif", 0, 0, 1
giDrums   ftgen     0, 0, 0, 1, "drumsMlp.wav", 0, 0, 1
giSax     ftgen     0, 0, 0, 1, "altosax.aif", 0, 0, 1

          opcode    Source, a, i                  ; a sound for the effect: 1 drums, 2 voice, 3 saxophone, 4 clicks
iwhich    xin
          if iwhich < 4 then
itab      =         (iwhich == 1 ? giDrums : (iwhich == 2 ? giVoice : giSax))
aph       phasor    sr / ftlen(itab)
asig      table3    aph, itab, 1
asig      =         asig * .8
          else
anoi      rand      .8, 2
atrg      mpulse    1, 2
asig      tone      atrg * 20 * anoi, 4000
asig      tanh      asig
          endif
          xout      asig
          endop

          instr     1
ksize     init      1                             ; Size of the room, .1 to 3
kback     init      .88                           ; How long it rings, .3 to .97
kdark     init      6000                          ; Brightness, 500 to 14000
kmove     init      .3                            ; The walls move, 0 to 1
kmix      init      .5                            ; Room, 0 to 1
adry      Source    p4
ksz       port      ksize, .2, i(ksize)
km1       poscil    kmove * .0004, .55
km2       poscil    kmove * .0004, .89
km3       poscil    kmove * .0004, 1.44
km4       poscil    kmove * .0004, 2.33
aw1       init      0
aw2       init      0
aw3       init      0
aw4       init      0
asum      =         (aw1 + aw2 + aw3 + aw4) * .5  ; every wall gets back what all of them send, without its own
ain       =         adry * .5
ab1       delayr    .4
a1        deltap3   987 / sr * ksz + km1 + .001
          delayw    ain + (asum - aw1) * kback
ab2       delayr    .4
a2        deltap3   1597 / sr * ksz + km2 + .001
          delayw    ain + (asum - aw2) * kback
ab3       delayr    .4
a3        deltap3   2584 / sr * ksz + km3 + .001
          delayw    ain + (asum - aw3) * kback
ab4       delayr    .4
a4        deltap3   4181 / sr * ksz + km4 + .001
          delayw    ain + (asum - aw4) * kback
aw1       tone      a1, kdark
aw2       tone      a2, kdark
aw3       tone      a3, kdark
aw4       tone      a4, kdark
aenv      linsegr   1, 1, 1, 1.5, 0
          outs      (adry * (1 - kmix) + tanh(a1 + a3) * kmix) * aenv, (adry * (1 - kmix) + tanh(a2 + a4) * kmix) * aenv
          endin
</CsInstruments>
<CsScore>
i 1 0  5 4
i 1 5  8 3
i 1 13 8 2
e
</CsScore>
</CsoundSynthesizer>
