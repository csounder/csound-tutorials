<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mta-cheby-distorter-modern.csd: Distortion, Harmonic by Harmonic
// Ben Ward. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// the knobs
gGain@global:k init 1                        // Gain, 0 to 1
gDistort@global:k init 0                     // Distortion amount, 0 to 1
gFreq1@global:k init 100                     // Oscil frequency, 50 to 1000
gAmp1@global:k init 1                        // Oscil amp, 0 to 1
gCoeff0@global:k init 0                      // Coefficient 0, 0 to 1
gCoeff1@global:k init 0                      // Coefficient 1, 0 to 1
gCoeff2@global:k init 0                      // Coefficient 2, 0 to 1
gCoeff3@global:k init 0                      // Coefficient 3, 0 to 1
gCoeff4@global:k init 0                      // Coefficient 4, 0 to 1
gCoeff5@global:k init 0                      // Coefficient 5, 0 to 1
// Initialize the global variables.

gsine@global:i = ftgen(1, 0.0, 1024, 9, 1, 1, 0)
gshape@global:i = ftgen(2, 0.0, 256, 13, 1, 1, 0, 1)
gshapeDist@global:i = ftgen(3, 0.0, 256, 13, 1, 1, 0, 1)

instr 1
  kGain:k = gGain
  amount:k = gDistort
  freq:k = gFreq1
  kamp:k = gAmp1

  co0:k = gCoeff0
  co1:k = gCoeff1
  co2:k = gCoeff2
  co3:k = gCoeff3
  co4:k = gCoeff4
  co5:k = gCoeff5

  update:k = changed(co0, co1, co2, co3, co4, co5)

  if update == 1 then

  if (active:k(nstrnum("UpdateWaveshape")) <= 0) then
  event "i", "UpdateWaveshape", 0, 0.01, co0, co1, co2, co3, co4, co5
  endif

  endif

  // kporttime      linseg      0, 0.001, 0.05               ; portamento time ramps up from zero for smoothing k-rate changes

  porttime:k = 0.01

  kamp = portk(kamp, porttime)
  amount = portk(amount, porttime)
  freq = portk(freq, porttime)

  aAmp:a = a(kamp)
  asin:a = poscil:a(aAmp, freq, gsine)

  a1:a = diskin2:a("drumloop.aif", 1, 0, 1)  // the live input
  OwnR_1:a = a1
  a2:a = diskin2:a("drumloop.aif", 1, 0, 1)  // the live input
  OwnR_2:a = a2

  dist1:a = distort(asin, amount, 2)
  dist2:a = distort(asin, amount, 2)

  kGain = portk(kGain, porttime)

  aGain:a = a(kGain)

  out1:a = aGain * dist1
  out2:a = aGain * dist2

  outs out1 * 0.85, out2 * 0.85
endin

instr UpdateWaveshape

  gshape = ftgen(2, 0.0, 256, 13, 1, 1, p4, p5, p6, p7, p8, p9)

endin
</CsInstruments>
<CsScore>
i 1 0 14
e
</CsScore>
</CsoundSynthesizer>
