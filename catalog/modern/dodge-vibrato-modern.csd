<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-vibrato-modern.csd: Vibrato with a Random Part
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 9, 1, 1, 0)

// Vibrato.o

// p4=frequency in HZ
// p5=amp
// p6=vibrato width as a percentage of center frequency
// p7=vibrato frequency

instr 1
  dev:k = randi:k(p6, 125)             // random vibrato width deviation of +/- p6
  vib:a = oscil:a(p6, p7, 1)           // vibrato has the shape of a sine wave
  vib = (vib + dev) + 1                // add 1 for multiplication

  freq:a = vib * p4                    // apply vibrato to p4 (freq in score)
  env:a = linen:a(p5, 0.01, p3, 0.05)  // amplitude envelope
  sig:a = oscili:a(env, freq, 1)       // sine wave with vibrato and amplitude envelope
  outall sig
endin
</CsInstruments>
<CsScore>
// Vibrato.s

// Sine wave

//  start dur freq amp  vibwidth vibfreq
i 1 1     3   440  .458 .0075    6
e
</CsScore>
</CsoundSynthesizer>
