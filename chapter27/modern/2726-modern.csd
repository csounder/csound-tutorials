<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2726-modern.csd: LPC Cross-Synthesis
// Magdalena Klapper. From The Csound Book, chapter 27. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 2726                                   // LPC cross-synthesizer
  residue:k, rms:k, error:k, pitch:k lpread line:k(0, p3, p5), p6
  sound:a = soundin(p7)
  outall(balance(lpreson(sound), sound) * p4)
endin
</CsInstruments>
<CsScore>
// GLASS, FILTERED BY THE VOICE (2726)
//ins   strt  dur   gain  srcdur  analysis       sound
i 2726  0     2.12  .31   .27     "a3_1.lpc"     "glass.aif"

// THE VOICE, FILTERED BY THE GLASS (2727)
//ins   strt  dur   gain  srcdur  analysis       sound
i 2726  2.52  .27   .38   2.12    "glass_1.lpc"  "a3.aif"
</CsScore>
</CsoundSynthesizer>
