<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// risset-risbel-modern.csd: Endless Glissando by Russell Pinkston
// after Jean-Claude Risset. From The Csound Catalog: Risset Catalog. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab2@global:i = ftgen(2, 0, 513, 7, 0, 512, 1)
Tab3@global:i = ftgen(3, 0, 2048, 1, "bellfunc.aif", 0, 6, 0)
Tab4@global:i = ftgen(4, 0, 513, 5, 1, 512, .0009766)

// Risset's Endless Glissando Instrument
// This classic instrument is described in Dodge's Computer Music text
// Coded by Professor Russell Pinkston - University of Texas at Austin
// from the Csound Anthology of Instruments, Orchestras, and Scores (1990)
// compiled and edited by Dr. Richard Boulanger

instr 1
  freq:i = p5

  if (freq >= 20) igoto resume

  freq = cpspch(p5)                // p5 must be in oct.PCH
resume:                            // All "kamp" TABLES USE SOUNDIN.21
  phase:k = phasor:k(1 / p6)       // a floating point bell shaped
  envlp:k = linen:k(p4, 1, p3, 1)  // function specified by risset:

  // exp(-4.8283*(1-cos(2*pi*(x-255.5)/511)))
  amp1:k = table:k(phase, 3, 1, 0, 1)
  cps1:k = tablei:k(phase, 4, 1, 0, 1)
  sig1:a = oscili:a(amp1, cps1 * freq, 1)

  amp2:k = table:k(phase + 0.1, 3, 1, 0, 1)
  cps2:k = tablei:k(phase + 0.1, 4, 1, 0, 1)
  sig2:a = oscili:a(amp2, cps2 * freq, 1)

  amp3:k = table:k(phase + 0.2, 3, 1, 0, 1)
  cps3:k = tablei:k(phase + 0.2, 4, 1, 0, 1)
  sig3:a = oscili:a(amp3, cps3 * freq, 1)

  amp4:k = table:k(phase + 0.3, 3, 1, 0, 1)
  cps4:k = tablei:k(phase + 0.3, 4, 1, 0, 1)
  sig4:a = oscili:a(amp4, cps4 * freq, 1)

  amp5:k = table:k(phase + 0.4, 3, 1, 0, 1)
  cps5:k = tablei:k(phase + 0.4, 4, 1, 0, 1)
  sig5:a = oscili:a(amp5, cps5 * freq, 1)

  amp6:k = table:k(phase + 0.5, 3, 1, 0, 1)
  cps6:k = tablei:k(phase + 0.5, 4, 1, 0, 1)
  sig6:a = oscili:a(amp6, cps6 * freq, 1)

  amp7:k = table:k(phase + 0.6, 3, 1, 0, 1)
  cps7:k = tablei:k(phase + 0.6, 4, 1, 0, 1)
  sig7:a = oscili:a(amp7, cps7 * freq, 1)

  amp8:k = table:k(phase + 0.7, 3, 1, 0, 1)
  cps8:k = tablei:k(phase + 0.7, 4, 1, 0, 1)
  sig8:a = oscili:a(amp8, cps8 * freq, 1)

  amp9:k = table:k(phase + 0.8, 3, 1, 0, 1)
  cps9:k = tablei:k(phase + 0.8, 4, 1, 0, 1)
  sig9:a = oscili:a(amp9, cps9 * freq, 1)

  amp10:k = table:k(phase + 0.9, 3, 1, 0, 1)
  cps10:k = tablei:k(phase + 0.9, 4, 1, 0, 1)
  sig10:a = oscili:a(amp10, cps10 * freq, 1)

  asum:a = sig1 + sig2 + sig3 + sig4 + sig5 + sig6 + sig7 + sig8 + sig9 + sig10

  outall asum * envlp

endin
</CsInstruments>
<CsScore>
// the sco file
// Generate x seconds (ip2)of endless glissando with a x second cycle time (ip5)
// Function 03 reads soundin.21 the bell shaped curve specified by Risset in Dodge

i 1 0 60 .305 5000 120
</CsScore>
</CsoundSynthesizer>
