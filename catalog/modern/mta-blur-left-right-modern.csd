<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mta-blur-left-right-modern.csd: Two Blurs, Left and Right
// Richard Boulanger. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// the knobs
gInputLvl@global:k init -3      // Input level, -90 to 0
gBlurTimeL@global:k init 0.618  // Time L, 0.01 to 3
gBlurRateL@global:k init 1.53   // Rate L, 0 to 2
gBlurDepthL@global:k init 1.35  // Depth L, 0.1 to 2
gBlurTimeR@global:k init 0.618  // Time R, 0.01 to 3
gBlurRateR@global:k init 0.53   // Rate R, 0 to 2
gBlurDepthR@global:k init 0.35  // Depth R, 0.1 to 3
gAtt_table@global:k init 3      // Att table, 1 to 7: 128 | 256 | 512 | 1024 | 2048 | 4096 | 8192
gDryWetMix@global:k init 0.99   // Dry/wet, 0 to 1
gVerbLvl@global:k init 0.65     // Reverb, 0 to 1
gPVSblurL@global:a init 0
gPVSblurR@global:a init 0

gRvbL@global:a init 0
gRvbR@global:a init 0

// FFT attribute tables - from Iain McCurdy
gFFTattributes1@global:i = ftgen(0, 0, 4, -2, 128, 64, 128, 1)
gFFTattributes2@global:i = ftgen(0, 0, 4, -2, 256, 128, 256, 1)
gFFTattributes3@global:i = ftgen(0, 0, 4, -2, 512, 128, 512, 1)
gFFTattributes4@global:i = ftgen(0, 0, 4, -2, 1024, 256, 1024, 1)
gFFTattributes5@global:i = ftgen(0, 0, 4, -2, 2048, 512, 2048, 1)
gFFTattributes6@global:i = ftgen(0, 0, 4, -2, 4096, 1024, 4096, 1)
gFFTattributes7@global:i = ftgen(0, 0, 4, -2, 8192, 2048, 8192, 1)

instr Input

  aL:a = diskin2:a("drumloop.aif", 1, 0, 1) // the live input
  aR:a = aL
  vincr gPVSblurL, aL * ampdbfs(gInputLvl)
  vincr gPVSblurR, aR * ampdbfs(gInputLvl)
endin

instr PVSblur

  denorm gPVSblurL, gPVSblurR
  gMixIn@global:a = (gPVSblurL + gPVSblurR) * 0.5

  BlurTimeL:k = gBlurTimeL
  LFORateL:k = gBlurRateL
  LFODepthL:k = gBlurDepthL
  BlurTimeR:k = gBlurTimeR
  LFORateR:k = gBlurRateR
  LFODepthR:k = gBlurDepthR

  // SET FFT ATTRIBUTES - from Iain McCurdy
  att_table:k = gAtt_table      // FFT atribute table
  att_table init 4
  trig:k = changed(att_table)
  if trig == 1 then
  reinit update
  endif
update:
  FFTsize:i = table:i(0, gFFTattributes1 + i(att_table) - 1)
  overlap:i = table:i(1, gFFTattributes1 + i(att_table) - 1)
  winsize:i = table:i(2, gFFTattributes1 + i(att_table) - 1)
  wintype:i = table:i(3, gFFTattributes1 + i(att_table) - 1)

  LFOL:k = lfo:k(LFODepthL, LFORateL, 1)
  LFOR:k = lfo:k(LFODepthR, LFORateR, 1)

  fSigLR:f = pvsanal(gMixIn, FFTsize, overlap, winsize, wintype)

  fBlurL:f = pvsblur(fSigLR, BlurTimeL + LFOL, 1)
  fBlurR:f = pvsblur(fSigLR, BlurTimeR + LFOR, 1)

  BlurL:a = pvsynth(fBlurL)
  BlurR:a = pvsynth(fBlurR)

  DryWetMix:k = gDryWetMix

  DryWetMixL:a = ntrpol:a(gPVSblurL, BlurL, DryWetMix)
  DryWetMixR:a = ntrpol:a(gPVSblurR, BlurR, DryWetMix)

  outs (DryWetMixL * 3) * 0.56, (DryWetMixR * 3) * 0.56

  clear gPVSblurL, gPVSblurR

  vincr gRvbL, DryWetMixL * gVerbLvl
  vincr gRvbR, DryWetMixR * gVerbLvl

endin

instr Reverb
  denorm gRvbL, gRvbR
  aL:a, aR:a reverbsc gRvbL, gRvbR, 0.8, 10000
  outs aL * 0.56, aR * 0.56
  clear gRvbL, gRvbR
endin
</CsInstruments>
<CsScore>
i "Input"   0 14
i "PVSblur" 0 14
i "Reverb"  0 14
e
</CsScore>
</CsoundSynthesizer>
