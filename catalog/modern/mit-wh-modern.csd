<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-wh-modern.csd: Whistles
// Kopyc. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

gie0@global:i = 0.00001

// some whistle instruments

instr 1
  // a descending whew...

  amp:k = expseg:k(gie0, p3 / 10, p4, p3 - p3 / 10, gie0)
  pch:k = expseg:k(p5, p3 / 10, p5 + 100, p3 - p3 / 10, p5 / 4)
  nse:a = rand:a(amp)
  whis:a = reson(nse, pch, 2, 2)

  revb:a = reverb(whis, 1)
  rev:a = revb / 2.3

  sig:a = (whis + rev) / 2
  lpan:k = linseg:k(1, p3, 0.5)
  outs (sig * lpan) / 13653, (sig * (1 - lpan)) / 13653
endin

instr 2
  // an ascending whit

  amp:k = expseg:k(gie0, p3 / 10, p4, p3 - p3 / 10, gie0)
  pch:k = expseg:k(p5, p3 / 10, p5 - 100, p3 - p3 / 10, p5 * 4)
  nse:a = rand:a(amp)
  whis:a = reson(nse, pch, 2, 2)

  revb:a = reverb(whis, 1)
  rev:a = revb / 2.3

  sig:a = (whis + rev) / 2
  lpan:k = linseg:k(0, p3, 0.5)
  outs (sig * lpan) / 13653, (sig * (1 - lpan)) / 13653
endin

instr 3
  // a whistly warble

  amp:k = expseg:k(gie0, p3 / 5, p4, p3 - p3 / 5, gie0)
  pch:k = expseg:k(p5, p3 / 10, p5 + 100, p3 - p3 / 10, p5 - 200)
  wamt:k = linseg:k(1, p3 / 2, 0, p3 / 3, 0)

  wfreq:k = 10 - (wamt * 3)
  warb:k = oscil:k(wamt * 100, wfreq, 1)

  nse:a = rand:a(amp)

  cenf:k = pch + warb
  af1:a = reson(nse, cenf, warb, 1)
  af2:a = reson(af1, cenf, warb, 1)
  fund:a = reson(af2, cenf, warb, 1)

  octf:k = cenf * 2
  ao1:a = reson(nse, octf, warb, 1)
  ao2:a = reson(ao1, octf, warb, 1)
  oct:a = reson(ao2, octf, warb, 1)

  plus:a = fund + oct
  whis:a = balance(plus, nse)

  revb:a = reverb(whis, 1)
  rev:a = revb / 2.3

  sig:a = (whis / 2 + rev) / 2
  lpan:k = linseg:k(0, p3, 0.5)
  outs sig / 13653, sig / 13653
endin
</CsInstruments>
<CsScore>
//Instr Time Dur Amp   Pch
i 1     0    1   25000 1500
i 1     1    .5  10000 3000
i 2     1.5  .5  25000 3000
i 2     2    .5  25000 3000
i 2     2.5  .5  20000 3200
i 3     2    5   10000 1000
e
</CsScore>
</CsoundSynthesizer>
