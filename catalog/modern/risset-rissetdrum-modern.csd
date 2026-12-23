<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// risset-rissetdrum-modern.csd: Drum
// after Jean-Claude Risset. From The Csound Catalog: Risset Catalog. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 5, 1, 512, .004)
Tab2@global:i = ftgen(2, 0, 512, 5, 1, 512, .00012)
Tab3@global:i = ftgen(3, 0, 512, 9, 10, 1, 0, 16, 1.5, 0, 22, 2, 0, 23, 1.5, 0)
Tab4@global:i = ftgen(4, 0, 512, 9, 1, 1, 0)

// drum.o
// This is the Csound code for the Drum Instrument based on
// Risset's Introductory Catalog of Computer Synthesized Sounds
// see pp.93-94 and figure 3.26 in "Computer Music" - Dodge

instr 1
  // initialization
  i1:i = 1 / p3               // once per duration - for envelopes
  i2:i = cpspch(p4)           // convert oct. point PCH-class notation to Hz
  i3:i = p5 / 2               // these three assignments balance the three
  i4:i = p5 / 6               // branches of the drum instrument
  i5:i = p5 / 2.5

  // branch 1 - noise
  a1:a = oscili:a(i3, i1, 2)  // generate steep exponential envelope
  a1 = randi:a(a1, p6)        // generate band of noise with freq. given by p6
  a1 = oscili:a(a1, 500, 4)   // use noise band for amp input - ring mod.

  // branch 2 - inharm
  a2:a = oscili:a(i4, i1, 2)  // steep envelope with lower amplitude than a1
  a2 = oscili:a(a2, i2 * 0.1, 3) // generate inharmonic partials - 1,1.6,2.2,2.3

  // branch 3 - fund
  a3:a = oscili:a(i5, i1, 1)  // decay of f1 is less steep than f2
  a3 = oscili:a(a3, i2, 4)    // generates fundamental tone

  // global envelope to prevent clicking
  a4:a = linseg:a(1, p3 - 0.05, 1, 0.05, 0, 0.01, 0)
  outall a4 * (a1 + a2 + a3)
endin
</CsInstruments>
<CsScore>
// Risset's score for drum sound

// amp envelopes

// waveforms

//        start   dur     freq    amp     cps(noise)

i 1 1.00 1  6.0 .732 400
i 1 2.00 1  .   .824 .
i 1 2.01 .3 .   .763 .
i 1 2.33 .  .   .793 .
i 1 2.66 .  .   .671 .
i 1 3.00 .5 .   .732 .
i 1 3.50 .  .   .    .
i 1 4.06 .  .   .153 .
i 1 4.12 .  .   <    .
i 1 4.18 .  .   <    .
i 1 4.25 .  .   <    .
i 1 4.31 .  .   <    .
i 1 4.37 .  .   <    .
i 1 4.45 .  .   <    .
i 1 4.50 .  .   <    .
i 1 4.56 .  .   <    .
i 1 4.62 .  .   <    .
i 1 4.69 .  .   <    .
i 1 4.75 .  .   <    .
i 1 4.81 .  .   <    .
i 1 4.87 .  .   <    .
i 1 4.93 .  .   <    .
i 1 5.00 2  .   .916 .
i 1 5.01 3  .   .671 .
e
</CsScore>
</CsoundSynthesizer>
