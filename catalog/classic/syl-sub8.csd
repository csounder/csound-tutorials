<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syl-sub8.csd: Live Code Synth: Sub8, Diode Ladder
; Steven Yi. From The Csound Catalog: Steven Yi: Live Coding. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvL     init      0
garvR     init      0

; Saturation using tanh
          opcode    saturate, a, ak
asig, ksat xin
          xout      tanh(asig * ksat) / tanh(ksat)
          endop

; Subtractive Synth, square + saw + tri, diode ladder filter
          instr     1
icps      =         cpsmidinn(p4)
iamp      =         p5 / 127 * 0.4
kbright   init      1    ; Brightness, 0.2 to 3
kres      init      12   ; Resonance, 0.5 to 16
kpan      init      0.5  ; Pan, 0 to 1
ksend     init      0.2  ; Reverb, 0 to 1

asig      =         vco2(iamp, icps, 10)
asig      +=        vco2(iamp * 0.5, icps * 2)
asig      +=        vco2(iamp * 0.15, icps * 3.5, 12)

aenv      =         expon:a(1, 0.15, 0.001)
asig      =         saturate(asig, 10)
asig      =         diode_ladder(asig, limit:a((4000 + aenv * 4000) * kbright, 20, 18000), kres)
asig      =         zdf_2pole(asig, iamp, 0.25, 1)
asig      *=        linen:a(1, 0, p3, .001) * 0.5

aL, aR    pan2      asig, kpan
          outs      aL*3.6, aR*3.6
garvL     =         garvL + aL * ksend
garvR     =         garvR + aR * ksend
          endin

          instr     99   ; the reverb of the library's mixer
ksize     init      0.7  ; Reverb size, 0.3 to 0.97
aL, aR    reverbsc  garvL, garvR, ksize, 12000
          outs      aL*3.6, aR*3.6
          clear     garvL, garvR
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0   0.6  36 90
i 1  0.6 0.6  43 75
i 1  1.2 0.6  48 85
i 1  1.8 0.6  51 80
i 1  2.4 0.6  55 100
i 1  3   0.6  60 90
i 1  3.6 0.6  58 75
i 1  4.2 1.2  55 85
i 1  5.6 3    36 80
i 1  5.6 3    48 100
i 1  5.6 3    51 90
i 1  5.6 3    55 75
i 99 0   11.1
e
</CsScore>
</CsoundSynthesizer>
