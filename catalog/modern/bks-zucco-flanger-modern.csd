<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-zucco-flanger-modern.csd: Three Flangers
// Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// Esempio Cap.12.7_flanger

instr 1

  a1:a = vco2(0.2, 55, 0)  // sawtooth
  a2:a = vco2(0.2, 220, 0)

  asum:a = sum:a(a1, a2)

  depth:i = p4             // profonditâ¡
  rate:i = p5              // velocitâ¡ LFO

  del1:a = poscil:a(depth / 2000, rate / 2000, 1)
  del2:a = poscil:a(depth / 2000, rate / 1000, 1)

  feedback:k = p6          // feedback

  flang1:a = flanger(asum, del1, feedback)
  flang2:a = flanger(asum, del2, feedback)

  outs ((flang1 + asum) * 0.5) * 0.45, ((flang2 + asum) * 0.5) * 0.45

endin
</CsInstruments>
<CsScore>
i 1 0 5 20 1 .1
s
i 1 0 5 20 20 .4
s
i 1 0 5 40 40 .9
s
</CsScore>
</CsoundSynthesizer>
