<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ezn-electric-snare-modern.csd: Electric Snare
// Hans Mikelson. From The Csound Catalog: The Csound Ezine. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)

// Electric Snare
// by Hans Mikelson March 2000
zakinit 50, 50                                        // May need this later

// Electric Snare
instr 25

  dur:i = p3                                          // Duration
  iamp:i = p4                                         // Amplitude
  fqc:i = cpspch(p5)                                  // Pitch to frequency
  panl:i = sqrt(p6)                                   // Pan left
  panr:i = sqrt(1 - p6)                               // Pan right
  rez:i = 0.9 + p7 * 0.1                              // Tone
  spdec:i = p8                                        // Spring decay
  spton:i = p9                                        // Spring tone
  spmix:i = p10                                       // Spring mix
  spq:i = p11                                         // Spring Q

  dclk:k = linseg:k(1, dur - 0.002, 1, 0.002, 0)      // Declick envelope
  aamp:a = linseg:a(1, 0.2 / fqc, 1, 0.2 / fqc, 0, dur - 0.002, 0) // An amplitude pulse
  ampr:a = expseg:a(0.1, 0.002, 1, 0.2 * spdec, 0.005) // Noise envelope

  arnd:a = rand:a(1, 0.5, 1)                          // High quality noise
  arnd = (arnd - 0.5) * 2 * ampr                      // Make it positive and negative

  hp1:a = rezzy(arnd, 2700 * spton, 5 * spq, 1)       // High pass rezzy based at 2700
  hp2:a = butterbp(arnd, 2000 * spton, 500 / spq)     // Generate an undertone
  hp3:a = butterbp(arnd, 5400 * spton, 500 / spq)     // Generate an overtone
  ahp:a = pareq(hp1 + hp2 * 0.7 + hp3 * 0.3, 15000, 0.1, 0.707, 2) // Attenuate the highs a bit

  osc1:a = vco(1, 400, 2, 1, 1, 1)                    // Use a pulse of the vco to stimulate the filters
  osc:a = -osc1 * aamp                                // Multiply by the envelope pulse
  osc2:a = butterlp(osc, 12000)                       // Lowpass at 12K to take the edge off

  sig1:a = moogvcf(osc, fqc, 0.9 * rez)               // Moog filter with high resonance for basic drum tone
  sig2:a = moogvcf(osc * 0.5, fqc * 2.1, 0.75 * rez)  // Sweeten with an overtone

  // Mix drum tones, pulse and noise signal & declick
  aout:a = (sig1 + sig2 + osc2 * 0.1 + ahp * spmix) * iamp * dclk * 2

  outs aout * panl, aout * panr                       // Output the sound

endin
</CsInstruments>
<CsScore>
// Electric Snare
// by Hans Mikelson March 2000

// Electric Snare
//   Sta    Dur  Amp  Pitch Pan HitQ SprDec SprTone SprMix SprQ
i 25 0.0000 .25  0    7.02  .5  1.3  1      1       1      1
i 25 0.2500 .    .348 .     .   .    .      .       .      .
i 25 0.7500 .    .348 .     .   .    .      .       .      .
i 25 1.2500 .    .348 .     .   .    .      .       .      .
i 25 1.3750 .    .174 .     .   1.2  .7     .       .      .
i 25 1.7500 .    .348 .     .   1.3  1      .       .      .
i 25 2.0000 .125 .087 .     .   1.1  .7     .       .      .
i 25 2.0625 .    .174 .     .   .    .      .95     .      .
i 25 2.1250 .    .116 .     .   .    .      .90     .      .
i 25 2.1875 .    .174 .     .   .    .      .95     .      .
i 25 2.2500 .25  .348 .     .   1.3  1      1       .      .
i 25 2.7500 .    .348 .     .   1.2  .      .       .      .
i 25 3.2500 .125 .313 .     .   1.3  1      .       .      .
i 25 3.3125 .    .116 .     .   1.1  .7     .       .      .
i 25 3.3750 .    .174 .     .   1.2  .      .       .      .
i 25 3.4375 .    .313 .     .   1.3  1      .       .      .
i 25 3.7500 .25  .348 .     .   .    .      .       .      .
s
i 25 0.0000 .25  0    7.02 .5 1.3 1  1   1 1
i 25 0.2500 .    .348 .    .  .   .  .   . .
i 25 0.7500 .    .348 .    .  .   .  .   . .
i 25 1.2500 .    .348 .    .  .   .  .   . .
i 25 1.3750 .    .174 .    .  1.2 .7 .   . .
i 25 1.7500 .    .348 .    .  1.3 1  .   . .
i 25 2.0000 .125 .087 .    .  1.1 .7 .   . .
i 25 2.0625 .    .174 .    .  .   .  .95 . .
i 25 2.1250 .    .116 .    .  .   .  .90 . .
i 25 2.1875 .    .174 .    .  .   .  .95 . .
i 25 2.2500 .25  .348 .    .  1.3 1  1   . .
i 25 2.7500 .    .348 .    .  1.2 .  .   . .
i 25 3.2500 .125 .313 .    .  1.3 1  .   . .
i 25 3.3125 .    .116 .    .  1.1 .7 .   . .
i 25 3.3750 .    .174 .    .  1.2 .  .   . .
i 25 3.4375 .    .313 .    .  1.3 1  .   . .
i 25 3.7500 .25  .348 .    .  .   .  .   . .
s
i 25 0.0000 .25  0    7.02 .5 1.3 1  1   1 1
i 25 0.2500 .    .348 .    .  .   .  .   . .
i 25 0.7500 .    .348 .    .  .   .  .   . .
i 25 1.2500 .    .348 .    .  .   .  .   . .
i 25 1.3750 .    .174 .    .  1.2 .7 .   . .
i 25 1.7500 .    .348 .    .  1.3 1  .   . .
i 25 2.0000 .125 .087 .    .  1.1 .7 .   . .
i 25 2.0625 .    .174 .    .  .   .  .95 . .
i 25 2.1250 .    .116 .    .  .   .  .90 . .
i 25 2.1875 .    .174 .    .  .   .  .95 . .
i 25 2.2500 .25  .348 .    .  1.3 1  1   . .
i 25 2.7500 .    .348 .    .  1.2 .  .   . .
i 25 3.2500 .125 .313 .    .  1.3 1  .   . .
i 25 3.3125 .    .116 .    .  1.1 .7 .   . .
i 25 3.3750 .    .174 .    .  1.2 .  .   . .
i 25 3.4375 .    .313 .    .  1.3 1  .   . .
i 25 3.7500 .25  .348 .    .  .   .  .   . .
s
i 25 0.0000 .25  0    7.02 .5 1.3 1  1   1 1
i 25 0.2500 .    .348 .    .  .   .  .   . .
i 25 0.7500 .    .348 .    .  .   .  .   . .
i 25 1.2500 .    .348 .    .  .   .  .   . .
i 25 1.3750 .    .174 .    .  1.2 .7 .   . .
i 25 1.7500 .    .348 .    .  1.3 1  .   . .
i 25 2.0000 .125 .087 .    .  1.1 .7 .   . .
i 25 2.0625 .    .174 .    .  .   .  .95 . .
i 25 2.1250 .    .116 .    .  .   .  .90 . .
i 25 2.1875 .    .174 .    .  .   .  .95 . .
i 25 2.2500 .25  .348 .    .  1.3 1  1   . .
i 25 2.7500 .    .348 .    .  1.2 .  .   . .
i 25 3.2500 .125 .313 .    .  1.3 1  .   . .
i 25 3.3125 .    .116 .    .  1.1 .7 .   . .
i 25 3.3750 .    .174 .    .  1.2 .  .   . .
i 25 3.4375 .    .313 .    .  1.3 1  .   . .
i 25 3.7500 .25  .348 .    .  .   .  .   . .
s
//   Sta    Dur   Amp  Pitch Pan HitQ SprDec SprTone SprMix SprQ
i 25 0.0000 .125  .116 7.00  1   1.0  .7     1       1      1
i 25 +      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     .267 .     0   1.4  .      .       .      .
i 25 .      .0625 .116 7.04  0   1.4  .5     .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     .29  .     1   1.0  .      .       .      1.2
</CsScore>
</CsoundSynthesizer>
