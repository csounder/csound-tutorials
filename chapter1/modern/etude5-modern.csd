<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// etude5-modern.csd - Noise, Filters, Delay Lines, and Flangers
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i       = ftgen(1, 0, 4096, 10, 1)
Pulse@global:i      = ftgen(17, 0, 513, 7, 0, 10, 1, 246, 1, 10, 0, 246, 0)
Sweep@global:i      = ftgen(19, 0, 1024, -8, .1, 512, .9, 512, .1)

instr 128
  amp:i     = p4
  noise:i   = p5
  attack:i  = p6
  release:i = p7

  env:k = expseg(.001, attack, amp, p3/6, amp * .4, p3 - (attack + release + p3/6), amp * .6, release, .01)
  center:k    = expon(p8, p3, p9)
  bandwidth:k = line(p10, p3, p11)

  sig:a = reson(rand:a(noise), center, bandwidth, 2)
  outall(sig * env)
  // display(env, p3)
endin

// one tone filter feeds the next, as many times as we ask
opcode Cascade(in:a, cutoff:k, poles:i):(a)
  out1:a = tone(in, cutoff)
  if poles > 1 then
    out1 = Cascade(out1, cutoff, poles - 1)
  endif
  xout(out1)
endop

instr 129, 130, 131, 132              // four instruments, one design
  amp:i     = p4
  noise:i   = p5
  attack:i  = p6
  release:i = p7
  poles:i   = p1 - 128                // instr 129 has 1 pole, instr 132 has 4

  env:a    = linen(amp, attack, p3, release)
  cutoff:k = expon(p8, p3, p9)
  sig:a    = Cascade(rand:a(noise), cutoff, poles)
  outall(sig * env)
  // dispfft(sig, p3, 4096)
endin

instr 133
  amp:i       = ampdbfs(p4)
  freq:i      = p5
  resonance:i = p8

  cutoff:k  = expon(p6, p3, p7)
  string1:a = pluck(amp, freq, freq, 0, 1)
  band:a    = butterbp(string1, cutoff, cutoff * 0.2)
  low:a     = butterlp(string1, cutoff)
  outall(low + band * resonance)
endin

instr 134
  amp:i       = ampdbfs(p4)
  freq:i      = cpspch(p5)
  resonance:i = p8

  cutoff:k  = expon(p6, p3, p7)
  string1:a = pluck(amp, freq, freq, 0, 1)
  band:a    = butterbp(string1, cutoff, cutoff * 0.2)
  low:a     = butterlp(string1, cutoff)
  outall(low + band * resonance)
endin

instr 135
  amp:i      = p4
  ringTime:i = p5
  loopTime:i = p6

  env:a   = linen(amp, .01, p3, .01)
  voice:a = diskin:a("hellorcb.aif", 1)
  echo:a  = comb(voice * env, ringTime, loopTime)
  outall(voice * 0.75 + echo)
endin

// five variable delay lines, one after the other, mixed together
opcode Flanger(in:a, delay:a, maxDelay:i, stages:i):(a)
  out1:a = vdelay(in, delay, maxDelay)
  rest:a = 0
  if stages > 1 then
    rest = Flanger(out1, delay, maxDelay, stages - 1)
  endif
  xout(out1 + rest)
endop

instr 136
  amp:i      = p4
  noise:i    = p5
  attack:i   = p6
  release:i  = p7
  maxDelay:i = p10                    // in milliseconds

  env:k   = expseg(.001, attack, amp, p3/8, amp * .3, p3 - (attack + release + p3/8), amp * .7, release, .01)
  rate:k  = line(p8, p3, p9)
  delay:a = poscil(maxDelay, rate/p3, Sweep)
  sig:a   = Flanger(rand:a(noise), delay, maxDelay, 5)
  outall(sig * env)
endin

instr 236
  amp:i      = ampdbfs(p4)
  freq:i     = cpspch(p5)
  maxDelay:i = p11

  gate:a    = linen(1, .01, p3, .1)
  vib:k     = poscil(p6, p7, p8)
  rate:k    = line(p9, p3, p10)
  delay:a   = poscil(maxDelay, rate/p3, Sweep)
  string1:a = pluck(amp, freq + vib, freq, 0, 1)
  outall(Flanger(string1, delay, maxDelay, 5) * gate)
endin

</CsInstruments>
<CsScore>
// 128: the advance statement skips the first 10 seconds
a 0 0 10
//ins  strt  dur  amp  noise  atk  rel  cf1   cf2    bw1   bw2
i 128  1     5    .5   0.6    .5   2    8000  200    800   30
i 128  6     5    .5   0.6    .25  1    200   12000  10    200
i 128  10    5    .5   0.6    .5   2    8000  200    800   30
i 128  14    5    .5   0.6    .25  1    200   12000  10    200
i 128  18    3    .5   0.6    .15  .1   800   300    300   40
i 128  20    11   .5   0.6    1    1    40    90     10    40
i 128  23    7    .4   0.6    .05  2    8000  150    100   50
i 128  25    5    .3   0.6    2    1    800   2000   200   500
i 128  26    4    .2   0.6    .03  .1   5000  200    1000  70
i 128  27    3    .1   0.6    1    .1   30    6000   10    400
s
// 129 to 132: one, two, three and four poles
//ins  strt  dur  amp  noise  atk  rel  cut1  cut2
i 129  0     1.5  3    0.6    .1   .1   500   500
i 130  2     1.5  3    0.6    .1   .1   500   500
i 131  4     1.5  3    0.6    .1   .1   500   500
i 132  6     1.5  3    0.6    .1   .1   500   500
i 129  8     1.2  1    0.6    .01  .01  5000  40
i 130  11    1.2  1    0.6    .01  .01  5000  40
i 131  12    1.2  1    0.6    .01  .01  5000  40
i 132  13    1.2  1    0.6    .01  .01  5000  40
s
// the same section, pasted again
//ins  strt  dur  amp  noise  atk  rel  cut1  cut2
i 129  0     1.5  3    0.6    .1   .1   500   500
i 130  2     1.5  3    0.6    .1   .1   500   500
i 131  4     1.5  3    0.6    .1   .1   500   500
i 132  6     1.5  3    0.6    .1   .1   500   500
i 129  8     1.2  1    0.6    .01  .01  5000  40
i 130  11    1.2  1    0.6    .01  .01  5000  40
i 131  12    1.2  1    0.6    .01  .01  5000  40
i 132  13    1.2  1    0.6    .01  .01  5000  40
s
// two seconds of silence
f0 2
s
// 128: again, from time 0
//ins  strt  dur  amp  noise  atk  rel  cf1   cf2    bw1  bw2
i 128  0     5    .5   0.6    .5   2    8000  200    800  30
i 128  4     5    .5   0.6    .25  1    200   12000  10   200
i 128  8     3    .5   0.6    .15  .1   800   300    300  40
i 128  10    11   .5   0.6    1    1    40    90     10   40
s
// 132: ramps
//ins  strt  dur  amp  noise  atk  rel  cut1   cut2
i 132  0     .2   1    0.6    .01  .01  10000  40
i 132  +     .    <    .      .    .    <
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     .    .5   .      .    .    100
i 132  .     .    <    .      .    .    <
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     3    1    .      .    .    10000
s
f0 1
s
// 133
//ins  strt  dur  dBFS  frq  fc1   fc2  resgn
i 133  0     .1   -5    440  1000  20   1
i .    +     .    <     <    <     .    <
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    -35   55   60    20   30
i .    .     .    <     <    <     <    <
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     5    -15   880  2000  200  5
s
f0 1
s
// 134
//ins  strt  dur  dBFS  frq   fc1   fc2  resgn
i 134  0     .1   -6    8.09  1000  20   1
i .    +     .    <     <     <     .    <
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    -36   4.09  60    20   30
i .    .     .    <     <     <     <    <
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     5    -16   9.09  2000  200  5
s
f0 1
s
// 134: in quarter tones
//ins  strt  dur  dBFS  frq    fc1   fc2  resgn
i 134  0     .1   -17   8.09   8000  80   1
i .    +     .    <     8.095  <     <    <
i .    .     .    .     8.10   .     .    .
i .    .     .    .     8.105  .     .    .
i .    .     .    .     8.11   .     .    .
i .    .     .    .     8.115  .     .    .
i .    .     .    .     9.00   .     .    .
i .    .     .    .     9.005  .     .    .
i .    .     .    .     9.01   .     .    .
i .    .     .    .     9.015  .     .    .
i .    .     .    .     9.02   .     .    .
i .    .     .    .     9.025  .     .    .
i .    .     .    .     9.03   .     .    .
i .    .     .    .     9.035  .     .    .
i .    .     .    .     9.04   .     .    .
i .    .     .    .     9.045  .     .    .
i .    .     .    .     9.05   .     .    .
i .    .     .    .     9.055  .     .    .
i .    .     .    .     9.06   .     .    .
i .    .     .    .     9.065  .     .    .
i .    .     .    .     9.07   .     .    .
i .    .     .    .     9.075  .     .    .
i .    .     .    .     9.08   .     .    .
i .    .     .    .     9.085  .     .    .
i .    .     6    -30   9.09   500   50   30
s
f0 1
s
// 135: from echo to resonator
//ins  strt  dur  amp    ring  loop     frequency
i 135  0     5    0.3    10    .5       // 1/.5 = 2 Hz
i 135  5     5    0.225  5     .25      // 1/.25 = 4 Hz
i 135  10    5    0.225  5     .125     // 1/.125 = 8 Hz
i 135  15    5    0.15   2     .0625    // 1/.0625 = 16 Hz
i 135  20    5    0.15   2     .03125   // 1/.03125 = 32 Hz
i 135  25    5    0.15   2     .015625  // 1/.015625 = 64 Hz
i 135  30    5    0.03   2     .001     // 1/.001 = 1000 Hz
s
// 136: flanged noise
//ins  strt  dur  amp  noise  atk  rel  rat1  rat2  msdel
i 136  0     6    .5   0.3    .1   1    .3    10    6
i 136  6.5   6    .5   0.3    .1   2    .01   1     5

// 236: flanged strings
//ins  strt  dur  dBFS  frq   lfodep  lfofrq  lfofn  rat1  rat2  msdel
i 236  13    6    -10   4.09  1       20      1      .3    .6    8
i 236  19.5  6    -10   4.11  15      5       1      2     .1    7
i 236  26    20   -10   5.09  20      8       17     .03   1     5
i 236  31    15   -10   6.01  30      5       17     .08   2     6
i 236  36    10   -10   4.04  40      3       17     .3    .09   7
s
f0 2
s
// 134: tempo 60
//ins  strt  dur  dBFS  frq    fc1   fc2  resgn
t  0 60
i 134  0     .1   -20   8.09   8000  80   1
i .    +     .    <     8.095  <     <    <
i .    .     .    .     8.10   .     .    .
i .    .     .    .     8.105  .     .    .
i .    .     .    .     8.11   .     .    .
i .    .     .    .     8.115  .     .    .
i .    .     .    .     9.00   .     .    .
i .    .     .    .     9.005  .     .    .
i .    .     .    .     9.01   .     .    .
i .    .     .    .     9.015  .     .    .
i .    .     .    -30   9.02   9000  60   50
s
// 134: twice as fast
//ins  strt  dur  dBFS  frq    fc1   fc2  resgn
t  0 120
i 134  0     .1   -20   8.09   8000  80   1
i .    +     .    <     8.095  <     <    <
i .    .     .    .     8.10   .     .    .
i .    .     .    .     8.105  .     .    .
i .    .     .    .     8.11   .     .    .
i .    .     .    .     8.115  .     .    .
i .    .     .    .     9.00   .     .    .
i .    .     .    .     9.005  .     .    .
i .    .     .    .     9.01   .     .    .
i .    .     .    .     9.015  .     .    .
i .    .     .    -30   9.02   9000  60   50
s
// 134: half as fast
//ins  strt  dur  dBFS  frq    fc1   fc2  resgn
t  0 30
i 134  0     .1   -20   8.09   8000  80   1
i .    +     .    <     8.095  <     <    <
i .    .     .    .     8.10   .     .    .
i .    .     .    .     8.105  .     .    .
i .    .     .    .     8.11   .     .    .
i .    .     .    .     8.115  .     .    .
i .    .     .    .     9.00   .     .    .
i .    .     .    .     9.005  .     .    .
i .    .     .    .     9.01   .     .    .
i .    .     .    .     9.015  .     .    .
i .    .     .    -30   9.02   9000  60   50
s
// 134: twice as fast to half as fast
//ins  strt  dur  dBFS  frq    fc1   fc2  resgn
t  0 120 1 30
i 134  0     .1   -20   8.09   8000  80   1
i .    +     .    <     8.095  <     <    <
i .    .     .    .     8.10   .     .    .
i .    .     .    .     8.105  .     .    .
i .    .     .    .     8.11   .     .    .
i .    .     .    .     8.115  .     .    .
i .    .     .    .     9.00   .     .    .
i .    .     .    .     9.005  .     .    .
i .    .     .    .     9.01   .     .    .
i .    .     .    .     9.015  .     .    .
i .    .     .    -30   9.02   9000  60   50
s
// 134: twice as fast to a quarter as fast
//ins  strt  dur  dBFS  frq    fc1   fc2  resgn
t  0 120 1 15
i 134  0     .1   -20   8.09   8000  80   1
i .    +     .    <     8.095  <     <    <
i .    .     .    .     8.10   .     .    .
i .    .     .    .     8.105  .     .    .
i .    .     .    .     8.11   .     .    .
i .    .     .    .     8.115  .     .    .
i .    .     .    .     9.00   .     .    .
i .    .     .    .     9.005  .     .    .
i .    .     .    .     9.01   .     .    .
i .    .     .    .     9.015  .     .    .
i .    .     .    -30   9.02   9000  60   50

</CsScore>
</CsoundSynthesizer>
