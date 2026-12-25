<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-bass-pulse-modern.csd: Bass Pulse
// Shengzheng Zhang. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 4096, 10, 1, .5, .333, .25, .2, .166, .142, .125, .111, .1, .09, .083, .076, .071, .066, .062)

instr 121                        // plucked bass
  k1:k = linen:k(1, p7, p8, p9)  // env1
  k2:k = p6                      // k9 lfo amp mod depth from 0 to 1
  k9:k = lfo:k(1, 4, 5)
  a1:a = pluck(p4 * ((k9 + 0.5) * k2 + 1 - k2) * k1, cpsmidinn(p5), p5 * 2, 2, 1)
  outs a1, a1
endin
</CsInstruments>
<CsScore>
i 121 0  4 .305 45 1 0 6 2
i 121 4  4 .305 41 1 0 6 2
i 121 8  4 .305 38 1 0 6 2
i 121 12 4 .305 40 1 0 6 2
s
i 121 0  4 .305 38 1 0 6 2
i 121 4  4 .305 36 1 0 6 2
i 121 8  4 .305 38 1 0 6 2
i 121 12 4 .305 40 1 0 6 2
s
i 121 0 4 .305 45 1 0 6 2
i 121 4 4 .305 41 1 0 6 2
s
s
s
s
s
s
</CsScore>
</CsoundSynthesizer>
