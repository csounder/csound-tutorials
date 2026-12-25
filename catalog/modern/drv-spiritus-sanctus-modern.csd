<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-spiritus-sanctus-modern.csd: Spiritus Sanctus 2
// Arthur B. Hunkins. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 11, 16, 1, .012)
Tab2@global:i = ftgen(2, 0, 512, 16, 0, 512, .8, 1)

gklh@global:k init 4

instr 1

  old:k init 0
  chord:k = randomh:k(4, 8.99, 0.2)            // the original had five buttons
  gklh = int(chord)
  gamp@global:k = 0.7 + 0.25 * lfo:k(1, 0.07)  // the sliders move by themselves here
  gamp = tab:k(gamp * 511, 2)
  gamp = gamp * 12000
  gamp = port(gamp, 0.2)
  mul:k = 0.75 + 0.25 * lfo:k(1, 0.05)
  mul = mul * 0.82
  mul = port(mul, 0.2)
  knh:k = 0.5 + 0.5 * lfo:k(1, 0.031)
  knh = (knh * 16) + 4
  knh = port(knh, 0.2)
  grand@global:k = 0.5 + 0.4 * lfo:k(1, 0.06)
  grand = (grand == 0 ? old : grand)
  old = grand
  grand = grand * 0.6
  grand = port(grand, 0.1)
  krand:k = rspline:k(-grand, grand, 0.6 * gklh, gklh)
  krand = port(krand, 0.01)
  aout:a = gbuzz(gamp + (krand * gamp), 200, knh, gklh, mul, 1)
  outs aout / 32768, (aout * 0.7) / 32768

endin

instr 2

  old:k init 0
  mul:k = 0.75 + 0.25 * lfo:k(1, 0.043)
  mul = mul * 0.82
  mul = port(mul, 0.2)
  knh:k = 0.5 + 0.5 * lfo:k(1, 0.037)
  knh = (knh * 16) + 4
  knh = port(knh, 0.2)
  freq:k = 0.5 + 0.4 * lfo:k(1, 0.09)
  freq = (freq == 0 ? old : freq)
  old = freq
  freq = freq * 0.15
  krand:k = rspline:k(-grand, grand, 0.6 * gklh, gklh)
  krand = port(krand, 0.01)
  aout:a = gbuzz(gamp + (krand * gamp), 200.05 + freq, knh, gklh, mul, 1)
  outs (aout * 0.7) / 32768, aout / 32768

endin
</CsInstruments>
<CsScore>
i 1 0 60
i 2 0 60
e
</CsScore>
</CsoundSynthesizer>
