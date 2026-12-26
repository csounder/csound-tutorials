<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-compresssidechain-modern.csd: Compressor with a Side Chain
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// based on Iain McCurdy's Compress effect

instr 1
  a1:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  a3:a, a4:a diskin2 "808loop.wav", 1, 0, 1 // the side chain: it is louder, the voice gets softer
  thresh:k = 0
  LowKnee:k init 48                     // Low knee, 0 to 120
  HighKnee:k init 60                    // High knee, 0 to 120
  att:k init 0.01                       // Attack, 0 to 1
  rel:k init 0.05                       // Release, 0 to 1
  ratio:k init 10                       // Ratio, 1 to 300
  kgain:k init 0                        // Gain, -36 to 36
  beat:k init 0.3                       // Beat level, 0 to 1
  aC:a = compress(a1, a3, thresh, LowKnee, HighKnee, ratio, att, rel, 0.01)
  aC *= ampdbfs(kgain)                  // make-up gain
  outs aC + a3 * beat, aC + a3 * beat
endin
</CsInstruments>
<CsScore>
i 1 0 40  // play instr 1 for 1 week
</CsScore>
</CsoundSynthesizer>
