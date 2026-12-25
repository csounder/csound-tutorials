<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syl-sub1.csd: Live Code Synth: Sub1
; Steven Yi. From The Csound Catalog: Steven Yi: Live Coding. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvL     init      0
garvR     init      0

; Utility opcode for declicking an audio signal. Should only be used in instruments that have positive p3 duration.
          opcode    declick, a, a
ain       xin
aenv      =         linseg:a(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0, 0.01, 0)
          xout      ain * aenv
          endop

; Substractive Synth, 3osc
          instr     1
icps      =         cpsmidinn(p4)
iamp      =         p5 / 127 * 0.4
kbright   init      1     ; Brightness, 0.2 to 3
kres      init      5     ; Resonance, 0.5 to 24
kdet      init      1.01  ; Detune, 1 to 1.03
kpan      init      0.5   ; Pan, 0 to 1
ksend     init      0.2   ; Reverb, 0 to 1

asig      =         vco2(ampdbfs(-12), icps)
asig      +=        vco2(ampdbfs(-12), icps * kdet, 10)
asig      +=        vco2(ampdbfs(-12), icps * 2, 10)
asig      =         zdf_ladder(asig, limit:k((expon:k(10000, p3, 400)) * kbright, 20, 18000), kres)
asig      =         declick(asig) * iamp

aL, aR    pan2      asig, kpan
          outs      aL*2.3, aR*2.3
garvL     =         garvL + aL * ksend
garvR     =         garvR + aR * ksend
          endin

          instr     99    ; the reverb of the library's mixer
ksize     init      0.7   ; Reverb size, 0.3 to 0.97
aL, aR    reverbsc  garvL, garvR, ksize, 12000
          outs      aL*2.3, aR*2.3
          clear     garvL, garvR
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0   0.6  48 90
i 1  0.6 0.6  55 75
i 1  1.2 0.6  60 85
i 1  1.8 0.6  63 80
i 1  2.4 0.6  67 100
i 1  3   0.6  72 90
i 1  3.6 0.6  70 75
i 1  4.2 1.2  67 85
i 1  5.6 3    48 80
i 1  5.6 3    60 100
i 1  5.6 3    63 90
i 1  5.6 3    67 75
i 99 0   11.1
e
</CsScore>
</CsoundSynthesizer>
