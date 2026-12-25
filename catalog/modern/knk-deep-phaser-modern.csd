<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// knk-deep-phaser-modern.csd: Deep Phaser
// Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

g_phasshape@global:i = ftgen(0, 0, 16384, 6, 1, 16384 * 0.05, -0.1, 16384 * 0.35, -1, 16384 * 0.4, -0.75, 16384 * 0.2, 1) // 0.5 128 1 128 0 129 -1

// Using Sean Costello's string phaser shape.
// kspd is flange cycle in hz. Negative values allowed, and changes direction of flange.
// iphs is initial phase of shape
// note kord is actually i-time and must be > 1
// includes a degree of randomness
opcode deepphas1, a, akikjj
  source:a, spd:k, ord0:i, fdbk:k, phs0:i, shapefn0:i xin
  ord:i = ord0
  iphs:i = phs0
  shapefn:i = shapefn0
  // gideepflangeshape ftgenonce 0, 0, 16384, 9, 0.5, -1, 0
  iphs = (iphs == -1 ? 0.25 : iphs)
  shapefn = (shapefn == -1 ? g_phasshape : shapefn)
  ord = limit:i(ord, 1, 4999)

  freq:k = oscili(1500, spd, shapefn, iphs) + 1501
  // kmod   = limit(kfreq + jspline:k(kfreq * 0.3, 1, 5), 5, 7000)
  mod:k = freq + jspline:k(freq * 0.3, 1, 5)
  aout:a = phaser1(source * 0.6, mod, k(ord), fdbk, iphs)
  xout aout
endop

instr 1
  spd:k init 0.2                                          // Speed (Hz), -3 to 3
  fdbk:k init 0.7                                         // Feedback, 0 to 0.95
  ain:a = diskin2:a("celloop1.wav", 1, 0, 1)
  sig:a = deepphas1(ain, spd, 8, fdbk, 0.25, -1)
  outs sig * 0.66, sig * 0.66
endin
</CsInstruments>
<CsScore>
i 1 0 24
e
</CsScore>
</CsoundSynthesizer>
