<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-fib-delay.csd: Fibonacci Delay
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Fibonacci Delay
; made for this library by Dr.B & Dr.C, December 2026
; Seven echoes after 1, 2, 3, 5, 8, 13 and 21 units. They begin close together and spread out,
; as a ball does when you throw it up, and not as it does when it falls.

          seed      0
giVoice   ftgen     0, 0, 0, 1, "hamlet.aif", 0, 0, 1
giDrums   ftgen     0, 0, 0, 1, "drumsMlp.wav", 0, 0, 1
giSax     ftgen     0, 0, 0, 1, "altosax.aif", 0, 0, 1

          opcode    Source, a, i                         ; a sound for the effect: 1 drums, 2 voice, 3 saxophone, 4 clicks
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

          opcode    Taps, aa, akkkii                     ; one echo, and then the next one
ain, kunit, kloss, kdark, ia, ib xin
ktime     port      limit(ib * kunit, .001, 3.9), .08, .1
aecho     vdelay3   ain, a(ktime * 1000), 4000
klev      =         pow(kloss, log(ib) / log(1.618034))  ; each one softer by the same step
aecho     tone      aecho, 12000 * pow(kdark, log(ib))
aL, aR    pan2      aecho * klev, .5 + .45 * sin(ib * 2.4)
          if ib < 21 then
aL2, aR2  Taps      ain, kunit, kloss, kdark, ib, ia + ib
aL        +=        aL2
aR        +=        aR2
          endif
          xout      aL, aR
          endop

          instr     1
kunit     init      .1                                   ; One unit in seconds, .005 to .18
kloss     init      .8                                   ; How much is left from echo to echo, .4 to 1
kdark     init      .8                                   ; Each echo darker, .4 to 1
kback     init      .25                                  ; Feedback, 0 to .6
kmix      init      .6                                   ; Echoes, 0 to 1
adry      Source    p4
aback     init      0
aL, aR    Taps      adry + aback * kback, kunit, kloss, kdark, 1, 1
asum      =         (aL + aR) * .35
aback     tanh      asum
aenv      linsegr   1, 1, 1, .5, 0
          outs      (adry * .7 + aL * kmix) * aenv, (adry * .7 + aR * kmix) * aenv
          endin
</CsInstruments>
<CsScore>
i 1 0  6 4
i 1 6  8 2
i 1 14 7 1
e
</CsScore>
</CsoundSynthesizer>
