<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-difftone-modern.csd: Difference Tones
// Mark Dal Porto. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)  // USES GEN10 TO COMPUTE A SINE WAVE

// difftone.orc (computer orchestra for generating "difference" tones)
// by mark dal porto

// difference tones are aural combination tones that result when two
// combined frequencies produce a lower sounding pitch or pitches.  this
// acoustic phenomena was reportedly discovered by the italian composer
// and violinist tartini around 1714.  the two most prominent difference
// tones are the quadratic difference tone (upper frequency minus lower
// frequency) and the cubic difference tone (lower frequency*2 minus upper
// frequency).  these lower pitches, although heard, are not actually
// physically present in the musical spectrum.  they result by means of a
// non-linear process that takes place in our inner ear.

instr 1
  // the following "expseg" creates a glissando from C6 to C7 and back to C6
  kgliss:k = expseg:k(1046.5, p3 * 0.5, 2093, p3 * 0.5, 1046.5) // p3=duration

  // the following "linen" is the envelope shape for the notes played
  amp:k = linen:k(p4, p3 * 0.025, p3, p3 * 0.05)          // p4=amp

  // the following "oscili" is the digital oscillator that plays the
  // glissando
  agliss:a = oscili:a(amp, kgliss, 1)

  // the following "oscili" is the digital oscillator that plays the lower
  // sustained note or "pedal" tone (C6)
  pedal:a = oscili:a(amp, 1046.5, 1)
  outall agliss + pedal
endin                                                     // end of instrument and orchestra

// did you hear the lower sliding quadratic and cubic difference tones
// created by these two oscillators?

// note:  for further information on difference tones, see rossing's
// "the science of sound and music" (2nd ed.), pp. 151-152
</CsInstruments>
<CsScore>
// Difftone.sco (computer score for generating "difference" tones)
// BY MARK DAL PORTO

// The following instrument uses 2 oscillators - one creates a glissando
// From c6 to c7 and back to c6, the other is a lower sustained "pedal"
// Note on c6. the resultant sound creates a non-linear effect in our
// Ears causing us to hear quadratic and cubic difference tones.

//  instrument    start    duration    volume

i 1 0 20 .458

e  // INDICATES THE END OF THE SCORE
</CsScore>
</CsoundSynthesizer>
