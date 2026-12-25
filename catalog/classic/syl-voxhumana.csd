<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syl-voxhumana.csd: Live Code Synth: Vox Humana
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
kvib      init      1     ; Vibrato speed, 0.2 to 2
kdepth    init      1     ; Vibrato depth, 0 to 3
kcut      init      1986  ; Cutoff (Hz), 300 to 8000
kpan      init      0.5   ; Pan, 0 to 1
ksend     init      0.2   ; Reverb, 0 to 1

aenv      =         transegr:a(0, 0.453, 1, 1.0, 2.242, -1, 0)

klfo_pulse_width =         lfo(0.125, 5.72 * kvib, 1)
klfo_saw  =         lfo(0.021 * kdepth, 5.04 * kvib, 1)
klfo_pulse =         lfo(0.013 * kdepth, 3.5, 1)

asaw      =         vco2(iamp, icps * (1 + klfo_saw))
apulse    =         vco2(iamp, icps * (1.00004 + klfo_pulse), 2, 0.625 + klfo_pulse_width)

aout      =         sum(asaw, apulse) * 0.0625 * aenv

ikeyfollow =         1 + exp( (icps - 50) / 10000)

aout      =         butterlp(aout, kcut * ikeyfollow)

aL, aR    pan2      aout, kpan
          outs      aL*5.9, aR*5.9
garvL     =         garvL + aL * ksend
garvR     =         garvR + aR * ksend
          endin

          instr     99    ; the reverb of the library's mixer
ksize     init      0.7   ; Reverb size, 0.3 to 0.97
aL, aR    reverbsc  garvL, garvR, ksize, 12000
          outs      aL*5.9, aR*5.9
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
