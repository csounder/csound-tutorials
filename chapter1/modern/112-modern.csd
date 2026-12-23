<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 112-modern.csd - P-Field Wavetable
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sing@global:i       = ftgen(4, 0, 0, 1, "sing.aif", 0, 0, 0)

instr 112
  amp:i    = p4
  freq:i   = p5
  sample:i = p6

  sig:a = loscil:a(amp, freq, sample, 440)     // 440 = the pitch of the recording
  outall(sig)
endin

</CsInstruments>
<CsScore>
//ins  strt  dur    amp   frq    sample
i 112  0     4.62   0.3   220    4
i 112  1.5   2.31   0.3   440    4
i 112  5     1.155  0.3   880    4
i 112  6.5   4.62   0.3   220    4
i 112  7.5   2.31   0.3   440    4
i 112  9     2      0.27  554.4  4
i 112  9.5   1.5    0.21  659.2  4
i 112  10    1.15   0.18  880    4

</CsScore>
</CsoundSynthesizer>
