<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// orc-fof-choir-modern.csd: Fof Choir
// Giorgio Zucco. From The Csound Catalog: Orchestras That Waited for a Score. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 4096, -20, 2)

gifn@global:i = ftgen(1, 0, 16384, 11, 1)
gshape@global:i = ftgen(10, 0, 8192, 19, 0.5, 0.5, 270, 0.5)

gsig1@global:a init 0
gsig2@global:a init 0

instr 1

  func:i = 1
  env:i = 2

  amp:k = poscil:k(ampdb(p4), 1 / p3, env)

  // formanti
  form1:k = line:k(p6, p3, p7)

  // larghezza di banda delle formanti
  bn1:k = line:k(p8, p3, p9)

  fund:k = p5
  oct:k = 0
  // 0.003,0.02,0.007 valori consigliati per la sintesi vocale
  ris:k = 0.003
  kdur:k = 0.02
  dec:k = 0.007
  olaps:i = 100
  fna:i = 1    // funzione sinusoide
  fnb:i = 10   // funzione attack,decay
  idur:i = p3  // durata di fof

  // vibrato con componente random
  vib:k = jitter(4, 0.1, 20)
  kphs:k = 0   // No phase modulation (constant kphs)

  gliss:k = line:k(p10, p3, p11)

  a1:a = fof2(amp, fund + vib, form1, oct, bn1, ris, kdur, dec, olaps, fna, fnb, idur, kphs, gliss)

  aout:a = clip(a1, 0, ampdb(90))

  ipan:i = random:i(0, 1)
  aL:a, aR:a pan2 aout, ipan

  outs aL / 14895, aR / 14895

  vincr gsig1, aL
  vincr gsig2, aR

endin

instr 2        // reverb

  aL:a, aR:a reverbsc gsig1, gsig2, 0.8, 12000, sr, 0.5, 1

  a1:a = dcblock2(aL)
  a2:a = dcblock2(aR)

  outs a1 / 14895, a2 / 14895

  clear gsig1
  clear gsig2

endin
</CsInstruments>
<CsScore>
// score written for this library
i 1 0    4   74 110 450 420 70 70 0 0.03
i 1 2.4  3.5 74 165 700 650 80 80 0 0
i 1 4.5  3   74 220 700 650 80 80 0 0.03
i 1 6.3  3   74 196 300 320 60 60 0 -0.03
i 1 8.1  4   74 147 530 500 70 70 0 0
i 1 10.5 2.5 74 220 450 420 70 70 0 0
i 1 12   2.5 74 262 700 650 80 80 0 -0.03
i 1 13.5 2.5 74 247 300 320 60 60 0 0
i 1 15   5   74 110 450 420 70 70 0 0.03
i 1 18   5   74 165 530 500 70 70 0 -0.03
i 1 21   5   74 220 700 650 80 80 0 0
i 2 0    34
e
</CsScore>
</CsoundSynthesizer>
