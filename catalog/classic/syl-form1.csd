<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syl-form1.csd: Live Code Synth: Form1, Soprano Ah
; Steven Yi. From The Csound Catalog: Steven Yi: Live Coding. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvL     init      0
garvR     init      0

gi_lc_sine =         ftgen(0, 0, 65536, 10, 1)

; Formant Synth, buzz source, soprano ah formants
          instr     1
icps      =         cpsmidinn(p4)
iamp      =         p5 / 127 * 0.4
kvib      init      1    ; Vibrato, 0 to 6
kvoice    init      1    ; Size of the voice, 0.5 to 1.4
kpan      init      0.5  ; Pan, 0 to 1
ksend     init      0.2  ; Reverb, 0 to 1

asig      =         buzz(1, icps * (1 + lfo(.003 * kvib, 4)), (sr / 2) / icps, gi_lc_sine)

a1        =         butterbp(asig, 800 * kvoice, 80)
a2        =         butterbp(asig * ampdbfs(-6), 1150 * kvoice, 90)
a3        =         butterbp(asig * ampdbfs(-32), 2900 * kvoice, 120)
a4        =         butterbp(asig * ampdbfs(-20), 3900 * kvoice, 130)
a5        =         butterbp(asig * ampdbfs(-50), 4950 * kvoice, 140)

asig      =         a1 + a2 + a3 + a4 + a5
asig      *=        35 * iamp * adsr(0.05, 0, 1, 0.01)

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
