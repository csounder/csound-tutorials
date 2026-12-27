<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mta-blur-left-right.csd: Two Blurs, Left and Right
; Richard Boulanger. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE KNOBS
gkInputLvl init      -3           ; Input level, -90 to 0
gkBlurTimeL init      0.618       ; Time L, 0.01 to 3
gkBlurRateL init      1.53        ; Rate L, 0 to 2
gkBlurDepthL init      1.35       ; Depth L, 0.1 to 2
gkBlurTimeR init      0.618       ; Time R, 0.01 to 3
gkBlurRateR init      0.53        ; Rate R, 0 to 2
gkBlurDepthR init      0.35       ; Depth R, 0.1 to 3
gkAtt_table init      3           ; Att table, 1 to 7: 128 | 256 | 512 | 1024 | 2048 | 4096 | 8192
gkDryWetMix init      0.99        ; Dry/wet, 0 to 1
gkVerbLvl init      0.65          ; Reverb, 0 to 1
gaPVSblurL init      0
gaPVSblurR init      0

gaRvbL    init      0
gaRvbR    init      0

; FFT attribute tables - from Iain McCurdy
giFFTattributes1 ftgen     0, 0, 4, -2, 128, 64, 128, 1
giFFTattributes2 ftgen     0, 0, 4, -2, 256, 128, 256, 1
giFFTattributes3 ftgen     0, 0, 4, -2, 512, 128, 512, 1
giFFTattributes4 ftgen     0, 0, 4, -2, 1024, 256, 1024, 1
giFFTattributes5 ftgen     0, 0, 4, -2, 2048, 512, 2048, 1
giFFTattributes6 ftgen     0, 0, 4, -2, 4096, 1024, 4096, 1
giFFTattributes7 ftgen     0, 0, 4, -2, 8192, 2048, 8192, 1

          instr     Input

aL        diskin2   "drumloop.aif", 1, 0, 1 ; THE LIVE INPUT
aR        =         aL
          vincr     gaPVSblurL, aL * ampdbfs(gkInputLvl)
          vincr     gaPVSblurR, aR * ampdbfs(gkInputLvl)
          endin

          instr     PVSblur

          denorm    gaPVSblurL, gaPVSblurR
gaMixIn   =         (gaPVSblurL + gaPVSblurR) * .5

kBlurTimeL =         gkBlurTimeL
kLFORateL =         gkBlurRateL
kLFODepthL =         gkBlurDepthL
kBlurTimeR =         gkBlurTimeR
kLFORateR =         gkBlurRateR
kLFODepthR =         gkBlurDepthR

; SET FFT ATTRIBUTES - from Iain McCurdy
katt_table =         gkAtt_table  ; FFT atribute table
katt_table init      4
ktrig     changed   katt_table
          if ktrig==1 then
          reinit    update
          endif
update:
iFFTsize  table     0, giFFTattributes1 + i(katt_table) - 1
ioverlap  table     1, giFFTattributes1 + i(katt_table) - 1
iwinsize  table     2, giFFTattributes1 + i(katt_table) - 1
iwintype  table     3, giFFTattributes1 + i(katt_table) - 1

kLFOL     lfo       kLFODepthL, kLFORateL, 1
kLFOR     lfo       kLFODepthR, kLFORateR, 1

fSigLR    pvsanal   gaMixIn, iFFTsize, ioverlap, iwinsize, iwintype

fBlurL    pvsblur   fSigLR, kBlurTimeL + kLFOL, 1
fBlurR    pvsblur   fSigLR, kBlurTimeR + kLFOR, 1

aBlurL    pvsynth   fBlurL
aBlurR    pvsynth   fBlurR

kDryWetMix =         gkDryWetMix

aDryWetMixL ntrpol    gaPVSblurL, aBlurL, kDryWetMix
aDryWetMixR ntrpol    gaPVSblurR, aBlurR, kDryWetMix

          outs      (aDryWetMixL*3)*.56, (aDryWetMixR*3)*.56

          clear     gaPVSblurL, gaPVSblurR

          vincr     gaRvbL, aDryWetMixL*gkVerbLvl
          vincr     gaRvbR, aDryWetMixR*gkVerbLvl

          endin

          instr     Reverb
          denorm    gaRvbL, gaRvbR
aL, aR    reverbsc  gaRvbL, gaRvbR, .8, 10000
          outs      aL*.56, aR*.56
          clear     gaRvbL, gaRvbR
          endin
</CsInstruments>
<CsScore>
i "Input"   0 14
i "PVSblur" 0 14
i "Reverb"  0 14
e
</CsScore>
</CsoundSynthesizer>
