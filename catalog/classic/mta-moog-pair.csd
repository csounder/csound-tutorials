<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mta-moog-pair.csd: A Moog Filter for Each Ear
; Richard Boulanger. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE KNOBS
gkInputGain init      1    ; Input gain, 0 to 1
gkMoogLvl init      0.99   ; Moog VCF, 0 to 1
gkMoogCutL init      200   ; Moog cut L, 40 to 4000
gkMoogRezL init      0.7   ; Moog resonance L, 0 to 1
gkMoogCutR init      300   ; Moog cut R, 40 to 4000
gkMoogRezR init      0.8   ; Moog resonance R, 0 to 1
gkDryWet  init      0.9    ; Dry/wet, 0 to 1
gkVerbLvl init      0.8    ; Reverb, 0 to 1
gkVerbSize init      0.8   ; Reverb size, 0.2 to 1
gkVerbDamp init      8000  ; Reverb damp, 20 to 12000
gaMoogL   init      0
gaMoogR   init      0
gaVerbL   init      0
gaVerbR   init      0

          instr     Input

; audio input
aL        diskin2   "drumloop.aif", 1, 0, 1 ; THE LIVE INPUT
aR        =         aL

aL        =         aL * gkInputGain
aR        =         aR * gkInputGain

          vincr     gaMoogL, aL*gkMoogLvl
          vincr     gaMoogR, aR*gkMoogLvl

          endin

          instr     MoogVCF
          denorm    gaMoogL, gaMoogR

aL        moogvcf2  gaMoogL, gkMoogCutL, gkMoogRezL
aR        moogvcf2  gaMoogR, gkMoogCutR, gkMoogRezR

aL        clip      aL, 1, .99
aR        clip      aR, 1, .99

amixL     ntrpol    gaMoogL, aL, gkDryWet
amixR     ntrpol    gaMoogR, aR, gkDryWet

          vincr     gaVerbL, amixL*gkVerbLvl
          vincr     gaVerbR, amixR*gkVerbLvl

          outs      (amixL*3)*.74, (amixR*3)*.74

          clear     gaMoogL, gaMoogR
          endin

          instr     Reverb
          denorm    gaVerbL, gaVerbR
aL, aR    reverbsc  gaVerbL, gaVerbR, gkVerbSize, gkVerbDamp
amixL     ntrpol    gaVerbL, aL, gkDryWet
amixR     ntrpol    gaVerbR, aR, gkDryWet
          outs      amixL*.74, amixR*.74
          clear     gaVerbL, gaVerbR
          endin
</CsInstruments>
<CsScore>
i "Input"   0 14
i "MoogVCF" 0 14
i "Reverb"  0 14
e
</CsScore>
</CsoundSynthesizer>
