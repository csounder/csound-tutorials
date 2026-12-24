<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-phasor-pulse-modern.csd: A Pulse from Two Phasors
// Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gvarpulsetbl_1@global:i = ftgen(299, 0, 8193, -7, -1.0, 192, 1.0, 8000, 1.0)
gvarpulsetbl_2@global:i = ftgen(298, 0, 8193, -7, 0.0, 4042, 0.0, 100, -2.0, 4050, -2.0)

opcode varpulse(width:k, frq:k):a

  offset:k = (1 - width) / 2.0
  aphs:a = phasor:a(frq)
  indx1:a = aphs / 2.0
  indx2:a = aphs / 2.0 + offset
  sig1:a = tablei:a(indx1, gvarpulsetbl_1, 1)  // normalized access
  sig2:a = tablei:a(indx2, gvarpulsetbl_2, 1)
  sig:a = sig1 + sig2
  xout sig

endop

instr 1                                        // Phasor Pulse

  p3 = p3 * 1.5
  len:i = p3
  amp:i = ampdbfs(p4)
  frq:i = cpspch(p5)

  width:k = linseg:k(0, len, 1)
  env:k = linseg:k(0, 0.02, 1, len - 0.05, 1, 0.03, 0)
  sig:a = varpulse(width, frq)
  outs sig * env * amp, sig * env * amp

endin
</CsInstruments>
<CsScore>
i 1 0 0.2 -20 7.00
i 1 + 0.2 -18 8.00
i 1 + 0.2 -16 7.03
i 1 + 0.2 -14 6.03
i 1 + 0.2 -12 5.10
i 1 + 0.2 -10 6.10
i 1 + 0.2 -8  7.00
</CsScore>
</CsoundSynthesizer>
