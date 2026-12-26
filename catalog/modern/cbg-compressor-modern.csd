<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-compressor-modern.csd: Compressor with a Soft Knee
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr is set by host

// Author: Iain McCurdy (2016,21)

gTabSize@global:i = 4096
gdBRange@global:i = 90
giTF@global:i = ftgen(1, 0, gTabSize, 2, 0)  // used for creating the table
gTF2@global:i = ftgen(2, 0, gTabSize, 2, 0)  // used for display

instr 1
  InGain:k init 0                            // In gain, -36 to 36
  thresh:k init -60                          // Threshold, -90 to 0
  LowKnee:k init -36                         // Low knee, -90 to 0
  HighKnee:k init -24                        // High knee, -90 to 0
  chnset LowKnee, "LowKneeD"
  chnset HighKnee, "HighKneeD"
  att:k init 0.01                            // Attack, 0 to 1
  rel:k init 0.05                            // Release, 0 to 1
  ratio:k init 5                             // Ratio, 1 to 300
  kgain:k init 6                             // Out gain, -36 to 36
  look:k init 0.01                           // Lookahead, 0 to 1

  aL:a = diskin2:a("fox.wav", 1, 0, 1)       // the live input
  aR:a = aL
  // aL diskin2 "/Users/imccurdy/Documents/iainmccurdy.org/CsoundRealtimeExamples/SourceMaterials/Benjamin.wav",1,0,1
  // aR=aL
  aL *= ampdbfs(InGain)
  aR *= ampdbfs(InGain)

  if changed:k(thresh, LowKnee, HighKnee, ratio) == 1 then
  reinit REBUILD_TABLE
  endif
REBUILD_TABLE:
  ThrBP:i = gdBRange + i(thresh)
  iBP:i = gdBRange + i(HighKnee) + ((i(LowKnee) - i(HighKnee)) * 0.5)
  iv1:i = 0
  id1:i = (ThrBP / gdBRange)
  iv2:i = ThrBP / gdBRange
  id2:i = iBP / gdBRange - iv2
  iv3:i = iBP / gdBRange
  id3:i = (1 - id2 - id1) * i(ratio)
  iv4:i = 1
  giTF = ftgen(1, 0, gTabSize, -7, iv1, id1 * gTabSize, 0, 0, iv2, id2 * gTabSize, iv3, id3 * gTabSize, iv4)
  tableicopy 2, 1

  rireturn

  if changed(look) == 1 then                 // if slider is moved...
  reinit REINIT                              // ... reinit
  endif
REINIT:
  C_L:a = compress2(aL, aL, thresh, LowKnee, HighKnee, ratio, att, rel, i(look)) // compress both channels
  C_R:a = compress2(aR, aR, thresh, LowKnee, HighKnee, ratio, att, rel, i(look))
  C_L *= ampdb(kgain)                        // apply make up gain
  C_R *= ampdb(kgain)
  rireturn

  Autogain:k init 0                          // Auto gain
  kBP:k = HighKnee - ((HighKnee - LowKnee) * 0.5)
  Final:k = kBP + abs(kBP) / ratio
  MakeUpGain:k = ampdbfs(-Final)
  if Autogain == 1 then
  else
  MakeUpGain = 1
  endif
  C_L *= MakeUpGain
  C_R *= MakeUpGain
  outs C_L, C_R

  // meter
  if metro:k(10) == 1 then
  reinit REFRESH_METER
  endif
REFRESH_METER:
  res1:k, res2:k init 0
  res1 = limit:k(res1 - 0.001, 0, 1)
  res1 = peak(aL)
  res2 = limit:k(res2 - 0.001, 0, 1)
  res2 = peak(C_L)
  rireturn
  res1 = lagud:k(res1, 0.001, 0.01)
  res2 = lagud:k(res2, 0.001, 0.01)
  chnset res1, "vMeter1"
  chnset res2, "vMeter2"

endin
</CsInstruments>
<CsScore>
i 1 0 40  // play instr 1 for 1 week
</CsScore>
</CsoundSynthesizer>
