<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 129-modern.csd - A Cascade of Lowpass Filters
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// one tone filter feeds the next, as many times as we ask
opcode Cascade(in:a, cutoff:k, poles:i):(a)
  out1:a = tone(in, cutoff)
  if poles > 1 then
    out1 = Cascade(out1, cutoff, poles - 1)
  endif
  xout(out1)
endop

instr 129, 130, 131, 132              // four instruments, one design
  amp:i     = p4
  noise:i   = p5
  attack:i  = p6
  release:i = p7
  poles:i   = p1 - 128                // instr 129 has 1 pole, instr 132 has 4

  env:a    = linen(amp, attack, p3, release)
  cutoff:k = expon(p8, p3, p9)
  sig:a    = Cascade(rand:a(noise), cutoff, poles)
  outall(sig * env)
  dispfft(sig, p3, 4096)
endin

</CsInstruments>
<CsScore>
//ins  strt  dur  amp  noise  atk  rel  cut1  cut2
i 129  0     1.5  3    0.6    .1   .1   500   500
i 130  2     1.5  3    0.6    .1   .1   500   500
i 131  4     1.5  3    0.6    .1   .1   500   500
i 132  6     1.5  3    0.6    .1   .1   500   500
i 129  8     1.2  1    0.6    .01  .01  5000  40
i 130  9     1.2  1    0.6    .01  .01  5000  40
i 131  10    1.2  1    0.6    .01  .01  5000  40
i 132  11    1.2  1    0.6    .01  .01  5000  40

</CsScore>
</CsoundSynthesizer>
