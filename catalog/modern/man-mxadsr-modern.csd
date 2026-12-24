<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-mxadsr-modern.csd: Exponential ADSR for the Keyboard
// Menno Knevel. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// by Menno Knevel - 2021

instr 1                  // use score and treat p4 and p5 as midi data
  cps:i = cpsmidinn(p4)  // take midi note (p4) from score
  // velocity (p5) becomes amplitude over a range of 92 dB, the same as the opcode ampmidid
  ratio:i = ampdb(92)
  ib:i = 127 / (126 * sqrt(ratio)) - 1 / 126
  iveloc:i = (ib + (1 - ib) / 127 * p5)^2
  // att, dec, lvl, release
  env:k = mxadsr:k(0.001, 0.2, 1, p6)

  sig:a = vco2(iveloc, cps)
  sig = butlp(sig, 2000)
  outs sig * env, sig * env

endin
</CsInstruments>
<CsScore>
// note vel release
s
i 1 0 1 62 60  0
i 1 2 1 62 80  0
i 1 4 1 62 100 0
i 1 6 1 58 50  0
s
i 1 1 1 62 60  0
i 1 3 1 62 80  1
i 1 5 1 62 100 3
i 1 7 1 58 50  5
e
</CsScore>
</CsoundSynthesizer>
