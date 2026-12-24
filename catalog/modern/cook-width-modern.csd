<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-width-modern.csd: Stereo Width
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1         // Stereo Width Expander.

  levl:i = p4   // Output level
  width:i = p5  // Stereo width: -1=Mono 0=Normal +1=Wide
  freq:i = p6   // Bass cut frequency

  a1:a, a2:a soundin "beat1.aif"

  hp1:a = atone(a1, freq)
  hp2:a = atone(a2, freq)
  out1:a = (width >= 0 ? a1 - hp2 * width : (a1 - a2 * width) / (1 - width))
  out2:a = (width >= 0 ? a2 - hp1 * width : (a2 - a1 * width) / (1 - width))
  outs1 out1 * levl
  outs2 out2 * levl

endin
</CsInstruments>
<CsScore>
//  Strt Leng Levl Width Freq
i 1 0.00 1.50 1.00 -1.00 100  // Mono
i 1 2.00 .    .    -0.50 .  // Narrow
i 1 4.00 .    .    0.00  .  // Normal stereo
i 1 6.00 .    .    0.50  .  // Wide
i 1 8.00 .    .    1.00  .  // Very wide
e
</CsScore>
</CsoundSynthesizer>
