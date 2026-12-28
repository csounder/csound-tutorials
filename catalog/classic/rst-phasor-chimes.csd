<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-phasor-chimes.csd: Phasor Chimes
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Phasor Chimes: eight filters that ring, and one soft stroke
; made for this library by Dr.B & Dr.C, December 2026
; with the phasor filters of Max Mathews and Julius O. Smith III (2003), in Csound: mvmfilter

          seed      0
giRat[]   fillarray 1, 2.76, 5.4, 8.93, 13.34, 2.01, 4.07, .5  ; a bar of metal, and three guests
giLev[]   fillarray 1, .6, .35, .2, .1, .3, .15, .25
giDec[]   fillarray 1, .7, .45, .28, .18, .8, .5, 1.3          ; high ones die first

          opcode    Ring, aa, akkkii                           ; one filter, and then the next
ain, kcps, kdec, kwide, irnd, ik xin
kfrq      =         kcps * giRat[ik] * (1 + irnd * birnd(.004))
aout      mvmfilter ain * giLev[ik], kfrq, kdec * giDec[ik] / 6.91
aL, aR    pan2      aout, .5 + kwide * .45 * sin(ik * 2.4)
          if ik < 7 then
aL2, aR2  Ring      ain, kcps, kdec, kwide, irnd, ik + 1
aL        +=        aL2
aR        +=        aR2
          endif
          xout      aL, aR
          endop

          instr     1
icps      =         p4                                         ; Pitch
iamp      =         p5                                         ; Loudness
kdec      init      9                                          ; Ringing time in seconds, .3 to 30
khard     init      2500                                       ; Mallet, 200 to 12000
kwide     init      .8                                         ; Width, 0 to 1
kbend     init      0                                          ; Bend in semitones, -12 to 12
ahit      mpulse    1, 0
ahit      +=        pinkish(.25) * expseg:a(1, .012, .001, 1, .001)
ahit      butterlp  ahit, port:k(khard * (.3 + iamp), .01, i(khard) * (.3 + iamp))
aL, aR    Ring      ahit * iamp, icps * semitone(port(kbend, .1, i(kbend))), kdec, kwide, 1, 0
aenv      linsegr   1, 6, 0
          outs      (aL * aenv * .36)*.49, (aR * aenv * .36)*.49
          endin
</CsInstruments>
<CsScore>
i 1 0   6 392    0.6
i 1 0.6 6 587.33 0.5
i 1 1.2 6 440    0.7
i 1 1.8 6 880    0.4
i 1 3   6 293.66 0.8
i 1 3.6 6 659.26 0.4
i 1 4.2 6 493.88 0.6
i 1 6   6 196    0.9
i 1 6.2 6 784    0.4
i 1 6.4 6 1174.7 0.3
i 1 9   6 146.83 1
e
</CsScore>
</CsoundSynthesizer>
