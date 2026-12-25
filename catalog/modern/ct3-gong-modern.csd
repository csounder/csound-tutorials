<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-gong-modern.csd: Gong from Ten Partials
// René Nyffenegger. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 9, 1, 1, 0)  // basic waveform
Tab2@global:i = ftgen(2, 0, 513, 5, 128, 512, 1)  // envelopes

instr 1  // *****************************************************************
  len:i = p3
  frq:i = cpspch(p4)

  frq1:i = 1.0000 * frq
  frq2:i = 1.1541 * frq
  frq3:i = 1.6041 * frq
  frq4:i = 1.5208 * frq
  frq5:i = 1.4166 * frq
  frq6:i = 2.7916 * frq
  frq7:i = 3.3833 * frq

  amp:i = p5

  amp1:i = 1.0000 * amp
  amp2:i = 0.8333 * amp
  amp3:i = 0.6667 * amp
  amp4:i = 1.0000 * amp
  amp5:i = 0.3333 * amp
  amp6:i = 0.3333 * amp
  amp7:i = 0.3333 * amp

  env1:a = oscili:a(amp1, 1 / len, 2)
  env2:a = oscili:a(amp2, 1 / len, 2)
  env3:a = oscili:a(amp3, 1 / len, 2)
  env4:a = oscili:a(amp4, 1 / len, 2)
  env5:a = oscili:a(amp5, 1 / len, 2)
  env6:a = oscili:a(amp6, 1 / len, 2)
  env7:a = oscili:a(amp7, 1 / len, 2)

  sig1:a = oscili:a(env1, frq1, 1)
  sig2:a = oscili:a(env2, frq2, 1)
  sig3:a = oscili:a(env3, frq3, 1)
  sig4:a = oscili:a(env4, frq4, 1)
  sig5:a = oscili:a(env5, frq5, 1)
  sig6:a = oscili:a(env6, frq6, 1)
  sig7:a = oscili:a(env7, frq7, 1)

  outall sig1 + sig2 + sig3 + sig4 + sig5 + sig6 + sig7
endin
</CsInstruments>
<CsScore>
i 1 0  6 7.09 .153
i 1 6  6 7.09 .153
i 1 12 6 7.09 .153
</CsScore>
</CsoundSynthesizer>
