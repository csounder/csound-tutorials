<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2810-modern.csd: PVREAD: Additive Synthesis
// Richard Karpen. From The Csound Book, chapter 28. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 16384, 10, 1)  // sine

instr 2810                                   // pvread: additive synthesis
  time:k = line(0, p3, p4)
  freq1:k, amp1:k pvread time, "hellorcb.pvx", 40
  freq2:k, amp2:k pvread time, "hellorcb.pvx", 45
  outall(oscili(amp1 * 16, freq1 * 0.4, Sine) + oscili(amp2 * 16, freq2 * 0.45, Sine))
endin
</CsInstruments>
<CsScore>
//ins   strt  dur   srcdur
i 2810  0     22.8  2.28
</CsScore>
</CsoundSynthesizer>
