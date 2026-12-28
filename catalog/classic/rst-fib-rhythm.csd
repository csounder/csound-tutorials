<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-fib-rhythm.csd: Fibonacci Rhythm Generator
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Fibonacci Rhythm Generator
; made for this library by Dr.B & Dr.C, December 2026
; The Fibonacci word: begin with a long note. In each generation, every long becomes long and short, and every short
; becomes long. L, LS, LSL, LSLLS, LSLLSLSL ... It never repeats, and yet it swings.
; Four drums play four generations of the same word: 1 and 2 steps, 2 and 3, 3 and 5, 5 and 8, and the slow gong 8 and 13.

          seed      0
giLong    ftgen     0, 0, 8, -2, 2, 3, 5, 8, 13
giShort   ftgen     0, 0, 8, -2, 1, 2, 3, 5, 8

          opcode    Word, k, k  ; the letters of the Fibonacci word: 0 is long, 1 is short
kn        xin                   ; 0 1 0 0 1 0 1 0 0 1 0 0 1 ...
kw        =         2 + int(kn * 1.6180339887) - int((kn + 1) * 1.6180339887)
          xout      kw
          endop

          opcode    Player, 0, kkkkii ; one drum: it waits for its step, and then reads how long to wait again
ktick, kstep, klev, kcps, igen, iamp xin
knext     init      0
kn        init      1
          if ktick == 1 && kstep >= knext then
kshort    Word      kn
          if klev > 0 then
kvel      =         (kshort == 1 ? .65 : 1)
          event     "i", 11 + igen, 0, .5, klev * kvel * iamp, kcps
          endif
knext     =         knext + (kshort == 1 ? table(igen, giShort) : table(igen, giLong))
kn        =         kn + 1
          endif
          endop

          instr     1
icps      =         p4          ; Pitch
iamp      =         p5          ; Loudness
ktempo    init      7.5         ; Steps in a second, 2 to 20
khat      init      .6          ; Hat, long 2 and short 1, 0 to 1
kwood     init      .7          ; Wood, long 3 and short 2, 0 to 1
kdrum     init      .9          ; Drum, long 5 and short 3, 0 to 1
ksnap     init      .6          ; Snap, long 8 and short 5, 0 to 1
kgong     init      .5          ; Gong, long 13 and short 8, 0 to 1
kstep     init      -1
ktick     metro     ktempo
kstep     =         kstep + ktick
          Player    ktick, kstep, khat, k(icps), 0, iamp
          Player    ktick, kstep, kwood, k(icps), 1, iamp
          Player    ktick, kstep, kdrum, k(icps), 2, iamp
          Player    ktick, kstep, ksnap, k(icps), 3, iamp
          Player    ktick, kstep, kgong, k(icps), 4, iamp
          endin

          instr     11          ; hat
anoi      rand      p4, 2
anoi      buthp     anoi, 7500
anoi      =         anoi * expon(1, .06, .001)
          outs      anoi * .25, anoi * .4
          endin

          instr     12          ; wood
anoi      rand      linseg(1, .002, 0, 1, 0), 2
a1        mode      anoi, limit(p5 * 5, 60, 9000), 60
a2        mode      anoi, limit(p5 * 8, 60, 12000), 50
          outs      (a1 + a2 * .6) * p4 * .02, (a1 * .6 + a2) * p4 * .02
          endin

          instr     13          ; drum
kfr       expseg    p5 * 1.618, .05, p5 * .5, 1, p5 * .45
asig      poscil    expseg(1, .45, .001, 1, .001), kfr
asig      tanh      asig * 2.5
          outs      asig * p4 * .5, asig * p4 * .5
          endin

          instr     14          ; snap
anoi      rand      1, 2
asnp      reson     anoi, 1700, 900, 1
aenv      expseg    1, .012, .1, .008, .8, .16, .001, 1, .001
          outs      asnp * aenv * p4 * .3, asnp * aenv * p4 * .22
          endin

          instr     15          ; gong: the partials are Fibonacci numbers too
p3        =         5
aenv      expon     1, p3, .001
a1        poscil    aenv, p5
a2        poscil    aenv * aenv, p5 * 1.625
a3        poscil    aenv * aenv, p5 * 2.6
a4        poscil    aenv * aenv * aenv, p5 * 4.25
          outs      (a1 + a3) * p4 * .2, (a2 + a4) * p4 * .2
          endin
</CsInstruments>
<CsScore>
i 1 0 16 110 .9
e
</CsScore>
</CsoundSynthesizer>
