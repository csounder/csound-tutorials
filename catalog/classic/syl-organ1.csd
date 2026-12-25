<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syl-organ1.csd: Live Code Synth: Organ1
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

gi_organ1 =         ftgen(0, 0, 65536, 10, 1, 0.5, 0.3, 0.2, 0.05, 0.015)

; Wavetable Organ sound using additive synthesis
          instr     1
icps      =         cpsmidinn(p4)
iamp      =         p5 / 127 * 0.4
kfoot     init      0    ; Sixteen-foot stop, 0 to 1
kpan      init      0.5  ; Pan, 0 to 1
ksend     init      0.2  ; Reverb, 0 to 1

asig      =         oscili(iamp, icps, gi_organ1)
asig      +=        oscili(iamp * kfoot, icps * 0.5, gi_organ1)
asig      *=        0.5
asig      =         declick(asig)

aL, aR    pan2      asig, kpan
          outs      aL*2.2, aR*2.2
garvL     =         garvL + aL * ksend
garvR     =         garvR + aR * ksend
          endin

          instr     99   ; the reverb of the library's mixer
ksize     init      0.7  ; Reverb size, 0.3 to 0.97
aL, aR    reverbsc  garvL, garvR, ksize, 12000
          outs      aL*2.2, aR*2.2
          clear     garvL, garvR
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0 3.8  48 90
i 1  0 1.9  60 75
i 1  0 1.9  64 85
i 1  0 3.8  67 80
i 1  2 1.9  62 100
i 1  2 1.9  65 90
i 1  4 3.8  43 75
i 1  4 1.9  59 85
i 1  4 1.9  62 80
i 1  4 3.8  67 100
i 1  6 1.9  60 90
i 1  6 1.9  64 75
i 1  8 4    48 85
i 1  8 4    60 80
i 1  8 4    64 100
i 1  8 4    72 90
i 99 0 14.5
e
</CsScore>
</CsoundSynthesizer>
