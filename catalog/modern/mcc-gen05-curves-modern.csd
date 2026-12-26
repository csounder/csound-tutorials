<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-gen05-curves-modern.csd: GEN05: Exponential Segments
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, -16, 1, 0, 0)

instr 1
  kmode:k init 1                        // Edit method, 1 to 2: sliders | drawing
  if kmode == 1 then

  // read in widgets
  gval1@global:k init 0                 // Value 1, 0 to 1
  gval2@global:k init 1                 // Value 2, 0 to 1
  gval3@global:k init 0                 // Value 3, 0 to 1

  gdur1@global:k init 0                 // Duration 1, 0 to 4096
  gdur2@global:k init 4096              // Duration 2, 0 to 4096

  goffset@global:k init 0.001           // Offset, 0.0001 to 0.1

  // if any of the variables in the input list are changed, a momentary '1' trigger is generated at the output. This trigger is used to update function tables.
  trig:k = changed(gval1, gval2, gval3, gdur1, gdur2, goffset)
  if trig == 1 then
  reinit UPDATE
  endif
UPDATE:
  // Update function table
  if (i(gdur1) + i(gdur2)) > 4096 then  // if sum of segments exceeds table size...
  dur1:i = i(gdur1) * (4096 / (i(gdur1) + i(gdur2))) // ...scale segment durations down
  dur2:i = i(gdur2) * (4096 / (i(gdur1) + i(gdur2)))
  rem:i = 0                             // remainder duration of table
  else                                  // if sum of segments is less than table size...
  dur1 = i(gdur1)
  dur2 = i(gdur2)
  rem = 4096 - (i(gdur1) + i(gdur2))    // remainder duration of table
  endif
  gi1@global:i = ftgen(1, 0, 4096, -5, i(gval1) + i(goffset), dur1, i(gval2) + i(goffset), dur2, i(gval3) + i(goffset), rem, i(goffset))
  chnset "tablenumber(1)", "table"      // update table display
  rireturn
  endif

  TestGen:k init 1                      // Test
  speed:k init 1                        // Speed, 0.25 to 8
  amp:k init 0.5                        // Level, 0 to 1
  freq:k init 500                       // Frequency, 50 to 5000
  aphasor:a = phasor:a(speed)
  env:a = tablei:a(aphasor, gi1, 1)
  sig:a = vco2(0.4 * amp * TestGen, freq, 4, 0.5) // triangle audio wave
  sig = sig * (env - goffset)           // remove GEN05 offset
  outs sig * 4.3, sig * 4.3
endin
</CsInstruments>
<CsScore>
// create the function table
// play instrument 1 for 1 hour
i 1 0 36
</CsScore>
</CsoundSynthesizer>
