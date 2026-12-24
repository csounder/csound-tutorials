<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-kopdistort-modern.csd: Moving Distortion
// Kopyc. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)  // PURE SINE FOR INSTR 2
Tab2@global:i = ftgen(2, 0, 1025, 7, 0, 250, -1, 524, 1, 250, 0)  // TRANSFER FUNCTION: RAMP WITH TRIANGS
Tab3@global:i = ftgen(3, 0, 33, 7, .01, 16, 1, 17, 1)  // VOLUME ADJUSTMENT FOR ABOVE XFER
Tab4@global:i = ftgen(4, 0, 17, 7, 0, 17, 1)  // RAMP FOR ENVELOPE ATTACK
Tab5@global:i = ftgen(5, 0, 65, 10, 1)  // COARSE SINE FOR CONTROL SIGNALS
Tab6@global:i = ftgen(6, 0, 1024, 10, 1)  // IN THIS CASE, SINCE WE COMPARING,

// computer music -- first project

gmaxamp@global:i = 0.977

instr 1
  // a modulating distortion instrument using transfer functions
  // p3            =         duration
  // p4            =         amplitude (1 = full volume)
  // p5            =         fundamental pitch in oct.int format
  // p6            =         timbre control (1 = full timbre at start)
  // p7            =         timbre modulation frequency (cps)
  // p8            =         timbre modulation depth (0 to 1)

  // f2            =         xfer function
  // f3            =         volume adjustment for xfer function
  // f4            =         envelope rise function
  // f5            =         coarse sine function for modulator
  // f6            =         function for fundamental

  amp:k = envlpx:k(p4, 0.2 * p3, p3, 0.7 * p3, 4, -0.2, 0.01)
  // a nice sharp rise (F4),
  // slow decay envelope
  // which scales final output

  tmod:k = oscil:k(p8, p7, 5)            // timbre modulator, sine (coarse)

  famp:k = p6 * (1 - tmod) * 0.5

  indx:a = oscil:a(famp, cpspch(p5), 6)  // fundamental (F6), modulated,
  // is index for xfer function

  xfer:a = tablei:a(indx, 2, 1, 0.5, 1)  // transfer function (F2)
  // index has max of -.5 to +.5
  // offset = .5, with wraparound
  // output has max of -1 to +1

  if famp >= 0.5 kgoto wrap
  sind:k = famp / 0.5 * ftlen(3)
  scal:k = tablei:k(sind, 3)             // find scaling value that will bring
  kgoto putout                           // output of xfer always -1 to +1

wrap:                                    // if index is wrapping around,
  scal = 1                               // it's hitting max xfer, so use
  // scale of 1.

putout:
  xnorm:a = xfer / scal
  sig:a = xnorm * gmaxamp * amp          // scale final output signal by envelope
  outall sig
endin

instr 2
  // pure sine insrument for comparison of distortion

  // p3            =         duration
  // p4            =         amplitude (1 = full volume)
  // p5            =         fundamental pitch in oct.int format

  // f1            =         sine wave
  // f4            =         envelope rise shape

  amp:k = envlpx:k(p4, 0.2 * p3, p3, 0.7 * p3, 4, -0.2, 0.01)
  a1:a = oscil:a(amp, cpspch(p5), 1)     // simple sine oscillator
  sig:a = a1 * gmaxamp                   // scale output signal so we can hear it
  outall sig
endin
</CsInstruments>
<CsScore>
// A test of the modulating distortion instrument

// FUNCTION DEFINITIONS

// FROM -1 TO + 1

// ACCORDING TO TOTAL DISTORTION INDEX

// WE'LL USE A PURE SINE FOR INSTR 1 TOO

// TEST SCORE
// TIME AND DUR ARE IN SECONDS
// AMP = 1 FOR FULL AMPLITUDE
// PITCH IS IN OCTAVE.INTERVAL FORMAT
// Timbre control is 0 to 1, mod freq in cps, and mod depth 0 to 1.
// (if mod depth = 1, then the timbre will modulate from 0 to twice the value
// OF TIMBRE CONTROL)

//                         timbre     timbre mod
// Inst   Time    Dur     Amp     Pitch   Ctrl Freq    Depth
// First some comparisons of pure tones vs. distortions
i 2 0 3 1 8.01
i 1 3 3 1 8.01 .5 1 .5

// Now show that same timbral effect is independent of overall amplitude
i 2 6 3 .3 7.01
i 1 9 3 .3 7.01 .5 1 .5

// SHOW OFF FULL DISTORTION SWEEP
i 2 12 3 .5 7.05
i 1 15 3 .5 7.05 .5 5 .9

//  AND FAST MODULATION UP   NEAR FULL DISTORTION
i 2 18  3    .3         7.05
i 1 21  3    .3         7.05 .8   10   .2

// Here modulation brings us just to the edge of distortion
i 2 24 3 .5 7.06
i 1 27 3 .5 7.06 .3 2 .7

//AND RETURN TO STARTING PITCH
i 2   30     6  1        8.01
e
</CsScore>
</CsoundSynthesizer>
