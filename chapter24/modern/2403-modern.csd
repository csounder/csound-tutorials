<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2403-modern.csd: A Medium Room
// Hans Mikelson. From The Csound Book, chapter 24. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

send@global:a = init(0)                      // the sound, on its way to the reverb

// an allpass filter
opcode allpass(in:a, time:i, gain:i):(a)
  old:a = init(0)
  out:a = old - gain * in                    // feedforward
  old = delay(in + gain * out, time)         // feedback
  xout(out)
endop

// an allpass filter (time1, gain1) with another one inside it
opcode nested(in:a, time1:i, gain1:i, time2:i, gain2:i):(a)
  old1:a = init(0)
  old2:a = init(0)
  inner:a = old2 - gain2 * old1              // feedforward
  out:a = inner - gain1 * in
  old1 = delay(in + gain1 * out, time1)      // feedback
  old2 = delay(old1 + gain2 * inner, time2)
  xout(out)
endop

// an allpass filter with two more inside it
opcode nested2(in:a, time1:i, gain1:i, time2:i, gain2:i, time3:i, gain3:i):(a)
  old1:a = init(0)
  old2:a = init(0)
  old3:a = init(0)
  first:a = old2 - gain2 * old1              // feedforward
  second:a = old3 - gain3 * first
  out:a = second - gain1 * in
  old1 = delay(in + gain1 * out, time1)      // feedback
  old2 = delay(old1 + gain2 * first, time2)
  old3 = delay(first + gain3 * second, time3)
  xout(out)
endop

instr 2401                                   // plays the soundfile
  sound:a, right:a diskin p6, p5
  send = sound
  outall(sound * p4)
endin

instr 2403                                   // medium room reverb
  env:k = linseg(0, 0.002, p4, p3 - 0.004, p4, 0.002, 0)
  back:a = init(0)
  in:a = butterlp(send, 6000)
  one:a = nested2(in + butterbp(back * 0.4, 1000, 500) * 0.5, 0.0047, 0.25, 0.0083, 0.35, 0.022, 0.45)
  two:a = delay(allpass(delay(one, 0.005), 0.03, 0.45), 0.067)
  three:a = nested(in + two, 0.0292, 0.25, 0.0098, 0.35)
  back = delay(three, 0.108)
  out:a = (one + two + three) * 0.5
  outch(1, out * env, 2, -out * env)         // one side is upside down, for a wide sound
endin

instr 2499                                   // clears the send
  send = 0
endin
</CsInstruments>
<CsScore>
//ins   strt  dur   amp  pitch  file            ch
i 2401  0.0   2.28  .6   1      "soundin1.aif"
//ins   strt  dur  amp  ch
i 2403  0.0   2.5  1.0
//ins   strt  dur
i 2499  0.0   4.0
</CsScore>
</CsoundSynthesizer>
