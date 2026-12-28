<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-phasor-drums.csd: rst-phasor-drums
; From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Drums with a Chord Inside
; made for this library by Dr.B & Dr.C, December 2026
; with the phasor filters of Max Mathews and Julius O. Smith III (2003), in Csound: mvmfilter

          seed      0
giDrum    ftgen     1, 0, 0, 1, "drumsMlp.wav", 0, 0, 1
giStep[]  fillarray 0, 7, 12, 15, 19, 22, 24, 31

          opcode    Tubes, aa, akkki  ; one tube, and then the next
ain, kcps, kdec, kshift, ik xin
aout      mvmfilter ain, kcps * semitone(giStep[(ik + int(kshift)) % 8]), kdec * (1.3 - ik * .1)
aout      *=        1 - ik * .08
aL, aR    pan2      aout, .5 + (ik % 2 == 0 ? -1 : 1) * ik * .06
          if ik < 7 then
aL2, aR2  Tubes     ain, kcps, kdec, kshift, ik + 1
aL        +=        aL2
aR        +=        aR2
          endif
          xout      aL, aR
          endop

          instr     1
icps      =         p4                ; Pitch
iamp      =         p5                ; Loudness
kdec      init      .16               ; How long the tubes ring, .005 to 3
kbeat     init      1                 ; Speed of the loop, .25 to 2
kmix      init      .5                ; The drums themselves, 0 to 1
kdrive    init      2                 ; Drive, .5 to 12
aphs      phasor    kbeat * sr / ftlen(giDrum)
adrm      table3    aphs, giDrum, 1
aL, aR    Tubes     butterhp:a(adrm, 90) * .03, icps, port(kdec, .05, i(kdec)), 0, 0
aL        tanh      aL * kdrive
aR        tanh      aR * kdrive
aenv      linsegr   0, .005, 1, .6, 0
          outs      (aL * .4 + adrm * kmix * .5) * aenv * iamp, (aR * .4 + adrm * kmix * .5) * aenv * iamp
          endin
</CsInstruments>
<CsScore>
i 1 0  4 110    .8
i 1 4  4 87.31  .8
i 1 8  4 130.81 .8
i 1 12 4 98     .8
e
</CsScore>
</CsoundSynthesizer>
