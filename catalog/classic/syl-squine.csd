<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syl-squine.csd: Live Code Synth: Squine1
; Steven Yi. From The Csound Catalog: Steven Yi: Live Coding. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvL     init      0
garvR     init      0

; Squinewave Synth, 2 osc
          instr     1
icps      =         cpsmidinn(p4)
iamp      =         p5 / 127 * 0.4
ksub      init      0.05  ; Second oscillator, 0 to 0.8
kpan      init      0.5   ; Pan, 0 to 1
ksend     init      0.2   ; Reverb, 0 to 1

asig      squinewave a(icps), expon:a(.8, p3, .1), expon:a(.9, p3, .5), 0, 4
a2        squinewave a(icps * 1.0019234234), expseg:a(.8, p3, .6), a(0), 0, 4

asig      =         (asig + a2 * ksub) * iamp * 0.5
asig      =         butterhp(asig, icps)
asig      *=        linen:a(1, .015, p3, .02)
asig      =         dcblock2(asig)

aL, aR    pan2      asig, kpan
          outs      aL, aR
garvL     =         garvL + aL * ksend
garvR     =         garvR + aR * ksend
          endin

          instr     99    ; the reverb of the library's mixer
ksize     init      0.7   ; Reverb size, 0.3 to 0.97
aL, aR    reverbsc  garvL, garvR, ksize, 12000
          outs      aL, aR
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
