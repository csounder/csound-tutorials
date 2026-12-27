<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mta-trapped-phase-modern.csd: Trapped, Now with Knobs: Phase Distortion
// Richard Boulanger. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gMasterLvl@global:k init 0.7    // Level, 0 to 1
gSynthLvl@global:k init 0.7     // Synth level, 0 to 1
gVerbLvl@global:k init 0.5      // Reverb level, 0 to 1
gDur@global:k init 8            // Length of the gesture in seconds, 0.001 to 23
gRndFrq@global:k init 32        // Random frequency, 1 to 101
gModFrqStrt@global:k init 0.12  // Bend: Start, 0.01 to 0.99
gModFrqPeak@global:k init 0.94  // Bend: Peak, 0.1 to 0.99
gCtrlAmp@global:k init 0.86     // Bend: Amount, 0.3 to 1
gCtrlFunc@global:k init 2       // Bend: Wave, 2 to 4
gOscFunc@global:k init 3        // Wave, 2 to 4
gRvbSend@global:k init 0.5      // Reverb: Send, 0 to 1
gRvbPan@global:k init 0.01      // Reverb: Speed of the panning, 0.001 to 1

grvb@global:a init 0

gFun01@global:i = ftgen(01, 0, 8192, 10, 1)
gFun02@global:i = ftgen(02, 0, 512, 10, 10, 8, 0, 6, 0, 4, 0, 1)
gFun03@global:i = ftgen(03, 0, 512, 10, 10, 0, 5, 5, 0, 4, 3, 0, 1)
gFun04@global:i = ftgen(04, 0, 512, 09, 1, 3, 0, 3, 1, 0, 9, 0.333, 180)

instr 1                         // p4 = MIDI key, p5 = velocity

  ip3:i = i(gDur)
  ip4:i = i(gSynthLvl) * p5 / 100
  freq:i = cpsmidinn(p4) + rnd(i(gRndFrq))

  ip6:i = i(gModFrqStrt) * rnd(0.19)
  ip7:i = i(gModFrqPeak) * rnd(0.99)

  kp8:k = gCtrlAmp * rnd(0.6)
  ip9:i = int(i(gCtrlFunc))

  ip10:i = int(i(gOscFunc))

  funcl:i = 512
  env:k = transeg:k(0, ip3 * 0.2, 0, ip4, ip3 * 0.4, 0, ip4, ip3 * 0.4, 0, 0)

  k1:k = linseg:k(ip6, ip3 * 0.5, ip7, ip3 * 0.5, ip6)
  a3:a = oscili:a(kp8, freq + k1, ip9)
  a4:a = phasor:a(freq)
  a5:a = table:a((a4 + a3) * funcl, ip10)
  aL:a = env * a5
  aR:a = oscil:a(env, freq + 0.9, ip10)

  Mix:a = aL + aR

  outs (aL * gSynthLvl * gMasterLvl) * 0.61, (aR * gSynthLvl * gMasterLvl) * 0.61

  grvb = grvb + (Mix * gRvbSend)
endin

instr 90
  denorm grvb
  k1:k = oscil:k(0.5, gRvbPan, 1)
  k2:k = 0.5 + k1
  k3:k = 1 - k2
  Sig:a = reverb(grvb, 2.3)
  outs ((Sig * k2) * gVerbLvl * gMasterLvl) * 0.61, (((Sig * k3) * (-1)) * gVerbLvl * gMasterLvl) * 0.61
  grvb = 0
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0   8    45 100
i 1  5.6 8    52 100
i 90 0   17.6
e
</CsScore>
</CsoundSynthesizer>
