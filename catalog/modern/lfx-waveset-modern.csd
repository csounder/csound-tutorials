<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lfx-waveset-modern.csd: LiveFX 12: Waveset Distortion
// Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gWavesetL@global:a init 0
gWavesetR@global:a init 0

instr LiveFX1
  WavesetLvl:k init 0.96                                  // Waveset, 0 to 1
  InputGain:k init 1                                      // Input gain, 0 to 1
  aL:a = diskin2:a("sing.wav", 1, 0, 1)                   // in place of the live input
  aR:a = aL

  aL = aL * InputGain
  aR = aR * InputGain

  vincr gWavesetL, aL * WavesetLvl
  vincr gWavesetR, aR * WavesetLvl
endin

instr Waveset
  WavesetModL:k init 3                                    // Waveset change left, 1.1 to 14
  WavesetModR:k init 14                                   // Waveset change right, 1.2 to 24
  DryWetKnob:k init 0.99                                  // Dry/wet, 0 to 1
  denorm gWavesetL, gWavesetR
  MovedL:k = changed2(WavesetModL)
  if MovedL=1 then
  reinit UPDATE
  MovedL = 0
  endif

  MovedR:k = changed2(WavesetModR)
  if MovedR=1 then
  reinit UPDATE
  MovedR = 0
  endif

UPDATE:
  Gate:k = adsr:k(0.1, 0.1, 1, 0.1)

  aL:a = waveset(gWavesetL * Gate, WavesetModL, 44100 * 12) // memory for twelve seconds
  aR:a = waveset(gWavesetR * Gate, WavesetModR, 44100 * 12) // memory for twelve seconds

  DryWet:k = DryWetKnob

  mixL:a = ntrpol:a(gWavesetL, aL, DryWet)
  mixR:a = ntrpol:a(gWavesetR, aR, DryWet)

  outs mixL, mixR

  clear gWavesetL, gWavesetR
endin
</CsInstruments>
<CsScore>
i "LiveFX1" 0 24
i "Waveset" 0 24
e
</CsScore>
</CsoundSynthesizer>
