<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04a07-modern.csd: Risset's Bell Leaves the Path
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Example by Joachim Heintz

// frequency and amplitude multipliers for 11 partials of Risset's bell
gFqs@global:i = ftgen(0, 0, -11, -2, 0.56, 0.563, 0.92, 0.923, 1.19, 1.7, 2, 2.74, 3, 3.74, 4.07)
gAmps@global:i = ftgen(0, 0, -11, -2, 1, 2 / 3, 1, 1.8, 8 / 3, 1.46, 4 / 3, 4 / 3, 1, 4 / 3)
gSine@global:i = ftgen(0, 0, 2^10, 10, 1)
seed 0

instr 1                              // master instrument
  basfreq:i = 400
  fqdev:i = p4                       // maximum freq deviation in cents
  ampdev:i = p5                      // maximum amp deviation in dB
  durdev:i = p6                      // maximum duration deviation in %
  ndx:i = 0                          // count variable for loop
loop:
  fqmult:i = tab_i(ndx, gFqs)        // get frequency multiplier from table
  freq:i = basfreq * fqmult
  ampmult:i = tab_i(ndx, gAmps)      // get amp multiplier
  amp:i = ampmult / 20               // scale
  event_i "i", 10, 0, p3, freq, amp, fqdev, ampdev, durdev
  loop_lt ndx, 1, 11, loop
endin

instr 10                             // subinstrument for playing one partial
  // receive the parameters from the master instrument
  freqnorm:i = p4                    // standard frequency of this partial
  ampnorm:i = p5                     // standard amplitude of this partial
  fqdev:i = p6                       // maximum freq deviation in cents
  ampdev:i = p7                      // maximum amp deviation in dB
  durdev:i = p8                      // maximum duration deviation in %
  // calculate frequency
  icent:i = random:i(-fqdev, fqdev)  // cent deviation
  freq:i = freqnorm * cent(icent)
  // calculate amplitude
  idb:i = random:i(-ampdev, ampdev)  // dB deviation
  amp:i = ampnorm * ampdb(idb)
  // calculate duration
  durperc:i = random:i(-durdev, durdev) // duration deviation (%)
  ptdur:i = p3 * 2^(durperc / 100)
  p3 = ptdur                         // set p3 to the calculated value
  // play partial
  env:a = transeg:a(0, 0.01, 0, amp, p3 - 0.01, -10, 0)
  part:a = poscil:a(env, freq, gSine)
  outs part, part
endin
</CsInstruments>
<CsScore>
//          frequency   amplitude   duration
//          deviation   deviation   deviation
//          in cent     in dB       in %
// unchanged sound (twice)
r 2
i 1 0 5 0 0 0
s
// slight variations in frequency
r 4
i 1 0 5 25 0 0
// slight variations in amplitude
r 4
i 1 0 5 0 6 0
// slight variations in duration
r 4
i 1 0 5 0 0 30
// slight variations combined
r 6
i 1 0 5 25 6 30
// heavy variations
r 6
i 1 0 5 50 9 100
</CsScore>
</CsoundSynthesizer>
