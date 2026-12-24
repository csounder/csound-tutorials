<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-freeverb-modern.csd: Freeverb, Written Out
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode HFDampFilter(ain:a, damp:k):a

  setksmps 1

  tmp:a init 0
  tmp = (tmp - ain) * damp + ain
  xout tmp

endop

opcode CombFilter(ain:a, kfb:k, damp:k, id1:i, id2:i, id3:i, id4:i, id5:i, id6:i, id7:i, id8:i):a

  smptim:i = (ksmps - 0.25) / sr
  out1:a init 0
  aout:a = out1

  tmp:a = HFDampFilter(out1, damp)
  out1 = delay(ain + (tmp * kfb), id1 - smptim)
  out2:a init 0
  vincr aout, out2

  tmp = HFDampFilter(out2, damp)
  out2 = delay(ain + (tmp * kfb), id2 - smptim)
  out3:a init 0
  vincr aout, out3

  tmp = HFDampFilter(out3, damp)
  out3 = delay(ain + (tmp * kfb), id3 - smptim)
  out4:a init 0
  vincr aout, out4

  tmp = HFDampFilter(out4, damp)
  out4 = delay(ain + (tmp * kfb), id4 - smptim)
  out5:a init 0
  vincr aout, out5

  tmp = HFDampFilter(out5, damp)
  out5 = delay(ain + (tmp * kfb), id5 - smptim)
  out6:a init 0
  vincr aout, out6

  tmp = HFDampFilter(out6, damp)
  out6 = delay(ain + (tmp * kfb), id6 - smptim)
  out7:a init 0
  vincr aout, out7

  tmp = HFDampFilter(out7, damp)
  out7 = delay(ain + (tmp * kfb), id7 - smptim)
  out8:a init 0
  vincr aout, out8

  tmp = HFDampFilter(out8, damp)
  out8 = delay(ain + (tmp * kfb), id8 - smptim)
  xout aout

endop

opcode AllPassFilter(ain:a, id1:i, id2:i, id3:i, id4:i):a

  smptim:i = (ksmps - 0.25) / sr
  out1:a init 0
  tmp:a = out1 - ain
  out1 = delay(ain + (out1 * 0.5), id1 - smptim)
  ain = tmp

  out2:a init 0
  tmp = out2 - ain
  out2 = delay(ain + (out2 * 0.5), id2 - smptim)
  ain = tmp

  out3:a init 0
  tmp = out3 - ain
  out3 = delay(ain + (out3 * 0.5), id3 - smptim)
  ain = tmp

  out4:a init 0
  tmp = out4 - ain
  out4 = delay(ain + (out4 * 0.5), id4 - smptim)

  xout tmp

endop

opcode FreeVerb, aa, aakkjo

  inL:a, inR:a, RoomSize:k, HFDamp:k, SRate:i, Skip:i xin

  SRate:i = (SRate < 1000 ? 44100 : SRate)
  SRate = SRate / 44100
  c1L:i = int(1116 * SRate + 0.5) / sr
  c2L:i = int(1188 * SRate + 0.5) / sr
  c3L:i = int(1277 * SRate + 0.5) / sr
  c4L:i = int(1356 * SRate + 0.5) / sr
  c5L:i = int(1422 * SRate + 0.5) / sr
  c6L:i = int(1491 * SRate + 0.5) / sr
  c7L:i = int(1557 * SRate + 0.5) / sr
  c8L:i = int(1617 * SRate + 0.5) / sr
  ap1L:i = int(556 * SRate + 0.5) / sr
  ap2L:i = int(441 * SRate + 0.5) / sr
  ap3L:i = int(341 * SRate + 0.5) / sr
  ap4L:i = int(225 * SRate + 0.5) / sr
  c1R:i = int((1116 + 23) * SRate + 0.5) / sr
  ic2R:i = int((1188 + 23) * SRate + 0.5) / sr
  c3R:i = int((1277 + 23) * SRate + 0.5) / sr
  c4R:i = int((1356 + 23) * SRate + 0.5) / sr
  c5R:i = int((1422 + 23) * SRate + 0.5) / sr
  c6R:i = int((1491 + 23) * SRate + 0.5) / sr
  c7R:i = int((1557 + 23) * SRate + 0.5) / sr
  c8R:i = int((1617 + 23) * SRate + 0.5) / sr
  ap1R:i = int((556 + 23) * SRate + 0.5) / sr
  ap2R:i = int((441 + 23) * SRate + 0.5) / sr
  ap3R:i = int((341 + 23) * SRate + 0.5) / sr
  ap4R:i = int((225 + 23) * SRate + 0.5) / sr

  if (Skip != 0) igoto SkipInit
  kfb:k = RoomSize * 0.28 + 0.7
  khf:k = exp(log(0.4 * HFDamp) / exp(log(SRate) * 0.8))
  aL:a = inL * 0.015
  tmpL:a = CombFilter(aL, kfb, khf, c1L, c2L, c3L, c4L, c5L, c6L, c7L, c8L)
  outL:a = AllPassFilter(tmpL, ap1L, ap2L, ap3L, ap4L)
  aR:a = inR * 0.015
  tmpR:a = CombFilter(aR, kfb, khf, c1R, ic2R, c3R, c4R, c5R, c6R, c7R, c8R)
  outR:a = AllPassFilter(tmpR, ap1R, ap2R, ap3R, ap4R)
  xout outL, outR

SkipInit:

endop

instr 1                              // FreeVerb

  a1:a = vco2(0.75, 440, 10)
  frq:k = port(100, 0.008, 20000)
  a1 = butterlp(a1, frq)
  a2:a = linseg:a(0, 0.003, 1, 0.01, 0.7, 0.005, 0, 1, 0)
  a1 = a1 * a2
  denorm a1
  tmp:a = rnd31:a(0.00000001, 0, 0)  // portable, but slower method
  vincr a1, tmp                      // of avoiding denormals
  aL:a, aR:a FreeVerb a1, a1, 0.9, 0.35, sr, 0
  outs a1 + aL, a1 + aR

endin
</CsInstruments>
<CsScore>
i 1 0 5
e
</CsScore>
</CsoundSynthesizer>
