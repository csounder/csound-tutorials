<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-fib-bell.csd: Fibonacci Bell
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Fibonacci Bell
; made for this library by Dr.B & Dr.C, December 2026
; Its partials are the Fibonacci numbers 1, 2, 3, 5, 8, 13, 21 and 34. One knob moves them
; to the powers of the golden number, 1, 1.618, 2.618 and so on. The two are nearly the same row.

gaL       init      0
gaR       init      0

          opcode    Partials, aa, kkkkiiii    ; one partial, and then the next one
kcps, kgold, kbri, kdec, ia, ib, igold, ik xin
kratio    =         ia + (igold - ia) * kgold ; from the whole number to the golden one
kfr       =         kcps * kratio
kamp      =         (kfr < 16000 ? pow(ik, -kbri) : 0)
kfall     expseg    1, 9 / ik, .001, 1, .001  ; high partials die sooner, by 1, 1/2, 1/3 ...
kfade     =         pow(kfall, 6 / kdec)
asig      poscil    interp(kfade) * kamp, kfr
aL, aR    pan2      asig, frac(ik * .618034)  ; the golden angle gives each one its own place
          if ik < 8 then
aL2, aR2  Partials  kcps, kgold, kbri, kdec, ib, ia + ib, igold * 1.618034, ik + 1
aL        +=        aL2
aR        +=        aR2
          endif
          xout      aL, aR
          endop

          instr     1
icps      =         p4                        ; Pitch
iamp      =         p5                        ; Loudness
kgold     init      0                         ; From Fibonacci to golden, 0 to 1
kbri      init      .7                        ; Dark, 0 to 2
kdec      init      5                         ; Ringing time, 1 to 12
kroom     init      .25                       ; Room, 0 to .6
aL, aR    Partials  icps, port(kgold, .05, i(kgold)), kbri, kdec, 1, 2, 1, 1
aenv      linsegr   0, .003, 1, 1.5, 0
aL        =         aL * aenv * iamp * .35
aR        =         aR * aenv * iamp * .35
          outs      aL, aR
gaL       +=        aL * kroom
gaR       +=        aR * kroom
          endin

          instr     99                        ; the room
aL, aR    reverbsc  gaL, gaR, .85, 9000
          outs      aL, aR
gaL       =         0
gaR       =         0
          endin
</CsInstruments>
<CsScore>
i 99 0   18
i 1  0   5  220    .8
i 1  1   5  330    .6
i 1  2.6 5  261.63 .7
i 1  4.2 5  392    .6
i 1  6.8 6  146.83 .9
i 1  8.4 6  440    .5
i 1  9.4 7  110    .9
e
</CsScore>
</CsoundSynthesizer>
