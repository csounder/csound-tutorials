<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-pluck-modern.csd: Karplus-Strong in One Opcode
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  kcps:k = 220
  icps:i = 220
  ifn:i = 0
  meth:i = p4

  sig:a = pluck(0.7, 220, 220, ifn, meth, 0.1, 10)
  outs sig, sig

endin
</CsInstruments>
<CsScore>
i 1 0  5 1
i 1 5  5 4  // needs 2 extra parameters (iparm1, iparm2)
i 1 10 5 6
e
</CsScore>
</CsoundSynthesizer>
