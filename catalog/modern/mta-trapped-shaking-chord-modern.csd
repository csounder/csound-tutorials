<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mta-trapped-shaking-chord-modern.csd: Trapped, Now with Knobs: Shaking Chord
// Richard Boulanger. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gDur@global:k init 4           // Length of the gesture in seconds, 2 to 9
gRndNote@global:k init 3       // Random step in semitones, 0 to 8
gAmp@global:k init 0.6         // Synth level, 0 to 1
gRndRate@global:k init 185     // Random: Rate, 100 to 400
gRndAmp@global:k init 3.3      // Random: Depth, 0 to 10
gDelaySend@global:k init 0.76  // Delay: Send, 0 to 1
gDelayTime@global:k init 0.08  // Delay: Time in seconds, 0.001 to 5
gRvbSend@global:k init 0.45    // Reverb: Send, 0 to 1
gRvbPan@global:k init 4        // Reverb: Speed of the panning, 0 to 6
gMasterLvl@global:k init 0.9   // Level, 0 to 1

grvb@global:a init 0
gdel@global:a init 0

gSine@global:i = ftgen(1, 0, 8192, 10, 1)
gWav2@global:i = ftgen(2, 0, 8192, 10, 10, 8, 0, 6, 0, 4, 0, 1)
gWav3@global:i = ftgen(3, 0, 8192, 10, 10, 0, 5, 5, 0, 4, 3, 0, 1)
gWav4@global:i = ftgen(4, 0, 8192, 10, 10, 0, 9, 0, 0, 8, 0, 7, 0, 4, 0, 2, 0, 1)

gRevPan@global:k init 4

instr 1                        // p4 = MIDI key, p5 = velocity

  ip3:i = i(gDur)

  amp:i = i(gAmp) * p5 / 100 * 0.2

  Note:k = p4 + rnd(i(gRndNote))
  Frq:k = cpsmidinn(Note) * 0.25

  RndAmp:k = gRndAmp
  RndFrq:k = gRndRate

  k2:k = randh:k(RndAmp, RndFrq, 0.1)
  k3:k = randh:k(RndAmp * 0.98, RndFrq * 0.91, 0.2)
  k4:k = randh:k(RndAmp * 1.2, RndFrq * 0.96, 0.3)
  k5:k = randh:k(RndAmp * 0.9, RndFrq * 1.3)

  env:k = linen:k(amp, ip3 * 0.2, ip3, ip3 * 0.8)

  a1:a = oscil:a(env, Frq + k2, gSine, 0.2)
  a2:a = oscil:a(env * 0.91, (Frq + 0.004) + k3, gWav2, 0.3)
  a3:a = oscil:a(env * 0.85, (Frq + 0.006) + k4, gWav3, 0.5)
  a4:a = oscil:a(env * 0.95, (Frq + 0.009) + k5, gWav4, 0.8)

  gate:k = transeg:k(1, ip3, 0, 0)
  mix:a = (a1 + a2 + a3 + a4) * gate
  aL:a = a1 + a3
  aR:a = a2 + a4

  outs aL * gMasterLvl, aR * gMasterLvl

  grvb = grvb + (mix * gRvbSend)
  gdel = gdel + (mix * gDelaySend)

endin

instr 80
  denorm gdel
  sig:a = vdelay(gdel, a(gDelayTime) * 1000, 5010)
  outs sig * gMasterLvl, sig * gMasterLvl
  gdel = 0
endin

instr 90
  denorm grvb
  k1:k = oscil:k(0.5, gRvbPan, 1)
  k2:k = 0.5 + k1
  k3:k = 1 - k2
  sig:a = reverb(grvb, 3.1)
  outs (sig * k2) * gMasterLvl, ((sig * k3) * (-1)) * gMasterLvl
  grvb = 0
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0   4    50 100
i 1  2.8 4    57 100
i 1  5.6 4    62 100
i 80 0   13.6
i 90 0   13.6
e
</CsScore>
</CsoundSynthesizer>
