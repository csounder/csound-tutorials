<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lfx-vcf.csd: LiveFX 25: Moog Filter and Reverb
; Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gaMoogL   init      0
gaMoogR   init      0
gaVerbL   init      0
gaVerbR   init      0

          instr     Input
kInputGain init      1    ; Input gain, 0 to 1
kMoogLvl  init      0.99  ; Moog VCF, 0 to 1

; audio input
aL        diskin2   "drumloop.aif", 1, 0, 1 ; in place of the live input
aR        =         aL

aL        =         aL * kInputGain
aR        =         aR * kInputGain

          vincr     gaMoogL, aL*kMoogLvl
          vincr     gaMoogR, aR*kMoogLvl

          endin

          instr     MoogVCF
kDryWet   init      0.9   ; Dry/wet, 0 to 1
kMoogCutL init      200   ; Moog cutoff left, 40 to 4000
kMoogRezL init      0.7   ; Moog resonance left, 0 to 1
kMoogCutR init      300   ; Moog cutoff right, 40 to 4000
kMoogRezR init      0.8   ; Moog resonance right, 0 to 1
kVerbLvl  init      0.8   ; Reverb, 0 to 1
          denorm    gaMoogL, gaMoogR

aL        moogvcf2  gaMoogL, kMoogCutL, kMoogRezL
aR        moogvcf2  gaMoogR, kMoogCutR, kMoogRezR

aL        clip      aL, 1, .99
aR        clip      aR, 1, .99

amixL     ntrpol    gaMoogL, aL, kDryWet
amixR     ntrpol    gaMoogR, aR, kDryWet

          vincr     gaVerbL, amixL*kVerbLvl
          vincr     gaVerbR, amixR*kVerbLvl

          outs      amixL, amixR

          clear     gaMoogL, gaMoogR
          endin

          instr     Reverb
kDryWet   init      0.9   ; Dry/wet, 0 to 1
kVerbSize init      0.8   ; Reverb size, 0.2 to 1
kVerbDamp init      8000  ; Reverb damp, 20 to 12000
          denorm    gaVerbL, gaVerbR
aL, aR    reverbsc  gaVerbL, gaVerbR, kVerbSize, kVerbDamp
amixL     ntrpol    gaVerbL, aL, kDryWet
amixR     ntrpol    gaVerbR, aR, kDryWet
          outs      amixL, amixR
          clear     gaVerbL, gaVerbR
          endin
</CsInstruments>
<CsScore>
i "Input"   0 24
i "MoogVCF" 0 24
i "Reverb"  0 24
e
</CsScore>
</CsoundSynthesizer>
