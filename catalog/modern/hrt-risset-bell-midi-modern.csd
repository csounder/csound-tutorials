<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-risset-bell-midi-modern.csd: Risset's Bell, Played by Touch
// Joachim Heintz. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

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
  // ;scale desired deviations for maximum velocity
  // frequency (cent)
  mxfqdv:i = 100
  // amplitude (dB)
  mxampdv:i = 12
  // duration (%)
  mxdurdv:i = 100
  // ;get midi values
  basfreq:i = cpsmidinn(p4)          // base frequency
  ampmid:i = 1 * p5 / 127            // receive midi-velocity and scale 0-1
  // ;calculate maximum deviations depending on midi-velocity
  fqdev:i = mxfqdv * ampmid
  ampdev:i = mxampdv * ampmid
  durdev:i = mxdurdv * ampmid
  // ;trigger subinstruments
  ndx:i = 0                          // count variable for loop
loop:
  fqmult:i = tab_i(ndx, gFqs)        // get frequency multiplier from table
  freq:i = basfreq * fqmult
  ampmult:i = tab_i(ndx, gAmps)      // get amp multiplier
  amp:i = ampmult / 20               // scale
  event_i "i", 10, 0, 3, freq, amp, fqdev, ampdev, durdev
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
  outs part * 0.69, part * 0.69
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
