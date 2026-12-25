<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lfx-freeze-modern.csd: LiveFX 14: Spectral Freeze
// Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gPVSfreezeL@global:a init 0
gPVSfreezeR@global:a init 0
gRevL@global:a init 0
gRevR@global:a init 0

instr LiveFX1
  InputGainKnob:k init 1                              // Input gain, 0 to 1
  FreezeLvl:k init 0.96                               // Freeze, 0 to 1
  aL:a = diskin2:a("sing.wav", 1, 0, 1)               // in place of the live input
  aR:a = aL

  InputGain:k = InputGainKnob

  aL = aL * InputGain
  aR = aR * InputGain

  vincr gPVSfreezeL, aL * FreezeLvl
  vincr gPVSfreezeR, aR * FreezeLvl
endin

instr PVSfreeze                                       // from Heintz
  DryWetKnob:k init 0.96                              // Dry/wet, 0 to 1
  FreezeFrqRate:k init 1.1                            // Freeze frequency rate, 0.3 to 2
  FreezeAmpRate:k init 1.5                            // Freeze amplitude rate, 0.3 to 2
  ProbMin:k init 0.6                                  // Freeze probability min, 0.4 to 3
  ProbMax:k init 1.5                                  // Freeze probability max, 0.4 to 3
  denorm gPVSfreezeL, gPVSfreezeR

  aIn:a = (gPVSfreezeL + gPVSfreezeR) * 0.5

  fftsize:i = 256
  overlap:i = fftsize / 2
  winsize:i = fftsize
  winshape:i = 1                                      // von-Hann window

  frq:k = randomh:k(ProbMin, ProbMax, FreezeFrqRate)  // probability of freezing freqs:
  amp:k = randomh:k(ProbMin, ProbMax, FreezeAmpRate)  // probability of freezing amps:
  fftin:f = pvsanal(aIn, fftsize, overlap, winsize, winshape) // fft-analysis of file
  freeze:f = pvsfreeze(fftin, amp, frq)               // freeze amps or freqs independently
  aOut:a = pvsynth(freeze)

  DryWet:k = DryWetKnob

  mixL:a = ntrpol:a(aIn, aOut, DryWet)
  mixR:a = ntrpol:a(aIn, aOut, DryWet)

  outs mixL * 2.5, mixR * 2.5

  clear gPVSfreezeL, gPVSfreezeR

endin
</CsInstruments>
<CsScore>
i "LiveFX1"   0 24
i "PVSfreeze" 0 24
e
</CsScore>
</CsoundSynthesizer>
