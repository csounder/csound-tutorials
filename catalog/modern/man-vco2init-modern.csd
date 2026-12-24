<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-vco2init-modern.csd: Your Own Waveform without Aliasing
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// create waveform with discontinuities, so it has a lot of high freq content
gtable@global:i = ftgen(0, 0, 2^16 + 1, 7, -1, 2^14, 1, 0, -1, 2^14, 1, 0, -1, 2^15, 1)
// make bandlimited tables of the waveform
g_nextfree@global:i = vco2init(-gtable, gtable + 1, 1.05, 128, 2^16, gtable)
gtable_bl@global:i = -gtable

instr 1

  freq:k = expon:k(14000, p3, 500)
  kfn:k = vco2ft(freq, gtable_bl)
  sig:a = oscilikt:a(5000, freq, kfn)

  // remove semicolon on next line to hear original waveform, demonstrating the aliasing
  // asig   oscili 5000, kfreq, gitable
  outs sig / 6687, sig / 6687

endin
</CsInstruments>
<CsScore>
i 1 0 5
e
</CsScore>
</CsoundSynthesizer>
