<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-fib-pulses.csd: Golden Gate
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Golden Gate
; made for this library by Dr.B & Dr.C, December 2026
; Five gates cut one sound: 2, 3, 5, 8 and 13 times in each round. Each gate works on another part of the spectrum.

          seed      0
giVoice   ftgen     0, 0, 0, 1, "hamlet.aif", 0, 0, 1
giDrums   ftgen     0, 0, 0, 1, "drumsMlp.wav", 0, 0, 1
giSax     ftgen     0, 0, 0, 1, "altosax.aif", 0, 0, 1

          opcode    Source, a, i                                ; a sound for the effect: 1 drums, 2 voice, 3 saxophone, 4 clicks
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

          opcode    Gates, aa, akkkii
ain, kround, kdeep, kopen, ia, ib xin
aph       phasor    kround * ib
kph       downsamp  aph
kgate     =         (kph < kopen ? 1 : 0)
kgate     port      kgate, .004
ilow      =         90 * pow(2.4, log(ib) / log(1.618034) - 1)  ; low bands have few pulses, high ones many
aband     butterbp  ain, ilow * 1.5, ilow * 1.4
aband     =         aband * a(1 - kdeep + kdeep * kgate)
aL, aR    pan2      aband, .5 + .35 * sin(ib * 2.4)
          if ib < 13 then
aL2, aR2  Gates     ain, kround, kdeep, kopen, ib, ia + ib
aL        +=        aL2
aR        +=        aR2
          endif
          xout      aL, aR
          endop

          instr     1
icps      =         p4                                          ; Pitch
iamp      =         p5                                          ; Loudness
kround    init      .5                                          ; Rounds in a second, .05 to 4
kdeep     init      1                                           ; Depth of the gates, 0 to 1
kopen     init      .382                                        ; How long they stay open, .05 to .9
kdet      init      .3                                          ; Thickness, 0 to 1
a1        vco2      .35, icps
a2        vco2      .35, icps * (1 + kdet * .012)
a3        vco2      .35, icps * (1.5 - kdet * .009)
a4        vco2      .35, icps * .5
aL, aR    Gates     a1 + a2 + a3 + a4, kround, kdeep, kopen, 1, 2
aenv      linsegr   0, .02, 1, .4, 0
          outs      (aL * aenv * iamp * .6)*.67, (aR * aenv * iamp * .6)*.67
          endin
</CsInstruments>
<CsScore>
i 1 0  8 110    .8
i 1 8  8 87.31  .8
i 1 16 6 130.81 .8
e
</CsScore>
</CsoundSynthesizer>
