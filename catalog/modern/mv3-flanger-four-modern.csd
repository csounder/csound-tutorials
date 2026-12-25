<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-flanger-four-modern.csd: Four Flangers with Random Delays
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// Esempio Cap.12.8_flanger_quad

instr 1
  a1:a, a2:a diskin2 "drums_loop.aif", 1, 0, 1

  depth:i = p4
  rate:i = p5
  feed:k = p6

  // valori random per delay
  del1:a = randh:a(depth / 10, (rate * 1.2) / 10)
  del2:a = randh:a(depth / 10, rate / 10)
  del3:a = randh:a(depth / 10, (rate * 2) / 10)
  del4:a = randh:a(depth / 10, rate / 20)

  klfo:k = oscili:k(0.01, 0.05, 1)  // Lfo

  flang1:a = flanger(a1, del1 + klfo, feed)
  flang2:a = flanger(a2, del2 + klfo, feed)
  flang3:a = flanger(a1, del3 + klfo, feed)
  flang4:a = flanger(a2, del4 + klfo, feed)

  outs ((flang1 + flang2 + a1) * 0.5) * 0.82, ((flang3 + flang4 + a2) * 0.5) * 0.82

endin
</CsInstruments>
<CsScore>
i 1 0 4 .1 1 .1
s
i 1 0 4 .2 2 .3
s
i 1 0 4 .3 3 .4
s
i 1 0 4 .2 4 .5
s
</CsScore>
</CsoundSynthesizer>
