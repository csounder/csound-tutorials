<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-03f13-modern.csd: Risset's Idea, Told by an Opcode
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// example by joachim heintz

gSine@global:i = ftgen(0, 0, 2^10, 10, 1)
seed 0

opcode PlayPartials, aa, iiipo
  // plays inumparts partials with frequency deviation and own envelopes and durations for each partial
  basfreq:i, numparts:i, ipan:i, partnum:i, ixtratim:i xin
  freqgen:i = basfreq * partnum                 // general frequency of this partial
  freqdev:i = random:i(-10, 10)                 // frequency deviation between -10% and +10%
  freq:i = freqgen + (freqdev * freqgen) / 100  // real frequency
  xtratim1:i = random:i(0, p3)                  // calculate additional time for this partial
  maxamp:i = 1 / numparts                       // maximum amplitude
  dbdev:i = random:i(-6, 0)                     // random deviation in dB for this partial
  amp:i = maxamp * ampdb(dbdev - partnum)       // higher partials are softer
  pandev:i = random:i(-0.1, 0.1)                // panning deviation
  ipan:i = ipan + pandev
  Env:a = transeg:a(0, 0.005, 0, amp, p3 + xtratim1 - 0.005, -10, 0) // envelope
  Sine:a = poscil:a(Env, freq, gSine)
  aL1:a, aR1:a pan2 Sine, ipan
  if xtratim1 > ixtratim then
  ixtratim:i = xtratim1                           // set ixtratim to the ixtratim1 if the latter is larger
  endif
  if partnum < numparts then                    // if this is not the last partial
  aL2:a, aR2:a PlayPartials basfreq, numparts, ipan, partnum + 1, ixtratim // call the next one
  else                                          // if this is the last partial
  p3 = p3 + ixtratim                            // reset p3 to the longest ixtratim value
  endif
  xout aL1 + aL2, aR1 + aR2
endop

instr 1                                         // time loop with metro
  freq:k init 1                                 // give a start value for the trigger frequency
  Trig:k = metro(freq)
  if Trig == 1 then                             // if trigger impulse:
  dur:k = random:k(1, 5)                        // random duration for instr 10
  numparts:k = random:k(8, 14)
  numparts = int(numparts)                      // 8-13 partials
  basoct:k = random:k(5, 10)                    // base pitch in octave values
  basfreq:k = cpsoct(basoct)                    // base frequency
  kpan:k = random:k(0.2, 0.8)                   // random panning between left (0) and right (1)
  event "i", 11, 0, dur, basfreq, numparts, kpan // call instr 11
  freq = random:k(0.25, 1)                      // set new value for trigger frequency
  endif
endin

instr 11                                        // plays one mixture with 8-13 partials
  aL:a, aR:a PlayPartials p4, p5, p6
  outs aL * 2.4, aR * 2.4
endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
