<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ezn-interpolation-modern.csd: What Interpolation Does
// Hans Mikelson. From The Csound Catalog: The Csound Ezine. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Interpolation
// Coded by Hans Mikelson August 2000
zakinit 100, 100                     // Initialize the Zak system

// No interpolation
instr 1
  setksmps 1

  amp:i = p4                         // Amplitude
  fqc:i = p5                         // Frequency
  pol:i = p6                         // Unipolar or bipolar table

  sig:a = oscil:a(amp, fqc, 1)       // Oscilator sans interpolation

  sig = (pol + 1) * sig - pol * amp  // Change unipolar to bipolar

  outs sig*0.207, sig*0.207                      // Output sound

endin

// Linear interpolation
instr 2
  setksmps 1

  amp:i = p4                         // Amplitude
  fqc:i = p5                         // Frequency
  pol:i = p6                         // Unipolar or bipolar table

  sig:a = oscili:a(amp, fqc, 1)      // Linear interpolation oscillator

  sig = (pol + 1) * sig - pol * amp  // Change unipolar to bipolar

  outs sig*0.207, sig*0.207                      // Output sound

endin

// Cubic interpolation
instr 3
  setksmps 1

  amp:i = p4                         // Amplitude
  fqc:i = p5                         // Frequency
  pol:i = p6                         // Unipolar or bipolar table

  sig:a = oscil3:a(amp, fqc, 1)      // Cubic interpolation oscillator

  sig = (pol + 1) * sig - pol * amp  // Change Unipolar to bipolar

  outs sig*0.207, sig*0.207                      // Ouput sound

endin

// Linear interpolation done manually
instr 4
  setksmps 1

  amp:i = p4                         // Amplitude
  fqc:i = p5                         // Frequency
  tbsz:i = 16                        // Table size

  kphs:k = phasor:k(fqc)             // Phasor

  kx0:k = int(kphs * tbsz)           // Get table index for sample on one side of the phasor
  kx1:k = (kx0 == tbsz - 1) ? 0 : kx0 + 1 // Get table index for sample on the other side of the phasor

  ay0:a = table:a(kx0, 1)            // Get table value for one side of the phasor
  ay1:a = table:a(kx1, 1)            // Get table value for other side of the phasor

  afrac:a = (kphs * tbsz - kx0)      // Find the fractional part of the phasor

  sig1:a = ay0 + (ay1 - ay0) * afrac // Get the linear interpolation value

  sig2:a = tablei:a(kphs * tbsz, 1)  // Use Csounds internal interpolation for comparison

  outs (sig1 * amp)*0.207, (sig2 * amp)*0.207        // Output the sound

endin

// Sinc interpolation done the hard way
// sin((x-t)*sr*pi)*F(t)
// ((x-t)*sr*pi)
// This instrument sets up sinc interpolation
// for the entire table.
instr 5
  setksmps 1

  amp:i = p4                         // Amplitude
  fqc:i = p5                         // Frequency
  tbsz:i = 16                        // Table size
  ipi:i = 3.14159265                 // Pi

  kphs:k = phasor:k(fqc)             // Phasor of frequency ifqc

  ay0:a = table:a(0, 1)              // Get all 16 table values
  ay1:a = table:a(1, 1)
  ay2:a = table:a(2, 1)
  ay3:a = table:a(3, 1)
  ay4:a = table:a(4, 1)
  ay5:a = table:a(5, 1)
  ay6:a = table:a(6, 1)
  ay7:a = table:a(7, 1)
  ay8:a = table:a(8, 1)
  ay9:a = table:a(9, 1)
  y10:a = table:a(10, 1)
  y11:a = table:a(11, 1)
  y12:a = table:a(12, 1)
  y13:a = table:a(13, 1)
  y14:a = table:a(14, 1)
  y15:a = table:a(15, 1)

  kfrac:k = kphs * 16                // The actual table index

  // Get the sinc function for all of the values

  as0:a = ((kfrac - 0) == 0) ? ay0 : ay0 * sin((kfrac - 0) * ipi) / (kfrac - 0) / ipi
  as1:a = ((kfrac - 1) == 0) ? ay1 : ay1 * sin((kfrac - 1) * ipi) / (kfrac - 1) / ipi
  as2:a = ((kfrac - 2) == 0) ? ay2 : ay2 * sin((kfrac - 2) * ipi) / (kfrac - 2) / ipi
  as3:a = ((kfrac - 3) == 0) ? ay3 : ay3 * sin((kfrac - 3) * ipi) / (kfrac - 3) / ipi
  as4:a = ((kfrac - 4) == 0) ? ay4 : ay4 * sin((kfrac - 4) * ipi) / (kfrac - 4) / ipi
  as5:a = ((kfrac - 5) == 0) ? ay5 : ay5 * sin((kfrac - 5) * ipi) / (kfrac - 5) / ipi
  as6:a = ((kfrac - 6) == 0) ? ay6 : ay6 * sin((kfrac - 6) * ipi) / (kfrac - 6) / ipi
  as7:a = ((kfrac - 7) == 0) ? ay7 : ay7 * sin((kfrac - 7) * ipi) / (kfrac - 7) / ipi
  as8:a = ((kfrac - 8) == 0) ? ay8 : ay8 * sin((kfrac - 8) * ipi) / (kfrac - 8) / ipi
  as9:a = ((kfrac - 9) == 0) ? ay9 : ay9 * sin((kfrac - 9) * ipi) / (kfrac - 9) / ipi
  s10:a = ((kfrac - 10) == 0) ? y10 : y10 * sin((kfrac - 10) * ipi) / (kfrac - 10) / ipi
  s11:a = ((kfrac - 11) == 0) ? y11 : y11 * sin((kfrac - 11) * ipi) / (kfrac - 11) / ipi
  s12:a = ((kfrac - 12) == 0) ? y12 : y12 * sin((kfrac - 12) * ipi) / (kfrac - 12) / ipi
  s13:a = ((kfrac - 13) == 0) ? y13 : y13 * sin((kfrac - 13) * ipi) / (kfrac - 13) / ipi
  s14:a = ((kfrac - 14) == 0) ? y14 : y14 * sin((kfrac - 14) * ipi) / (kfrac - 14) / ipi
  s15:a = ((kfrac - 15) == 0) ? y15 : y15 * sin((kfrac - 15) * ipi) / (kfrac - 15) / ipi

  // Add all the values together
  sig1:a = as0 + as1 + as2 + as3 + as4 + as5 + as6 + as7 + as8 + as9 + s10 + s11 + s12 + s13 + s14 + s15

  sig2:a = table3:a(kphs * tbsz, 1)  // Use table3 for comparison

  outs (sig1 * amp)*0.207, (sig2 * amp)*0.207        // Output the result

endin

// Sinc interpolation
// sin((x-t)*sr*pi)*F(t)
// ((x-t)*sr*pi)
instr 7
  setksmps 1

  amp:i = p4                         // Amplitude
  fqc:i = p5                         // Frequency
  level:i = p6                       // Interpolation level
  tbsz:i = p7                        // Table size
  ipi:i = 3.14159265                 // Pi
  ibn:i = level + 1                  // Base for negative levels
  ibp:i = 1                          // Base for positive levels

  kphs:k = phasor:k(fqc)             // Phasor goes from 0 to 1 at fqc ifqc.

  kxp:k = int(kphs * tbsz)           // Get the integer table index of the phasor
  kxn:k = kxp                        // Negative starts out the same as positive
  kfrac:k = (kphs * tbsz - int(kphs * tbsz)) // Get the fractional part of the phasor
  ay:a = table:a(kxp, 1)             // Get the initial table value
  sig1:a = (kfrac == 0) ? ay : ay * sin(kfrac * ipi) / kfrac / ipi // Compute sinc function for x0 value

  kcount:k = 0                       // Loop counter starts at zero
  // foreach level do
loop1:
  if (kcount >= level) kgoto cont1   // And goes up to level
  kx:k = (kxp == tbsz - 1) ? 0 : kxp + 1 // Get the next higher index but remember to loop to zero
  ay = table:a(kx, 1)                // Get the table value for that index
  cp1:k = kcount + 1                 // Calculate this ahead to save some time
  fmcp1:k = kfrac - cp1              // Calculate this ahead to save some time
  khn:k = 0.5 + 0.5 * cos(fmcp1 * ipi / level) // Hann (Hanning) Window
  as:a = (fmcp1 == 0) ? ay : khn * ay * sin(fmcp1 * ipi) / fmcp1 / ipi // Compute the sinc function for this sample
  sig1 = sig1 + as                   // Accumulate the sinc values
  kxp = kx                           // Remember which point you were on in the positive direction

  kx = (kxn == 0) ? tbsz - 1 : kxn - 1 // Get the next lower index this time loop up to table size
  ay = table:a(kx, 1)                // Get the table value
  fpcp1:k = kfrac + cp1              // Compute this ahead to save some time
  khn = 0.5 + 0.5 * cos(fpcp1 * ipi / level) // Hann (Hanning) Window
  as = (fpcp1 == 0) ? ay : khn * ay * sin(fpcp1 * ipi) / fpcp1 / ipi // Compute the sinc function for this sample
  sig1 = sig1 + as                   // Accumulate the sinc values
  kxn = kx                           // Remember which point you were on in the negative direction

  kcount = kcount + 1                // Update the loop counter
  kgoto loop1                        // Loop-Dee-Loop
cont1:

  outs (sig1 * amp)*0.207, (sig1 * amp)*0.207        // That's all

endin
</CsInstruments>
<CsScore>
f 1 0 17 10 1
f 1 3 65537 10 1
f 1 6 65537 21 1
f 1 11 17 10 1

//  Sta Dur Amp  Freq Polarity
i 1 0   .8  .916 440  0
i 2 1   .8  .916 440  0
i 3 2   .8  .916 440  0

i 1 3 .8 .916 440 0
i 2 4 .8 .916 440 0
i 3 5 .8 .916 440 0

i 1 6  .8 .763 440 1
i 2 7  .8 .763 440 1
i 1 8  .8 .763 440 1
i 3 9  .8 .763 440 1
i 1 10 .8 .885 440 1

i 4 11 .8 .916 440 0

i 5 12 .8 .916 440

//  Sta Dur Amp  Freq IntLevel TableSize
i 7 13  .05 .763 220  1        16
i 7 +   .   .763 220  2        16
i 7 .   .   .763 220  3        16
i 7 .   .   .763 220  4        16
i 7 .   .   .763 220  5        16
i 7 .   .   .763 220  6        16
i 7 .   .   .763 220  7        16
i 7 .   .   .763 220  8        16
i 7 .   .   .763 220  9        16
</CsScore>
</CsoundSynthesizer>
