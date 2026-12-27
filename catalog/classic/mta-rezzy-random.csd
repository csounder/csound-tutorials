<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mta-rezzy-random.csd: Two Restless Resonant Filters
; Richard Boulanger. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE KNOBS
gkInputGain init      1     ; Input gain, 0 to 1
gkRezzyLvl init      0.96   ; Rezzy VCF, 0 to 1
gkRandDepthL init      100  ; Random depth L, 0 to 2000
gkRandRateL init      10    ; Random rate L, 1 to 20
gkRandDepthR init      100  ; Random depth R, 0 to 2000
gkRandRateR init      9     ; Random rate R, 1 to 20
gkRezzyCutL init      400   ; Rezzy cut L, 20 to 1500
gkRezzyRezL init      15    ; Rezzy resonance L, 10 to 30
gkRezzyCutR init      400   ; Rezzy cut R, 20 to 1500
gkRezzyRezR init      15    ; Rezzy resonance R, 10 to 30
gkDryWet  init      0.95    ; Dry/wet, 0 to 1
gkVerbLvl init      0.9     ; Reverb, 0 to 1
gkVerbSize init      0.8    ; Reverb size, 0.2 to 1
gkVerbDamp init      8000   ; Reverb damp, 20 to 12000
gaRezzyL  init      0
gaRezzyR  init      0
gaVerbL   init      0
gaVerbR   init      0

          instr     Input

; audio input
aL        diskin2   "drumloop.aif", 1, 0, 1 ; THE LIVE INPUT
aR        =         aL

aL        =         aL * gkInputGain
aR        =         aR * gkInputGain

          vincr     gaRezzyL, aL*gkRezzyLvl
          vincr     gaRezzyR, aR*gkRezzyLvl

          endin

          instr     Rezzy
          denorm    gaRezzyL, gaRezzyR

k1        randh     gkRandDepthL, gkRandRateL
k2        randh     gkRandDepthR, gkRandRateR

aL        rezzy     gaRezzyL, (gkRezzyCutL+k1), (gkRezzyCutL+k1)/(gkRezzyRezL)
aR        rezzy     gaRezzyR, (gkRezzyCutR+k2), (gkRezzyCutR+k2)/(gkRezzyRezR)

aL        clip      aL, 1, .8
aR        clip      aR, 1, .8

amixL     ntrpol    gaRezzyL*.56, aL*.56, gkDryWet
amixR     ntrpol    gaRezzyR*.56, aR*.56, gkDryWet

          vincr     gaVerbL, amixL*gkVerbLvl
          vincr     gaVerbR, amixR*gkVerbLvl

          outs      amixL*2.4, amixR*2.4

          clear     gaRezzyL, gaRezzyR
          endin

          instr     Reverb
          denorm    gaVerbL, gaVerbR
aL, aR    reverbsc  gaVerbL, gaVerbR, gkVerbSize, gkVerbDamp
amixL     ntrpol    gaVerbL*.6, aL*.6, gkDryWet
amixR     ntrpol    gaVerbR*.6, aR*.6, gkDryWet
          outs      amixL*2.4, amixR*2.4
          clear     gaVerbL, gaVerbR
          endin
</CsInstruments>
<CsScore>
i "Input"  0 14
i "Rezzy"  0 14
i "Reverb" 0 14
e
</CsScore>
</CsoundSynthesizer>
