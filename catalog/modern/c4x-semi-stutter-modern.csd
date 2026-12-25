<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// c4x-semi-stutter-modern.csd: Semi Stutter
// Chris Konopka. From The Csound Catalog: Csound for Live: More Devices. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode Delay(sigL:a, sigR:a):(a, a)
  setksmps 1

  PTcp:k = linseg:k(0, 0.001, 0.1)
  cpT:k = 0.35  // Chop, 0 to 1
  cpT = scale(cpT, 2, 0.1)
  cpPORT:k = portk(cpT, PTcp)

  PTst:k = linseg:k(0, 0.01, 0.1)
  stut:k = 0.4  // Stutter, 0 to 1
  stut = scale(stut, 4, 0.1)
  stutPORT:k = portk(stut, PTst)

  PTrez:k = linseg:k(0, 0.001, 0.01)
  rezo:k = 0.6  // Resonance, 0 to 1
  rezo = scale(rezo, 0.7, 0.01)
  rezPORT:k = portk(rezo, PTrez)

  lpf:k = 0.1   // High-pass, 0 to 1
  lpf = scale(lpf, 1200, 1)

  krand:k = randomh:k(0.5, stutPORT, 5)

  Buffer:a delayr 1
  tapR:a = deltap3(limit(krand * cpPORT, 0.002, 0.98))
  aR:a = butterhp(tapR, lpf)
  delayw (sigR + (aR * rezPORT))

  Buffer delayr 1
  tapL:a = deltap3(limit(krand * cpPORT, 0.002, 0.98))
  aL:a = butterhp(tapL, lpf)
  delayw (sigL + (aL * rezPORT))

  sigL = dcblock2(aL, 0.5)
  sigR = dcblock2(aR, 0.5)

  xout sigL, sigR

endop

instr 2

  sigL:a, sigR:a diskin2 "808loop.wav", 1, 0, 1

  // asigL diskin    "drums.wav", 1
  // asigR diskin    "drums.wav", 1

  // asigL diskin2    "kool.wav", 1
  // asigR diskin2    "kool.wav", 1

  OutL:a, OutR:a Delay sigL, sigR

  outs OutL * 0.73, OutR * 0.73
endin
</CsInstruments>
<CsScore>
i 2 0 14
e
</CsScore>
</CsoundSynthesizer>
