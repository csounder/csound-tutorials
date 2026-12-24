<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-re-envelope-modern.csd: A New Envelope for a Recording
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1025, 7, 1, 1024, 1)  // De-Envelope
Tab2@global:i = ftgen(2, 0, 1025, 7, 1, 1024, 0)  // Linear fade out
Tab3@global:i = ftgen(3, 0, 1025, 7, 0, 1024, 1)  // Linear fade in
Tab4@global:i = ftgen(4, 0, 1025, 7, 0, 512, 1, 512, 0)  // Linear fade in/out
Tab5@global:i = ftgen(5, 0, 1025, 5, 1, 1024, .001)  // Exponential fade out
Tab6@global:i = ftgen(6, 0, 1025, 5, .001, 1024, 1)  // Exponential fade in
Tab7@global:i = ftgen(7, 0, 1025, 5, .001, 512, 1, 512, .001)  // Exponential fade in/out
Tab8@global:i = ftgen(8, 0, 1025, 9, .5, 1, 0)  // 1/2 Sine
Tab9@global:i = ftgen(9, 0, 17, 21, 1)  // Random 1
Tab10@global:i = ftgen(10, 0, 65, 21, 1)  // Random 2

instr 1                                // Replaces natural envelope with new shape
  setksmps 1

  levl:i = p4                          // Output level
  shape:i = p5                         // Envelope shape
  numbr:i = p6                         // Number of envelope repeats
  env:k init 0                         // Initialize output
  slope:k init 0                       // Initialize slope

  ain:a = soundin("dl_break1.aif")
  ain = ain * 32768

  kin:k = downsamp(ain)                // Convert to kr
  kin = mirror:k(kin, 0, 32767)        // Full wave rectify
  if kin > env goto up                 // See if input exceeds output...
  slope = slope + 0.1                  // Increment slope
  env = env - slope                    // Ramp down
  goto out
up:
  slope = 0                            // Reset slope
  env = kin                            // Ramp up
out:
  env1:k = oscili:k(1, numbr / p3, shape) // Envelope
  aout:a = ain * (32767 / (env < 1 ? 1 : env)) // De-envelope
  outall (aout * levl * env1) / 36409  // Re-envelope, level and output

endin
</CsInstruments>
<CsScore>
//  Strt Leng Levl Shape Repeat
i 1 0.00 1.50 1.00 03    01
i 1 2.00 .    .    02    .
i 1 4.00 .    .    05    08
i 1 6.00 .    .    08    01
i 1 8.00 .    .    09    .
e
</CsScore>
</CsoundSynthesizer>
