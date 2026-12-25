<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syl-wobble.csd: Live Code Synth: Wobble
; Steven Yi. From The Csound Catalog: Steven Yi: Live Coding. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvL     init      0
garvR     init      0
gi_tri    =         ftgen(0, 0, 8192, -7, 0, 4096, 1, 4096, 0)

; Utility opcode for declicking an audio signal. Should only be used in instruments that have positive p3 duration.
          opcode    declick, a, a
ain       xin
aenv      =         linseg:a(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0, 0.01, 0)
          xout      ain * aenv
          endop

; Wobble patched based on Jacob Joaquin's "Tempo-Synced Wobble Bass"
          instr     1
icps      =         cpsmidinn(p4)
iamp      =         p5 / 127 * 0.4
kbright   init      1    ; Brightness, 0.2 to 3
kres      init      12   ; Resonance, 0.5 to 24
kwob      init      4    ; Wobbles per second, 0.5 to 12
kpan      init      0.5  ; Pan, 0 to 1
ksend     init      0.2  ; Reverb, 0 to 1

; ; modulation max
imod      =         icps * 8

klfo      =         oscili:k(1, kwob, gi_tri)

asig      =         vco2(iamp, icps * 2.018)
asig      +=        vco2(iamp, icps, 10)
asig      =         zdf_ladder(asig, limit:k((min:k(icps + (imod * klfo), 22000)) * kbright, 20, 18000), kres)
asig      *=        expon(1, 8, 0.001)
asig      =         declick(asig)

aL, aR    pan2      asig, kpan
          outs      aL*3.4, aR*3.4
garvL     =         garvL + aL * ksend
garvR     =         garvR + aR * ksend
          endin

          instr     99   ; the reverb of the library's mixer
ksize     init      0.7  ; Reverb size, 0.3 to 0.97
aL, aR    reverbsc  garvL, garvR, ksize, 12000
          outs      aL*3.4, aR*3.4
          clear     garvL, garvR
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0    0.4 36 90
i 1  0.5  0.2 36 75
i 1  0.75 0.2 48 85
i 1  1    0.4 36 80
i 1  1.5  0.4 39 100
i 1  2    0.4 31 90
i 1  2.5  0.2 36 75
i 1  2.75 0.2 43 85
i 1  3    0.9 34 80
i 1  4    0.4 36 100
i 1  4.5  0.2 36 90
i 1  4.75 0.2 48 75
i 1  5    0.4 36 85
i 1  5.5  0.4 39 80
i 1  6    0.4 41 100
i 1  6.5  0.4 43 90
i 1  7    2.5 36 75
i 99 0    12
e
</CsScore>
</CsoundSynthesizer>
