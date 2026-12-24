<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-01d11-random-walk2-modern.csd: A Walk Whose Steps Are Random Too
// Martin Neukom. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 10, 1)

// example by martin neukom

// random frequency
instr 1

  kx:k = random:k(-p6, p6)
  freq:k = p5 * 2^kx
  aout:a = oscil:a(p4, freq, 1)
  outall aout * 8.5

endin

// random change of frequency
instr 2

  kx:k init 0.5
  freq:k = p5 * 2^kx
  kv:k = random:k(-p6, p6)
  kv = kv * (1 - p7)
  kx = kx + kv
  aout:a = oscil:a(p4, freq, 1)
  outall aout * 8.5

endin

// random change of change of frequency
instr 3
  kv:k init 0
  kx:k init 0.5
  freq:k = p5 * 2^kx
  ka:k = random:k(-p7, p7)
  kv = kv + ka
  kv = kv * (1 - p8)
  kx = kx + kv
  kv = (kx < -p6 || kx > p6 ? -kv : kv)
  aout:a = oscili:a(p4, freq, 1)
  outall aout * 8.5

endin
</CsInstruments>
<CsScore>
//  i1  p4  p5  p6
//  i2  p4  p5  p6  p7
//   amp  c_fr  rand  damp
//  i2 0 20  .1  600  0.01  0.001
//   amp  c_fr  d_fr  rand  damp
//   amp  c_fr  rand
//  i1 0 20  .1  600  0.5
//  i3  p4  p5  p6  p7  p8
i 3 0 20 .1 600 1 0.001 0.001
</CsScore>
</CsoundSynthesizer>
