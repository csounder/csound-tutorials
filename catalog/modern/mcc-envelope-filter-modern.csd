<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-envelope-filter-modern.csd: The Playing Opens the Filter
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Author: Iain McCurdy (2012)

opcode EnvelopeFollower(ain:a, sens:k, att:k, rel:k, freq:k, type:k, res:k, dist:k):a
  // read in input arguments
  setksmps 4
  // attck.rel.  -  adjust the response of the envelope follower here
  aFollow:a = follow2(ain, att, rel)        // amplitude following audio signal
  kFollow:k = downsamp(aFollow)             // downsample to k-rate
  kFollow = expcurve(kFollow / 0dbfs, 0.5)  // adjustment of the response of dynamics to filter frequency modulation
  kFrq:k = freq + (kFollow * sens * 10000)  // CREATE A LEFT CHANNEL MODULATING FREQUENCY BASE ON THE STATIC VALUE CREATED BY kfreq AND THE AMOUNT OF DYNAMIC ENVELOPE FOLLOWING GOVERNED BY ksens
  kFrq = limit:k(kFrq, 20, sr / 2)          // limit frequency range to prevent out of range frequencies
  if type == 1 then
  aout:a = lpf18(ain, kFrq, res, dist)      // redefine audio signal as filtered version of itself
  elseif type == 2 then
  aout = moogladder(ain, kFrq, res)         // redefine audio signal as filtered version of itself
  elseif type == 3 then
  aFrq:a = interp(kFrq)
  aout = butlp(ain, aFrq)                   // redefine audio signal as filtered version of itself
  elseif type == 4 then
  aout = tone(ain, kFrq)                    // redefine audio signal as filtered version of itself
  endif
  xout aout                                 // send audio back to caller instrument
endop

opcode SwitchPort(kin:k, upport:i, dnport:i):k
  old:k init 0
  porttime:k = (kin < old ? dnport : upport)
  kout:k = portk(kin, porttime)
  old = kout
  xout kout
endop

instr 1
  sens:k init 0.65                          // Sensitivity, 0 to 1
  att:k init 0.01                           // Attack, 0.001 to 0.5
  rel:k init 0.2                            // Release, 0.001 to 0.5
  freq:k init 1000                          // Frequency, 10 to 10000
  type:k init 1                             // Type, 1 to 4: lpf18 | moogladder | butlp | tone

  res:k init 0.75                           // Resonance, 0 to 1
  dist:k init 0                             // Distortion, 0 to 1
  level:k init 1                            // Level, 0 to 1
  a1:a = diskin2:a("fox.wav", 1, 0, 1)      // the live input
  a2:a = a1
  // a1,a2 diskin2 "808loop.wav",1,0,1
  // a1 = a1*0.4
  // a2 = a2*0.4

  mix:a = sum:a(a1, a2)
  krms:k = rms(mix * 0.5)
  krms = pow:k(krms, 0.75)
  krms = SwitchPort(krms, 0.01, 0.2)
  kon:k = 1
  off:k = 0

  OnTrig:k = trigger(krms, 1 / 6^1.5, 0)
  OffTrig:k = trigger(krms, 1 / 6^1.5, 1)
  if OnTrig == 1 then
  chnset kon, "lev1"
  elseif OffTrig == 1 then
  chnset off, "lev1"
  endif
  OnTrig = trigger(krms, 2 / 6^1.5, 0)
  OffTrig = trigger(krms, 2 / 6^1.5, 1)
  if OnTrig == 1 then
  chnset kon, "lev2"
  elseif OffTrig == 1 then
  chnset off, "lev2"
  endif
  OnTrig = trigger(krms, 3 / 6^1.5, 0)
  OffTrig = trigger(krms, 3 / 6^1.5, 1)
  if OnTrig == 1 then
  chnset kon, "lev3"
  elseif OffTrig == 1 then
  chnset off, "lev3"
  endif
  OnTrig = trigger(krms, 4 / 6^1.5, 0)
  OffTrig = trigger(krms, 4 / 6^1.5, 1)
  if OnTrig == 1 then
  chnset kon, "lev4"
  elseif OffTrig == 1 then
  chnset off, "lev4"
  endif
  OnTrig = trigger(krms, 5 / 6^1.5, 0)
  OffTrig = trigger(krms, 5 / 6^1.5, 1)
  if OnTrig == 1 then
  chnset kon, "lev5"
  elseif OffTrig == 1 then
  chnset off, "lev5"
  endif

  a1 = EnvelopeFollower(a1, sens, att, rel, freq, type, res * 0.95, dist * 100)
  a2 = EnvelopeFollower(a2, sens, att, rel, freq, type, res * 0.95, dist * 100)
  a1 = a1 * level * (1 - ((dist * 0.3)^0.02)) // scale amplitude according to distortion level (to compensate for gain increases it applies)
  a2 = a2 * level * (1 - ((dist * 0.3)^0.02))
  outs a1 * 2.7, a2 * 2.7
endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
