<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-six-impacts-modern.csd: Hammer and Object, Six Times
// Rory Walsh. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Initialize the global variables.

// Rory Walsh - 2017
// Simple modal impact instrument using the "mode" opcode.

instr PLAYsOUND
  kGain:k init 0.5  // gain, 0 to 1

  Dur:i = p3
  Freq11:i = p4
  Freq12:i = p5
  Q11:i = p6
  Q12:i = p7
  Amp:i = p8
  Freq21:i = p9
  Freq22:i = p10
  Q21:i = p11
  Q22:i = p12

  // mpulse generate a pulse signal which we
  // use to excite the modal filter
  Shock:a = mpulse(1, 0)
  Exc1:a = mode(Shock, Freq11, Q11)
  Exc1 = Exc1 * Amp
  Exc2:a = mode(Shock, Freq12, Q12)
  Exc2 = Exc2 * Amp
  Exc:a = (Exc1 + Exc2) / 2

  // the output from the first two mode
  // filters are not fed to the next two
  Res1:a = mode(Exc, Freq21, Q21)
  Res2:a = mode(Exc, Freq22, Q22)
  Res:a = (Res1 + Res2) / 2

  // output
  outs ((Exc + Res)) * 0.36, ((Exc + Res)) * 0.36

  // create unique file name for recorded

endin
</CsInstruments>
<CsScore>
// the hammer: two frequencies and their Q; the level; the object: two frequencies and their Q
i "PLAYsOUND" 0    5 1000 3000 12   8   .5 440 888 500 420
i "PLAYsOUND" 2    5 80   188  8    3   .5 440 888 500 420
i "PLAYsOUND" 4    5 80   180  8    3   .5 440 630 60  53
i "PLAYsOUND" 6    5 1000 3000 12   8   .5 440 630 60  53
i "PLAYsOUND" 8    5 1000 1800 1000 720 .5 440 882 500 500
i "PLAYsOUND" 10   5 1000 1800 1000 850 .5 440 630 60  53
i "PLAYsOUND" 12.0 5 1000 3000 12   8   .5 440 888 500 420
i "PLAYsOUND" 12.3 5 1000 3000 12   8   .5 440 630 60  53
i "PLAYsOUND" 12.6 5 80   180  8    3   .5 440 630 60  53
i "PLAYsOUND" 12.9 5 1000 3000 12   8   .5 440 630 60  53
i "PLAYsOUND" 13.2 5 1000 3000 12   8   .5 440 888 500 420
i "PLAYsOUND" 13.5 5 1000 3000 12   8   .5 440 630 60  53
i "PLAYsOUND" 13.8 5 80   180  8    3   .5 440 630 60  53
i "PLAYsOUND" 14.1 5 1000 1800 1000 850 .5 440 630 60  53
i "PLAYsOUND" 14.4 5 1000 1800 1000 720 .5 440 882 500 500
e 20
</CsScore>
</CsoundSynthesizer>
