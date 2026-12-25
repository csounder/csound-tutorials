<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// c4x-crunchy-compressor-modern.csd: Crunchy Dynamics
// Michael Johnson. From The Csound Catalog: Csound for Live: More Devices. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 10

  gthresh@global:k init 0
  ghknee@global:k init 60    // Knee, upper end, 48 to 90
  glknee@global:k init 48    // Knee, lower end, 30 to 60
  gratio@global:k init 6     // Ratio, 1 to 20
  gatt@global:k init 0.005   // Attack, 0.001 to 0.1
  grel@global:k init 0.08    // Release, 0.01 to 1
  glook@global:k init 0.02
  gcrunch@global:k init 0.6  // Crunch, 0 to 1
  ggain@global:k init 3      // Gain, 1 to 8

endin

instr 1                      // crunchy comp / expander

  aL:a, aR:a diskin2 "808loop.wav", 1, 0, 1 // the drums

  acL:a = aL * 0.5
  acR:a = aR * 0.5
  thresh:k = gthresh
  hknee:k = ghknee
  lknee:k = glknee
  ratio:k = gratio
  att:k = gatt
  rel:k = grel
  look:i = i(glook)

  compL:a = compress(aL, acL, thresh, hknee, lknee, ratio, att, rel, look)
  compR:a = compress(aR, acR, thresh, hknee, lknee, ratio, att, rel, look)

  NCcompL:a = compL * (1 - gcrunch) * ggain
  NCcompR:a = compR * (1 - gcrunch) * ggain

  CcompL:a = tanh(compL * ggain * gcrunch)
  CcompR:a = tanh(compR * ggain * gcrunch)

  // aoutL limit aNCcompL+aCcompL, 0, 32000
  // aoutR limit aNCcompR+aCcompR, 0, 32000

  outL:a = NCcompL + CcompL
  outR:a = NCcompR + CcompR

  outs outL * 0.45, outR * 0.45

endin
</CsInstruments>
<CsScore>
i 10 0 12
i 1  0 12
e
</CsScore>
</CsoundSynthesizer>
