<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lfx-stepped.csd: LiveFX 9: Stepped Filter
; Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gaRezzyL  init      0
gaRezzyR  init      0

          instr     Input
kInputGain init      1      ; Input gain, 0 to 1
kRezzyLvl init      0.96    ; Rezzy VCF, 0 to 1
aL        diskin2   "drumloop.aif", 1, 0, 1 ; in place of the live input
aR        =         aL

aL        =         aL * kInputGain
aR        =         aR * kInputGain

          vincr     gaRezzyL, aL*kRezzyLvl
          vincr     gaRezzyR, aR*kRezzyLvl

          endin

          instr     Rezzy
kDryWet   init      0.95    ; Dry/wet, 0 to 1
kRezzyCutL init      300    ; Rezzy cutoff left, 250 to 1200
kRezzyRezL init      18     ; Rezzy resonance left, 1 to 21
kRezzyCutR init      400    ; Rezzy cutoff right, 250 to 1200
kRezzyRezR init      18     ; Rezzy resonance right, 1 to 21
kRandRateL init      10     ; Random rate left, 0.5 to 50
kRandDepthL init      0.75  ; Random depth left, 0 to 0.99
kRandRateR init      19     ; Random rate right, 0.5 to 50
kRandDepthR init      0.75  ; Random depth right, 0 to 0.99
          denorm    gaRezzyL, gaRezzyR

k1        randh     kRezzyCutL*kRandDepthL, kRandRateL
k2        randh     kRezzyCutR*kRandDepthR, kRandRateR

aL        rezzy     gaRezzyL, kRezzyCutL+k1, kRezzyRezL
aR        rezzy     gaRezzyR, kRezzyCutR+k2, kRezzyRezR

amixL     ntrpol    gaRezzyL*.56, aL*.56, kDryWet
amixR     ntrpol    gaRezzyR*.56, aR*.56, kDryWet

          outs      amixL*2.6, amixR*2.6

          clear     gaRezzyL, gaRezzyR

          endin
</CsInstruments>
<CsScore>
i "Input" 0 24
i "Rezzy" 0 24
e
</CsScore>
</CsoundSynthesizer>
