<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3203-modern.csd: The Algorithm of DAM, Line by Line
// New in this edition, for chapter 32 of The Csound Book. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// The algorithm of this chapter in Csound itself, with the names of the C code.
opcode dynamics(input:a, threshold:k, comp1:i, comp2:i, rtime:i, ftime:i):(a)
  size:i = 1000                              // POWER_BUFSIZE
  powerBuffer:k[] init size                  // the last 1000 samples
  powerPos:k init 0
  power:k init 0
  gain:k init 1
  target:k init 1
  first:k init 1
  output:a init 0
  rspeed:i = 1 / (sr * rtime)                // gain change per sample
  fspeed:i = 1 / (sr * ftime)
  if first == 1 then                         // the buffer begins at the threshold
    powerBuffer = threshold / size
    power = threshold
    first = 0
  endif
  n:k = 0
  while n < ksmps do
    // estimates the current power level
    level:k = abs(input[n]) / (size * sqrt(2))
    power = max:k(power - powerBuffer[powerPos] + level, 0)
    powerBuffer[powerPos] = level
    powerPos = (powerPos + 1) % size
    // looks where the power is related to the threshold and computes the target gain
    if power > threshold then
      target = ((power - threshold) * comp1 + threshold) / power
    elseif power > 0 then
      target = threshold * pow:k(power / threshold, 1 / comp2) / power
    endif
    // moves the gain toward the target
    if gain < target then
      gain = min:k(gain + rspeed, target)
    else
      gain = max:k(gain - fspeed, target)
    endif
    // computes the output
    output[n] = input[n] * gain
    n += 1
  od
  xout(output)
endop

instr 3203
  guitar:a = soundin:a("guitar.aif") + rand:a(0.003)
  outall(dynamics(guitar, p4, p5, p6, p7, p8) * p9)
endin
</CsInstruments>
<CsScore>
// THE GUITAR, WITH A LITTLE NOISE
//ins   strt  dur  thresh  comp1  comp2  rtime  ftime  gain
i 3203  0     4    .1      1      1      .01    .1     1

// COMPRESSOR
//ins   strt  dur  thresh  comp1  comp2  rtime  ftime  gain
i 3203  4.3   4    .008    .3     1      .01    .1     2

// EXPANDER
//ins   strt  dur  thresh  comp1  comp2  rtime  ftime  gain
i 3203  8.6   4    .05     1      2      .1     .1     0.8

// LIMITER
//ins   strt  dur  thresh  comp1  comp2  rtime  ftime  gain
i 3203  12.9  4    .008    .01    1      .1     .005   2.5

// NOISE GATE
//ins   strt  dur  thresh  comp1  comp2  rtime  ftime  gain
i 3203  17.2  4    .012    1      .05    .01    .1     1
</CsScore>
</CsoundSynthesizer>
