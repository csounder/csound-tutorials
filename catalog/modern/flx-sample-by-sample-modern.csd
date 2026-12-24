<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-sample-by-sample-modern.csd: One Sample at a Time
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr SimpleTest

  Fac:i = p4  // multiplier for each audio sample

  Sinus:a = poscil:a(0.1, 500)

  Indx:k = 0
  while Indx < ksmps do
  Sinus[Indx] = Sinus[Indx] * Fac + Sinus[Indx]
  Indx += 1
  od

  outs Sinus, Sinus

endin

instr PrintSampleIf

  aRnd:a = rnd31:a(1, 0, 1)

  BlkCnt:k init 0
  SmpCnt:k init 0

  Indx:k = 0
  while Indx < ksmps do
  if aRnd[Indx] > 0.99 then
  endif
  Indx += 1
  SmpCnt += 1
  od

  BlkCnt += 1

endin

instr PlaySampleIf

  aRnd:a = rnd31:a(1, 0, 1)
  aOut:a init 0

  BlkCnt:k init 0
  SmpCnt:k init 0

  Indx:k = 0
  while Indx < ksmps do
  if aRnd[Indx] > 0 && aRnd[Indx] < 1 / 10000 then
  aOut[Indx] = aRnd[Indx] * 10000
  else
  aOut[Indx] = 0
  endif
  Indx += 1
  od

  outs aOut, aOut

endin
</CsInstruments>
<CsScore>
i "SimpleTest"    0 1    1
i "SimpleTest"    2 1    3
i "SimpleTest"    4 1    -1
i "PrintSampleIf" 6 .033
i "PlaySampleIf"  8 10
</CsScore>
</CsoundSynthesizer>
