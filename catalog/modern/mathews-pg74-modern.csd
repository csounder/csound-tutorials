<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mathews-pg74-modern.csd: Page 74: Attack and Decay in Seconds
// Max Mathews, in Csound by Jacob Joaquin. From The Csound Catalog: Mathews: The Technology of Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, -7, 0, 96, 1, 32, .7, 22, 1, 25, .6, 25, 1, 25, .7, 31, 1, 64, .3, 64, 0, 127, 0)  // GEN7
Tab2@global:i = ftgen(2, 0, 512, -7, 0, 50, .999, 155, .999, 101, -.999, 155, -.999, 50, 0)  // GEN7
Tab3@global:i = ftgen(3, 0, 8192, -10, .999)  // GEN10

instr 4

  dur:i = p3
  amp:i = 10^(p4 / 20)     // amplitude in dB
  pch:i = int(cpspch(p5))  // pitch
  attack:i = p6            // attack time
  decay:i = p7             // decay time
  vib:i = p8               // rate of vibrato in Hz
  amt:i = pch * p9         // amount of vibrato

  steady:i = dur - attack - decay

  if (steady < 0) goto nosteady
  a2:a = linseg:a(0, attack, 127, dur - attack - decay, 255, decay, 383)
  a2 = table:a(a2, 1)
  goto resume

nosteady:
  iscale:i = 1 - ((-1 * steady) / (attack + decay))
  a2 = linseg:a(0, attack * iscale, 127, 0, 256, decay * iscale, 383)
  a2 = table:a(a2, 1)

resume:
  a2 = a2 * amp
  a3:a = oscil:a(amt, vib, 3)
  a3 = pch + a3
  a2 = oscil:a(a2, a3, 2)
  outall (a2 * 8) / 9362

endin
</CsInstruments>
<CsScore>
t 0 30
// t 0 300 ; * NOTE: The book says quarter note should equal 300.
i 4 0  .1  54 8.05 .050 .100 5.87 .0075
i 4 .2 .1  54 8.07 .    .    .    .
i 4 .5 .13 54 8.09 .    .    .    .
i 4 .6 .2  54 8.05 .    .    .    .
i 4 0  .8  54 8.00 .    .    .    .
</CsScore>
</CsoundSynthesizer>
