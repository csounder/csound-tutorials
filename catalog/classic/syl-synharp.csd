<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syl-synharp.csd: Live Code Synth: SynHarp
; Steven Yi. From The Csound Catalog: Steven Yi: Live Coding. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvL     init      0
garvR     init      0

; Synth Harp subtracitve Synth
          instr     1
icps      =         cpsmidinn(p4)
iamp      =         p5 / 127 * 0.3
kbright   init      1    ; Brightness, 0.2 to 3
kres      init      0.5  ; Resonance, 0.5 to 24
kpan      init      0.5  ; Pan, 0 to 1
ksend     init      0.2  ; Reverb, 0 to 1

asig      =         vco2(iamp, icps)
asig      +=        vco2(iamp, icps * 0.9993423423)
asig      +=        vco2(iamp, icps * 1.00093029423048)

ioct      =         octcps(icps)

asig      =         zdf_ladder(asig, limit:a((cpsoct(limit(linseg:a(ioct + 4, 0.015, ioct + 2, 0.2, ioct), 4.25, 14))) * kbright, 20, 18000), kres)
asig      =         zdf_2pole(asig, icps * 0.5, 0.5, 1)

asig      *=        linen:a(1, 0.012, p3, 0.01)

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
