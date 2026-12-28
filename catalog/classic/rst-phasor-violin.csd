<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-phasor-violin.csd: rst-phasor-violin
; From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; A Violin with Thirty Resonances
; made for this library by Dr.B & Dr.C, December 2026
; with the phasor filters of Max Mathews and Julius O. Smith III (2003), in Csound: mvmfilter
; Mathews played an electric violin, and gave it a body made of many sharp resonances.
; Here a bowed sawtooth goes through thirty of them. Vibrato makes them speak.

          seed      0
giRes     ftgen     1, 0, -30, -2, 196, 243, 290, 341, 389, 440, 487, 551, 610, 677, 748, 829, 911, 1013, 1122, 1240, \
                      1377, 1523, 1684, 1865, 2063, 2284, 2527, 2795, 3094, 3422, 3790, 4190, 4639, 5130

          opcode    Body, aa, akkki  ; one resonance, and then the next
ain, kdec, ksize, kbri, ik xin
ires      tab_i     ik, giRes
aout      mvmfilter ain, ires / ksize, kdec
aout      *=        pow(ires / 700, kbri) * (ik % 2 == 0 ? 1 : -1)
aL, aR    pan2      aout, .5 + .35 * sin(ik * 1.9)
          if ik < 29 then
aL2, aR2  Body      ain, kdec, ksize, kbri, ik + 1
aL        +=        aL2
aR        +=        aR2
          endif
          xout      aL, aR
          endop

          instr     1
icps      =         p4               ; Pitch
iamp      =         p5               ; Loudness
kdec      init      .008             ; How sharp the resonances are, .0005 to .1
ksize     init      1                ; Size of the body, .4 to 3
kbri      init      .2               ; Brightness, -1 to 1.2
kvib      init      7                ; Vibrato, 0 to 30
kbow      init      .15              ; Bow noise, 0 to 1
kdep      linseg    0, .4, 0, .5, 1
kvibr     poscil    kvib * kdep, 5.6 + jspline:k(.5, 1, 3)
kvibr     +=        jspline:k(5, 2, 6)
asaw      vco2      .3, icps * cent(kvibr)
asaw      +=        pinkish(.12) * kbow
asaw      butterhp  asaw, 150
kpress    linsegr   0, .09, 1, .25, 0
aL, aR    Body      asaw * a(kpress) * .02, kdec, ksize, kbri, 0
aL        +=        asaw * a(kpress) * .15
aR        +=        asaw * a(kpress) * .15
          outs      aL * iamp * 1.3, aR * iamp * 1.3
          endin
</CsInstruments>
<CsScore>
i 1 0  1.9 196    .6
i 1 2  .9  293.66 .6
i 1 3  .9  349.23 .6
i 1 4  2.9 440    .8
i 1 7  .9  392    .7
i 1 8  .9  349.23 .6
i 1 9  .9  329.63 .6
i 1 10 4   293.66 .7
e
</CsScore>
</CsoundSynthesizer>
