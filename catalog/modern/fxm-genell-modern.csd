<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-genell-modern.csd: Twenty-Four Partials in a Reverb
// Anders Genell. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gtsize@global:i = 16384
gwave@global:i = ftgen(1, 0, gtsize, 7, 0, gtsize / 2, 1, 0, -1, gtsize / 2, 0)

// Generate three empty tables for adsynt...
gfrqs@global:i = ftgen(2, 0, 32, 7, 0, 32, 0)
// ...for freqency
gamps@global:i = ftgen(3, 0, 32, 7, 0, 32, 0)
// ...amplitude
gphas@global:i = ftgen(4, 0, 32, 7, 0, 32, 0)
// and phase parameters

instr 1

  cnt:i = 24

  freqfund:k = 55

  index:k = 0
loop:
  rndamp:k init 0.01
  res:k = rand:k(rndamp, 2, 0, i(rndamp))
  freqharmonic:k = 1 + res
  phase:k = 2
  ampharmonic:k = 1

  // Write amps to table for adsynt.
  tablew ampharmonic, index, gamps

  // Write freqs to table for adsynt.
  tablew freqharmonic, index, gfrqs

  // Write phase to table for adsynt
  tablew phase, index, gphas

  index = index + 1

  if (index < cnt) then
  kgoto loop
  endif

  abuzz:a = adsynt2(0.5, freqfund, gwave, gfrqs, gamps, cnt, gphas)

  alp:a = mvclpf3(abuzz, 200, 0.1)

  env:a = adsr:a(0.1, 0.0001, 1, 0.1)

  galp@global:a = alp * env

endin

instr 10
  outL:a, outR:a reverbsc galp / 2, galp / 2, 0.8, 500, sr, 0.5, 1
  outL = dcblock(outL)
  outR = dcblock(outR)
  outs outL * 3.2, outR * 3.2

  galp = 0

endin
</CsInstruments>
<CsScore>
i 1  0 10
i 10 0 20
e
</CsScore>
</CsoundSynthesizer>
