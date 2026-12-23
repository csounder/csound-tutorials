<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 108b-modern.csd - P-Field FM with a Sweeping Index
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i       = ftgen(1, 0, 4096, 10, 1)

instr 108
  amp:i     = p4
  freq:i    = p5
  carrier:i = p6
  mod:i     = p7
  wave:i    = p9

  index:k = linseg(1, p3/3, 30, p3/2, 1)     // up to 30 and back down
  sig:a   = foscili(amp, freq, carrier, mod, index, wave)
  outall(sig)
endin

</CsInstruments>
<CsScore>
//ins  strt  dur  amp  frq  c  m  index  wave
i 108  0     10   0.3  110  1  1  1      1

</CsScore>
</CsoundSynthesizer>
