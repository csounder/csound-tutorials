<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-random-chord-modern.csd: A Chord That Trembles
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 9, 1, 1, 0, 3, 0.111111, 180, 5, 0.04, 0, 7, 0.02, 180, 9, 0.012, 0, 11, 0.008, 180)

// bug - probably the tone again

// 'randchrd.orc'

instr 1

  randamp:k = randh:k(p5 * 2.5, p6, p5 / 10000)
  randpan:k = randh:k(0.5, p6, p5 / 15000)
  // ksmoothamp port    krandamp, 0.01
  smoothamp:k = port(randamp, 0.04)
  smoothpan:k = port(randpan, 0.03)
  tri:a = oscili:a(p4, p5, 1)
  filtered:a = tone(tri, smoothamp + p5 * 0.8)

  outl:a = (smoothpan + 0.5) * filtered
  outr:a = (0.5 - smoothpan) * filtered

  outs outl, outr

endin
</CsInstruments>
<CsScore>
i 1 0 10 .305 110 8
i 1 0 10 .305 165 8
i 1 0 10 .305 220 8
i 1 0 10 .305 440 8
i 1 0 10 .305 523 8
i 1 0 10 .305 660 8
i 1 0 10 .305 784 8

e
</CsScore>
</CsoundSynthesizer>
