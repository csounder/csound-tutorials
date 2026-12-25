<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// orc-gbuzz-formant-modern.csd: gbuzz through fofilter
// Giorgio Zucco. From The Csound Catalog: Orchestras That Waited for a Score. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 4096, -7, 0, 1024, 1, 2048, .6, 1024, 0)

gifn@global:i = ftgen(1, 0, 16384, 11, 1)

gsig1@global:a init 0
gsig2@global:a init 0

instr 1
  // additiva di parziali cosinusoidali

  cps:k = p5                                 // frequenza
  knh:k = p6                                 // numero di armoniche
  klh:k = 1                                  // armonica piï¿½ bassa
  mul:k = linseg:k(0, p3 / 2, 1, p3 / 2, 0)  // incrementa l'ampiezza delle parziali

  vib:k = lfo:k(8, 2)

  // env
  env:i = 2
  amp:i = ampdb(p4)

  k2:k = poscil:k(amp, 1 / p3, env)

  sig:a = gbuzz(k2, cps + vib, knh, klh, mul, 1)
  // asig buzz k2,kcps+kvib,knh,1

  // fofilter
  freq:k = p7
  ris:k = 0.007
  dec:k = 0.04
  filt:a = fofilter(sig, freq, ris, dec)

  // pan
  ipan:i = random:i(0, 1)
  aL:a, aR:a pan2 filt, ipan

  out1:a = clip(aL, 0, ampdb(80))            // limiter
  out2:a = clip(aR, 0, ampdb(80))

  declick:k = linseg:k(0, 0.02, 1, p3 - 0.04, 1, 0.02, 0, 0.01, 0)

  outs (out1 * declick) / 44888, (out2 * declick) / 44888

  vincr gsig1, out1 * declick
  vincr gsig2, out2 * declick

endin

instr 2                                      // reverb

  aL:a, aR:a reverbsc gsig1, gsig2, 0.8, 12000, sr, 0.5, 1

  a1:a = dcblock2(aL)
  a2:a = dcblock2(aR)

  outs a1 / 44888, a2 / 44888

  clear gsig1
  clear gsig2

endin
</CsInstruments>
<CsScore>
// score written for this library
i 1 0    4  72 110  12 900
i 1 1.9  4  72 165  10 1400
i 1 3.8  4  72 220  9  700
i 1 5.7  4  72 330  6  2000
i 1 7.6  4  72 98   14 600
i 1 9.5  4  72 147  11 1200
i 1 11.4 4  72 294  7  2400
i 1 13.3 4  72 440  5  1600
i 1 15.2 4  72 82.4 18 800
i 1 17.1 4  72 247  8  3000
i 2 0    25
e
</CsScore>
</CsoundSynthesizer>
