<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-futile-1-modern.csd: Futile Movement: Endless Glissando
// Iain McCurdy. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSine@global:i = ftgen(0, 0, 4097, 10, 1)
gOctFn@global:i = ftgen(0, 0, 1024, -20, 6, 1, 1)  // spectral envelope (applied across the pitch range of the texture)

alwayson 1
instr 1999                                         // the end
  event_i "e", 0, 30
endin

instr 1
  Amp:k = 0.2
  OctCnt:i = 7                                     // range of texture (in octaves)
  BasFrq:i = 220                                   // centre frequency
  Brite:k = 0                                      // shift entire texture (in octaves)
  kTone:k = phasor:k(0.1)                          // ramp waveform (range 0 - 1), frequency 0.1 hz.
  a1:a = hsboscil(Amp, kTone, Brite, BasFrq, gSine, gOctFn, OctCnt)
  outall a1 * 4.8
endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
