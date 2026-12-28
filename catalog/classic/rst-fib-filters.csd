<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-fib-filters.csd: Golden Resonances
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Golden Resonances
; made for this library by Dr.B & Dr.C, December 2026
; Eight resonances on 1, 2, 3, 5, 8, 13, 21 and 34 times a pitch that you choose.
; A drum or a voice begins to sing, and it keeps its own rhythm.

          seed      0
giVoice   ftgen     0, 0, 0, 1, "hamlet.aif", 0, 0, 1
giDrums   ftgen     0, 0, 0, 1, "drumsMlp.wav", 0, 0, 1
giSax     ftgen     0, 0, 0, 1, "altosax.aif", 0, 0, 1

          opcode    Source, a, i  ; a sound for the effect: 1 drums, 2 voice, 3 saxophone, 4 clicks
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

          opcode    Rings, aa, akkkii
ain, kcps, kdec, ktilt, ia, ib xin
kfr       =         kcps * ib
kok       =         (kfr < 14000 ? 1 : 0)
kfr       limit     kfr, 20, 14000
aout      mvmfilter ain, kfr, kdec / sqrt(ib)
aout      =         aout * kok * pow(ib, -ktilt) / sqrt(1 + kdec * 3000)
aL, aR    pan2      aout, .5 + .4 * sin(ib * 2.4)
          if ib < 34 then
aL2, aR2  Rings     ain, kcps, kdec, ktilt, ib, ia + ib
aL        +=        aL2
aR        +=        aR2
          endif
          xout      aL, aR
          endop

          instr     1
icps      =         p5            ; Pitch
kdec      init      .3            ; How long they ring, .01 to 4
ktilt     init      .2            ; Dark, 0 to 1.5
kwalk     init      .2            ; The pitch walks, 0 to 1
kmix      init      .8            ; Resonances, 0 to 1
adry      Source    p4
klfo      poscil    kwalk * 5, .21
aL, aR    Rings     adry, icps * semitone(int(klfo)), kdec, ktilt, 1, 1
aL        tanh      aL * 3
aR        tanh      aR * 3
aenv      linsegr   1, 1, 1, .8, 0
          outs      ((adry * (1 - kmix) + aL * kmix * .7) * aenv)*.7, ((adry * (1 - kmix) + aR * kmix * .7) * aenv)*.7
          endin
</CsInstruments>
<CsScore>
i 1 0  7 1 110
i 1 7  8 2 146.83
i 1 15 6 3 73.42
e
</CsScore>
</CsoundSynthesizer>
