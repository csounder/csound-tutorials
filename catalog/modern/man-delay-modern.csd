<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-delay-modern.csd: Delay
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  del:a init 0
  lev:i = p4                              // level of direct sound
  idelay:i = p5 * 0.001                   // Delay in ms
  ifd:i = p6                              // feedback

  ain:a = diskin2:a("fox.wav", 1, 1)
  del = delay(ain + (del * ifd), idelay)  // ifd = amount of feedback
  sig:a = moogvcf(del, 1500, 0.6, 1)      // color feedback
  outs (sig * lev) * 0.88, ain * 0.88

endin
</CsInstruments>
<CsScore>
// Delay is in ms
i 1 0 15 2 200 .95  // with feedback
i 1 4 5  2 20  .95
i 1 + 3  2 5   .95
i 1 + 3  3 5   0  // no feedback

e
</CsScore>
</CsoundSynthesizer>
