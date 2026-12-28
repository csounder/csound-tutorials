<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-phasor-voice.csd: A Voice Rings a Chord
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; A Voice Rings a Chord
; made for this library by Dr.B & Dr.C, December 2026
; with the phasor filters of Max Mathews and Julius O. Smith III (2003), in Csound: mvmfilter
; The voice says a line from Hamlet, and twelve strings that nobody touches answer it.

          seed      0
giVoice   ftgen     1, 0, 0, 1, "hamlet.aif", 0, 0, 1
giChord[] fillarray 1, 1.498, 2, 2.378, 2.997, 4, 4.757, 5.993, 8, 9.514, 11.986, 16

          opcode    Strings, aa, akkki  ; one string, and then the next
ain, kcps, kdec, kbri, ik xin
aout      mvmfilter ain, kcps * giChord[ik], kdec
aout      *=        pow(giChord[ik], kbri - 1)
aL, aR    pan2      aout, .5 + .42 * cos(ik * 1.7)
          if ik < 11 then
aL2, aR2  Strings   ain, kcps, kdec, kbri, ik + 1
aL        +=        aL2
aR        +=        aR2
          endif
          xout      aL, aR
          endop

          instr     1
icps      =         p4                  ; Pitch
iamp      =         p5                  ; Loudness
istart    =         p6                  ; Where the voice begins in seconds, 0 to 18
kdec      init      1.2                 ; How long the strings ring, .01 to 10
kbri      init      .7                  ; Brightness, 0 to 1.5
kmix      init      .25                 ; The voice itself, 0 to 1
kspeed    init      1                   ; Speed of the voice, .25 to 2
aphs      =         phasor:a(kspeed * sr / ftlen(giVoice), istart * sr / ftlen(giVoice))
avoi      table3    aphs, giVoice, 1
aL, aR    Strings   avoi * .004, icps, port(kdec, .1, i(kdec)), kbri, 0
aenv      linsegr   0, .02, 1, 1.5, 0
          outs      ((aL + avoi * kmix * .5) * aenv * iamp)*.79, ((aR + avoi * kmix * .5) * aenv * iamp)*.79
          endin
</CsInstruments>
<CsScore>
i 1 0  7 110    .8 0
i 1 7  5 87.31  .8 5.4
i 1 12 7 130.81 .8 9
e
</CsScore>
</CsoundSynthesizer>
