<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 136b-modern.csd - Plucked Flanger
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i       = ftgen(1, 0, 4096, 10, 1)
Pulse@global:i      = ftgen(17, 0, 513, 7, 0, 10, 1, 246, 1, 10, 0, 246, 0)
Sweep@global:i      = ftgen(19, 0, 1024, -8, .1, 512, .9, 512, .1)

// five variable delay lines, one after the other, mixed together
opcode Flanger(in:a, delay:a, maxDelay:i, stages:i):(a)
  out1:a = vdelay(in, delay, maxDelay)
  rest:a = 0
  if stages > 1 then
    rest = Flanger(out1, delay, maxDelay, stages - 1)
  endif
  xout(out1 + rest)
endop

instr 236
  amp:i      = ampdbfs(p4)
  freq:i     = cpspch(p5)
  maxDelay:i = p11

  gate:a    = linen(1, .01, p3, .1)
  vib:k     = poscil(p6, p7, p8)
  rate:k    = line(p9, p3, p10)
  delay:a   = poscil(maxDelay, rate/p3, Sweep)
  string1:a = pluck(amp, freq + vib, freq, 0, 1)
  outall(Flanger(string1, delay, maxDelay, 5) * gate)
endin

</CsInstruments>
<CsScore>
//ins  strt  dur  dBFS  frq   lfodep  lfofrq  lfofn  rat1  rat2  msdel
i 236  0     6    -10   4.09  1       20      1      .3    .6    8
i 236  6.5   6    -10   4.11  15      5       1      2     .1    7
i 236  13    20   -10   5.09  20      8       17     .03   1     5
i 236  18    15   -10   6.01  30      5       17     .08   2     6
i 236  23    10   -10   4.04  40      3       17     .3    .09   7

</CsScore>
</CsoundSynthesizer>
