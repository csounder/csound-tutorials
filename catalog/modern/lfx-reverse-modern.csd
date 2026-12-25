<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lfx-reverse-modern.csd: LiveFX 10: Reverse
// Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gReverseL@global:a init 0
gReverseR@global:a init 0

instr Input
  InputGain:k init 1                    // Input gain, 0 to 1
  ReverseLvl:k init 0.97                // Reverse, 0 to 1
  aL:a = diskin2:a("fox.wav", 1, 0, 1)  // in place of the live input
  aR:a = aL

  aL = aL * InputGain
  aR = aR * InputGain

  vincr gReverseL, aL * ReverseLvl
  vincr gReverseR, aR * ReverseLvl

endin

instr Reverse
  DryWet:k init 0.9                     // Dry/wet, 0 to 1
  ReverseTimeLKnob:k init 2             // Reverse time left, 0.618 to 6
  ReverseTimeRKnob:k init 2             // Reverse time right, 0.618 to 6
  denorm gReverseL, gReverseR

  ReverseTimeL:k init 0.5
  trigL:k = changed(ReverseTimeLKnob)
  if trigL=1 then
  ReverseTimeL = ReverseTimeLKnob
  reinit UPDATE
  endif

  ReverseTimeR:k init 0.5
  trigR:k = changed(ReverseTimeRKnob)
  if trigR=1 then
  ReverseTimeR = ReverseTimeRKnob
  reinit UPDATE
  endif

UPDATE:

  timeL:i = i(ReverseTimeL)
  ptrL:a = phasor:a(2 / timeL)
  ptrL = ptrL * timeL
  ienvL:i = ftgentmp(0, 0, 1024, 7, 0, (1024 * 0.01), 1, (1024 * 0.98), 1, (0.01 * 1024), 0)
  aenvL:a = poscil:a(1, 2 / timeL, ienvL)
  bufferL:a delayr timeL
  tapL1:a = deltap3(ptrL)
  delayw gReverseL
  buffer1:a delayr timeL
  tapR1:a = deltap3(ptrL)
  delayw gReverseR
  rireturn

  aL1:a = tapL1 * aenvL
  aR1:a = tapR1 * aenvL

  timeR:i = i(ReverseTimeR)
  ptrR:a = phasor:a(2 / timeR)
  ptrR = ptrR * timeR
  ienvR:i = ftgentmp(0, 0, 1024, 7, 0, (1024 * 0.01), 1, (1024 * 0.98), 1, (0.01 * 1024), 0)
  aenvR:a = poscil:a(1, 2 / timeR, ienvR)
  bufferR:a delayr timeR
  tapL2:a = deltap3(ptrR)
  delayw gReverseL
  bufferR delayr timeR
  tapR2:a = deltap3(ptrR)
  delayw gReverseR
  rireturn
  aL2:a = tapL2 * aenvR
  aR2:a = tapR2 * aenvR

  aL:a = (aL1 + aL2) * 0.5
  aR:a = (aR1 + aR2) * 0.5

  mixL:a = ntrpol:a(gReverseL, aL, DryWet)
  mixR:a = ntrpol:a(gReverseR, aR, DryWet)

  outs mixL, mixR

  clear gReverseL, gReverseR
endin
</CsInstruments>
<CsScore>
i "Input"   0 24
i "Reverse" 0 24
e
</CsScore>
</CsoundSynthesizer>
