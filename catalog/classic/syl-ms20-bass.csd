<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syl-ms20-bass.csd: Live Code Synth: MS-20 Bass
; Steven Yi. From The Csound Catalog: Steven Yi: Live Coding. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvL     init      0
garvR     init      0

          instr     1
icps      =         cpsmidinn(p4)
iamp      =         p5 / 127 * 0.4
kbright   init      1    ; Brightness, 0.2 to 3
kres      init      8    ; Resonance, 0.5 to 9.5
kpan      init      0.5  ; Pan, 0 to 1
ksend     init      0.2  ; Reverb, 0 to 1

aenv      =         expseg(1000, 0.1, icps * 2, p3 - .05, icps * 2)

asig      =         vco2(1.0, icps)
asig      =         K35_hpf(asig, icps, 5, 0, 1)
asig      =         K35_lpf(asig, limit:a((aenv) * kbright, 20, 18000), kres, 0, 1)

asig      *=        expon:a(iamp, p3, 0.0001)

aL, aR    pan2      asig, kpan
          outs      aL, aR
garvL     =         garvL + aL * ksend
garvR     =         garvR + aR * ksend
          endin

          instr     99   ; the reverb of the library's mixer
ksize     init      0.7  ; Reverb size, 0.3 to 0.97
aL, aR    reverbsc  garvL, garvR, ksize, 12000
          outs      aL, aR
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
