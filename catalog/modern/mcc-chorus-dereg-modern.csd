<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-chorus-dereg-modern.csd: A Chorus That Is Not Quite Regular
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Author: Iain McCurdy (2012)
// http://iainmccurdy.org/csound.html

opcode StChorus(inL:a, inR:a, rate:k, depth:k, offset:a, width:k, mix:k):(a, a)
  // read in input arguments
  lfoshape:i = ftgentmp(0, 0, 131072, 19, 1, 0.5, 0, 0.5) // positive domain only sine wave
  porttime:k = linseg:k(0, 0.001, 0.02)          // ramping up portamento variable
  kChoDepth:k = portk(depth * 0.01, porttime)    // smooth variable changes with portk
  aChoDepth:a = interp(kChoDepth)                // interpolate to create a-rate version of k-rate variable
  modL:a = osciliktp(rate, lfoshape, 0)          // left channel LFO
  modR:a = osciliktp(rate, lfoshape, width * 0.5) // the phase of the right channel LFO is adjustable
  modL = (modL * aChoDepth) + offset             // rescale and offset LFO (left channel)
  modR = (modR * aChoDepth) + offset             // rescale and offset LFO (right channel)
  ChoL:a = vdelay(inL, modL * 1000, 1.2 * 1000)  // create varying delayed / chorused signal (left channel)
  ChoR:a = vdelay(inR, modR * 1000, 1.2 * 1000)  // create varying delayed / chorused signal (right channel)
  outL:a = ntrpol:a(inL * 0.6, ChoL * 0.6, mix)  // mix dry and wet signal (left channel)
  outR:a = ntrpol:a(inR * 0.6, ChoR * 0.6, mix)  // mix dry and wet signal (right channel)
  xout outL, outR                                // send audio back to caller instrument
endop

gPow3@global:i = ftgen(1, 0, 2048, 10, 1)        // table for storage of functions
iftlen:i = ftlen(gPow3)                          // length of the function table
icount:i = 0                                     // reset counter. (Moves for each index of the function table)
loop3:                                           // loop beginning
ix:i = ((icount / iftlen) * 2) - 1               // shift x range to -1 to 1
iy:i = ix^3                                      // apply formula to derive y
tablew iy, icount, gPow3                         // write y value to table
loop_lt icount, 1, iftlen, loop3                 // loop back and increment counter if we are not yet finished

opcode StChorusRspline(inL:a, inR:a, rate:k, dereg:k, depth:k, offset:k, width:k, mix:k):(a, a)
  // read in input arguments
  porttime:k = linseg:k(0, 0.001, 0.02)          // ramping up portamento variable
  ChoDepth:k = portk(depth * 0.01, porttime)     // smooth variable changes with portk
  kmod1:k = rspline:k(offset, ChoDepth, rate * 4 + 0.01, ((rate * 4 * dereg) + 0.01))
  kmod2:k = rspline:k(ChoDepth, offset, rate * 4 + 0.01, ((rate * 4 * dereg) + 0.01))
  kmod1 = limit:k(kmod1, 0.0001, 1.2)
  kmod2 = limit:k(kmod2, 0.0001, 1.2)
  amod1:a = interp(kmod1)
  amod2:a = interp(kmod2)
  Cho1:a = vdelay(inL, amod1 * 1000, 1.2 * 1000) // create varying delayed / chorused signal (left channel)
  Cho2:a = vdelay(inR, amod2 * 1000, 1.2 * 1000) // create varying delayed / chorused signal (right channel)
  kpan:k = rspline:k(0, 1, rate, 2 * rate * dereg) // panning
  kpan = limit:k(kpan, 0, 1)
  apan:a = interp(kpan)
  ChoL:a = (Cho1 * apan) + (Cho2 * (1 - apan))
  ChoR:a = (Cho2 * apan) + (Cho1 * (1 - apan))
  ChoL = ntrpol:a(ChoL, Cho1, width)             // width processing between auto-panned and hard-panned
  ChoR = ntrpol:a(ChoR, Cho2, width)
  outL:a = ntrpol:a(inL * 0.6, ChoL * 0.6, mix)  // mix dry and wet signal (left channel)
  outR:a = ntrpol:a(inR * 0.6, ChoR * 0.6, mix)  // mix dry and wet signal (right channel)
  xout outL, outR                                // send audio back to caller instrument
endop

instr 1
  porttime:k = linseg:k(0, 0.001, 0.05)
  rate:k init 0.5                                // Rate, 0.001 to 7
  dereg:k = 0                                    // Deregulate, 0 to 4
  depth:k init 0.2                               // Depth, 0 to 1
  koffset:k = 0.001                              // Offset, 0.0001 to 0.1
  width:k init 0.75                              // Width, 0 to 1
  level:k = 1                                    // Level, 0 to 1
  mix:k = 0.5                                    // Mix, 0 to 1
  type:k init 1                                  // Type, 1 to 2: Sine | RSpline

  mix = portk(mix, porttime)
  level = portk(level, porttime)
  koffset = portk(koffset, porttime * 0.5)
  aoffset:a = interp(koffset)

  a1:a = diskin2:a("fox.wav", 1, 0, 1)           // the live input
  a2:a = a1
  // a1 pinkish 0.1
  // a2 pinkish 0.1
  // a1 vco2 0.1,50,4,0.5
  // a2 vco2 0.1,50,4,0.5
  // a1 poscil 0.1,100
  // a2 poscil 0.1,100

  if type == 1 then
  dereg = rspline:k(-dereg, dereg, 0.1, 0.5)
  trem:k = rspline:k(0, -1, 0.1, 0.5)
  trem = pow:k(2, trem)
  a1, a2 StChorus a1, a2, rate * octave(dereg), depth * trem, aoffset, width, mix
  else
  a1, a2 StChorusRspline a1, a2, rate, dereg, depth, koffset, width, mix
  endif
  a1 = a1 * level
  a2 = a2 * level
  outs a1, a2
endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
