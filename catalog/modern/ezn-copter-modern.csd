<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ezn-copter-modern.csd: Helicopter
// Hans Mikelson. From The Csound Catalog: The Csound Ezine. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, -7, 2, 256, 2, 128, 8, 256, 8, 128, 20, 256, 2)
Tab3@global:i = ftgen(3, 0, 1024, -7, 30, 256, 10, 128, 8, 256, 6, 128, 2, 256, 1)

// Copter
// Coded by Hans Mikelson April 2001
zakinit 50, 50                               // Initialize the zak system

// Copter
instr 10

  dur:i = p3                                 // Duration
  iamp:i = p4                                // Amplitude
  rtab:i = p5                                // Rate table
  fcd:i = p6                                 // Fco depth
  phf:i = p7                                 // Fco phase
  iphs:i = p8                                // Separation phase
  iq:i = p9                                  // Resonance
  imode:i = p10                              // Low pass/High pass
  ibf:i = p11                                // Base frequency

  anz:a = pinkish(1)

  kamp:k = linseg:k(0, dur * 0.25, iamp, dur * 0.5, iamp, dur * 0.25, 0) // Amp envelope

  krt:k = oscili:k(1, 1 / dur, rtab)         // Controls modulation frequency
  sin1l:a = oscili:a(1, krt, 1, 0.5 + phf)   // Sine 1 is for filter Fco
  sin2l:a = oscili:a(1, krt / 2, 1)          // Sine 2 is for amplitude modulation
  rezl:a = rezzy(anz, (sin1l + 1) * fcd * krt + ibf, iq, imode) // Make sine positive add base fqc
  outl:a = rezl * sin2l * 2                  // Modulate amplitude

  sin1r:a = oscili:a(1, krt, 1, 0.25 + phf)  // Controls modulation frequency
  sin2r:a = oscili:a(1, krt / 2, 1, 0.25)    // Sine 1 is for filter Fco
  rezr:a = rezzy(anz, (sin1r + 1) * fcd * krt + ibf, iq, imode) // Make sine positive add base fqc
  outr:a = rezr * sin2r * 2                  // Modulate amplitude

  outs outl * kamp, outr * kamp              // Output the result

endin
</CsInstruments>
<CsScore>
//   Sta  Dur  Amp  FqcTab FcoDepth FcoPhase SepPhase Q  LP/HP BaseFco
i 10 0.0  20.0 .61  2      100      0        .25      5  0     100
i 10 15.0 20.0 .61  2      10       0        .45      30 0     200
i 10 30.0 10   .916 2      200      .5       .15      2  0     40
</CsScore>
</CsoundSynthesizer>
