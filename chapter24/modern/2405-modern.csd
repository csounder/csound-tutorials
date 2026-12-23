<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2405-modern.csd: A System for Building Reverbs
// Hans Mikelson. From The Csound Book, chapter 24. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

ch@global:a[] init 6                         // the channels that connect the instruments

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

// one echo: how far left or right, and how long ago
opcode echo(in:a, x:i, y:i, faint:i):(a, a)
  angle:i = taninv(x / y)
  distance:i = sqrt(x * x + y * y)
  sound:a = delay(in / (1 + distance / faint), distance / 333)
  side:i = (angle + 3.141592) / 4 / 3.141592
  xout(sound * sqrt(side), sound * sqrt(1 - side))
endop

instr 2                                      // plays a soundfile
  sound:a = diskin:a(p6, p5)
  ch[p7] = sound
  outall(sound * p4)
endin

instr 17                                     // the first echoes from four walls
  env:k = linseg(0, 0.002, p4, p3 - 0.004, p4, 0.002, 0)
  in:a = ch[p11]
  left0:a, right0:a echo in, p5 - p7, p6 - p8, 2                  // straight from the source
  left1:a, right1:a echo in, p5 - p7, p6 + p8, 4
  left2:a, right2:a echo in, p6 - p8, p5 + p7, 4
  left3:a, right3:a echo in, p5 - p7, 2 * p10 - p6 - p8, 4
  left4:a, right4:a echo in, p6 - p8, 2 * p9 - p5 - p7, 4
  ch[p12] = (left0 + left1 + left2 + left3 + left4) * env
  ch[p13] = (right0 + right1 + right2 + right3 + right4) * env
  outch(1, ch[p12], 2, ch[p13])
endin

instr 21                                     // small room
  env:k = linseg(0, 0.002, p4, p3 - 0.004, p4, 0.002, 0)
  back:a = init(0)
  in:a = butterlp(ch[p5], 6000) + butterbp(back * 0.5, 1600, 800) * 0.5
  one:a = nested2(delay(in, 0.024), 0.0047, 0.15, 0.022, 0.25, 0.0083, 0.3)
  back = nested(one, 0.036, 0.08, 0.03, 0.3)
  out:a = one * 0.5 + back * 0.6
  outch(1, out * env, 2, -out * env)
endin

instr 27                                     // large room with controls
  env:k = linseg(0, 0.002, p4, p3 - 0.004, p4, 0.002, 0)
  size:i = p6                                  // makes every delay longer
  g:i = p7                                     // makes the echoes denser
  back:a = init(0)
  in:a = butterlp(ch[p5], p9) + butterlp(butterhp(back * 0.5, p10), p11) * 0.5 * p8
  one:a = delay(allpass(allpass(in, 0.008 * size, 0.3 * g), 0.012 * size, 0.3 * g), 0.004 * size)
  two:a = delay(nested(delay(one, 0.017 * size), 0.025 * size, 0.5 * g, 0.062 * size, 0.25 * g), 0.031 * size)
  back = nested2(delay(two, 0.003 * size), 0.12 * size, 0.5 * g, 0.076 * size, 0.25 * g, 0.03 * size, 0.25 * g)
  ch[p12] = (one * 1.5 + two * 0.8 + back * 0.8) * env
endin

instr 91                                     // plays two channels
  env:k = linseg(0, 0.002, p4, p3 - 0.004, p4, 0.002, 0)
  outch(1, ch[p5] * env, 2, ch[p6] * env)
endin

instr 99                                     // clears the channels
  ch = ch * 0
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  amp  pitch  file            ch
i 2    0.0   2.7  1.0  1      "soundin5.aif"  1
//ins  strt  dur  amp  ch
i 21   0.0   2.2  1.0  1
//ins  strt  dur  amp  earx  eary  srcx  srcy  wallx  wally  in  out1  out2
i 17   0.0   3.5  8    10    13    58    24    80     120    1   2     3
//ins  strt  dur  amp  in  decay  dense1  dense2  pre    hipass  lopass  out
i 27   0.0   4.0  .3   2   1.50   .80     1.4     10000  5100    200     4
i 27   0.0   4.0  .3   3   1.52   .82     1.5     10100  5000    210     5
//ins  strt  dur  amp  in1  in2
i 91   0     4.0  1    4    5
//ins  strt  dur
i 99   0.0   4.0
</CsScore>
</CsoundSynthesizer>
