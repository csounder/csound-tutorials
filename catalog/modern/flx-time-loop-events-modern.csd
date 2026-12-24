<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-time-loop-events-modern.csd: Phrases Written as They Play
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

instr 1                         // time loop with timout. events are triggered by event_i (i-rate)
loop:
  durloop:i = random:i(1, 4)    // duration of each loop
  timout 0, durloop, play
  reinit loop
play:
  durins:i = random:i(1, 5)     // duration of the triggered instrument
  event_i "i", 10, 0, durins    // triggers instrument 10
endin

instr 2                         // time loop with metro. events are triggered by event (k-rate)
  freq:k init 1                 // give a start value for the trigger frequency
  Trig:k = metro(freq)
  if Trig == 1 then             // if trigger impulse:
  dur:k = random:k(1, 5)        // random duration for instr 10
  event "i", 10, 0, dur         // call instr 10
  freq = random:k(0.25, 1)      // set new value for trigger frequency
  endif
endin

instr 10                        // triggers 8-13 partials
  numparts:i = random:i(8, 14)
  numparts = int(numparts)      // 8-13 as integer
  basoct:i = random:i(5, 10)    // base pitch in octave values
  basfreq:i = cpsoct(basoct)
  ipan:i = random:i(0.2, 0.8)   // random panning between left (0) and right (1)
  cnt:i = 0                     // counter
loop:
  event_i "i", 100, 0, p3, basfreq, cnt + 1, numparts, ipan
  loop_lt cnt, 1, numparts, loop
endin

instr 100                       // plays one partial
  basfreq:i = p4                // base frequency of sound mixture
  partnum:i = p5                // which partial is this (1 - N)
  numparts:i = p6               // total number of partials
  ipan:i = p7                   // panning
  freqgen:i = basfreq * partnum // general frequency of this partial
  freqdev:i = random:i(-10, 10) // frequency deviation between -10% and +10%
  // real frequency regarding deviation
  freq:i = freqgen + (freqdev * freqgen) / 100
  ixtratim:i = random:i(0, p3)  // calculate additional time for this partial
  p3 = p3 + ixtratim            // new duration of this partial
  maxamp:i = 1 / numparts       // maximum amplitude
  dbdev:i = random:i(-6, 0)     // random deviation in dB for this partial
  amp:i = maxamp * ampdb(dbdev - partnum) // higher partials are softer
  pandev:i = random:i(-0.1, 0.1) // panning deviation
  ipan = ipan + pandev
  Env:a = transeg:a(0, 0.005, 0, amp, p3 - 0.005, -10, 0)
  Sine:a = poscil:a(Env, freq)
  aL:a, aR:a pan2 Sine, ipan
  outs aL * 2.5, aR * 2.5
endin
</CsInstruments>
<CsScore>
i 1 0 36  // try this, or the next line (or both)
// i 2 0 300
</CsScore>
</CsoundSynthesizer>
