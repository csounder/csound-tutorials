<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-dynamics-modern.csd: Dynamics from a Table
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4097, 7, 0, 1024, .5, 2048, .95, 1024, 1)  // Compress - medium
Tab2@global:i = ftgen(2, 0, 4097, 9, .25, 1, 0)  // Compress - sine curve
Tab3@global:i = ftgen(3, 0, 4097, 7, 0, 1024, .95, 3072, 1)  // Compress - severe
Tab4@global:i = ftgen(4, 0, 4097, 7, 0, 1024, 0, 0, 1, 3072, 1)  // Gate 1/4
Tab5@global:i = ftgen(5, 0, 4097, 7, 0, 2048, 0, 0, 1, 2048, 1)  // Gate 1/2
Tab6@global:i = ftgen(6, 0, 4097, -7, 0, 3584, 1, 512, 1)  // Limit 7/8
Tab7@global:i = ftgen(7, 0, 4097, -7, 0, 3072, 1, 1024, 1)  // Limit 3/4
Tab8@global:i = ftgen(8, 0, 4097, 7, 0, 24, .25, 1000, .25, 3072, 1)  // Detail lift
Tab9@global:i = ftgen(9, 0, 4097, 7, 0, 96, 1, 4000, 0)  // Invert
Tab10@global:i = ftgen(10, 0, 65, 21, 1)  // Random
Tab11@global:i = ftgen(11, 0, 4097, 10, 0, 0, 0, 0, 0, 0, 1)  // Granular

instr 1                               // Dynamics processor
  setksmps 1

  levl:i = p4                         // Output level
  shape:i = p5                        // Level curve
  env:k init 0                        // Initialize output
  slope:k init 0                      // Initialize slope

  ain:a = soundin("dl_break1.aif")
  ain = ain * 32768

  kin:k = downsamp(ain)               // Convert to kr
  kin = mirror:k(kin, 0, 32767)       // Full wave rectify
  if kin > env goto up                // See if input exceeds output...
  slope = slope + 0.1                 // Increment slope
  env = env - slope                   // Ramp down
  goto out
up:
  slope = 0                           // Reset slope
  env = kin                           // Ramp up
out:
  dyn:k = tablei:k(env / 32767, shape, 1) // Waveshape dynamics
  aout:a = ain * (32767 / (env < 1 ? 1 : env)) // Remove dynamics from input
  outall (aout * dyn * levl) / 32768  // Level, process and output

endin
</CsInstruments>
<CsScore>
//  Strt Leng Levl Curve
i 1 0.00 1.47 0.99 03
e
</CsScore>
</CsoundSynthesizer>
