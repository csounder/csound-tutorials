<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syl-mode1.csd: Live Code Synth: Mode1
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

; Modal Synthesis Instrument: Percussive/organ-y sound
          instr     1
icps      =         cpsmidinn(p4)
iamp      =         p5 / 127 * 0.4
kring     init      0.5  ; Ring, 0.1 to 2
kpan      init      0.5  ; Pan, 0 to 1
ksend     init      0.2  ; Reverb, 0 to 1

asig      =         mpulse(iamp, 0)

asig1     =         mode(asig, icps, icps * kring)
asig1     +=        mode(asig, icps * 2, icps * kring * 0.5)
asig1     +=        mode(asig, icps * 4, icps * kring * 0.25)

asig      =         declick(asig1)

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
