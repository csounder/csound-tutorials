<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2822-modern.csd: Talking Marimba/Violin Morph
// Richard Karpen. From The Csound Book, chapter 28. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 2822                                   // talking marimba/violin morph
  time:k = line(0, p3, 1)
  interp:k = line(0, p3, 1)
  residue:k, rms:k, error:k, pitch:k lpread line:k(0, p3, 5), "speech1.lpc"
  pvbufread time, "violin.pvx"
  morph:a = pvinterp(time, pitch / cpspch(8.00), "marimba.pvx", 1, 1, 1, 2, interp, interp)
  outall(balance(lpreson(morph), morph) * 0.31)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur
i 2822  0     5
</CsScore>
</CsoundSynthesizer>
