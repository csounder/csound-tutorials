<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-mix-width.csd: Width, with the Bass in the Middle
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Width, with the Bass in the Middle
; made for this library by Dr.B & Dr.C, December 2026
; The middle is what both sides have in common. The side is the difference between them.
; Each band gets its own width, and what is made new here disappears in mono without a trace.

          opcode    Split, aa, ak   ; one sound becomes two bands. Added together, they are flat again
ain, kfreq xin
alow      butterlp  ain, kfreq
alow      butterlp  alow, kfreq
ahigh     butterhp  ain, kfreq
ahigh     butterhp  ahigh, kfreq
          xout      alow, ahigh
          endop

          instr     1
khigh     init      1.7             ; Width: High, 0 to 3
kmid      init      1.3             ; Width: Middle, 0 to 3
klow      init      0               ; Width: Low, 0 to 1
knew      init      .35             ; New width for a narrow sound, 0 to 1
kf1       init      160             ; Crossing: Low to middle, 60 to 400
kf2       init      2800            ; Crossing: Middle to high, 1000 to 8000
kmono     init      0               ; Listen in mono, 0 to 1
aL, aR    diskin2   "mix-song.wav", 1, p2, 1
amid      =         (aL + aR) * .5  ; what they share
aside     =         (aL - aR) * .5  ; how they differ
ae1       delay     amid, .0113     ; a new side: echoes too short to be echoes
ae2       delay     amid, .0197
anew      butterhp  ae1 - ae2, 300
aside     =         aside + anew * knew * .5
as1, asx  Split     aside, kf1
as2, as3  Split     asx, kf2
aside     =         as1 * klow + as2 * kmid + as3 * khigh
aside     =         aside * (1 - kmono) ; in mono, the side is gone, and the middle is as it was
          outs      (amid + aside) * .85, (amid - aside) * .85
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
