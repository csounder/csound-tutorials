<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-hand-clap-modern.csd: Hand Clap
// Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                                            // Hand Clap
  amp:i = p4
  amp1:k = expon:k(1.25, 0.03, 0.0001)             // Exponential Curve
  amp2:k = expseg:k(0.001, 0.005, 1, 0.35, 0.001)  // Expo

  anoise:a = rand:a(1)                             // Noise

  noise1:a = anoise * amp1
  noise2:a = anoise * amp2

  del1:a = noise1                                  // Delayed Noise
  del2:a = delay(noise1, 0.01)
  del3:a = delay(noise1, 0.02)
  del4:a = delay(noise2, 0.03)

  bp1:a = resonz(del1, 400, 1100)                  // Delayed Band Pass Filter
  bp2:a = resonz(del2, 600, 1100)
  bp3:a = resonz(del3, 800, 1100)
  bp4:a = resonz(del4, 1100, 1100)
  outall amp * 2 * (bp1 + bp2 + bp3 + bp4)
endin
</CsInstruments>
<CsScore>
i 1 0 1 .061
i 1 1 1 .0305
i 1 2 1 .0153
i 1 3 1 .00763
</CsScore>
</CsoundSynthesizer>
