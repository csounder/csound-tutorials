<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-one-oscillator-each-modern.csd: Basic Analog Synth 1: Two LFOs and a Filter
// Jim Hearon. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)

// Initialize the global variables.

// LFO

gk1@global:k init 50          // Amplitude, 0.001 to 100
red1:i = 128
green1:i = 255
blue1:i = 255

gk2@global:k init 3           // Frequency, 0.001 to 50
red1 = 255
green1 = 0
blue1 = 0

// VCO

gk3@global:k init 1000        // Amplitude 2, 0.001 to 32767
red1 = 128
green1 = 255
blue1 = 255

gk4@global:k init 200         // Frequency 2, 20 to 10000
red1 = 255
green1 = 0
blue1 = 0

gk5@global:k init 0.5         // Pulse width, 0.0001 to 1
red1 = 0
green1 = 255
blue1 = 0

// noise

gk6@global:k init 200         // Amplitude 3, 0.001 to 10000
red1 = 128
green1 = 255
blue1 = 255

// VCF Moogvcf

gk9@global:k init 0.2         // Resonance, 0.0001 to 1
red1 = 255
green1 = 255
blue1 = 0

// VCA w/envelope

gk10@global:k init 10         // Amplitude 4, 0.001 to 10000
red1 = 128
green1 = 255
blue1 = 255

gk11@global:k init 2          // Envelope, 2 to 5
red1 = 255
green1 = 128
blue1 = 0

gk12@global:k init 10         // Speed, 1 to 60
red1 = 0
green1 = 255
blue1 = 0

// VCA envelope 1
gtemp1@global:i = ftgen(2, 0, 1024, -7, 0.0, 256, 1.0, 256, 0.3, 256, 0.3, 256, 0.0)
// VCA envelope 2
gtemp2@global:i = ftgen(3, 0, 1024, -7, 1.0, 1024, 0.0)
// VCA envelope 3
gtemp3@global:i = ftgen(4, 0, 1024, -7, 1.0, 512, 0.001, 512, 1.0)
// VCA envelope 4
gtemp4@global:i = ftgen(5, 0, 1024, -7, 0.0, 512, 1.0, 512, 1.0)
zakinit 3, 5
instr 1
  // LFO
  type:i = 2
  k1:k = lfo:k(gk1, gk2, type)
  // VCO
  // sine wave
  ifn:i = 1
  imode:i = 2
  a1:a = vco2(gk3, gk4 + k1, imode, gk5, 0, 0.5)
  zawm a1, 1, 1               // write vco + lfo to zak space
endin

instr 2
  // noise
  beta:k = 0.5
  a2:a = noise(gk6, beta)
  zawm a2, 1, 1               // write filtered noise to zak space
endin

instr 3
  // VCF
  fco:k = 2000
  // Scale the amplitude to 32768.
  iscale:i = 32768
  a3:a = zar(1)               // read za variable 1
  a4:a = moogvcf(a3, fco, gk9, iscale)
  zawm a4, 2, 0               // write VCF a-rate output to zak space
endin

instr 4
  // VCA w/envelope
  sig:a = zarg(2, gk10)       // read a-rate from zak space and apply gain
  cps:k init 1 / p3           // calculate kndx speed from table below
  ndx:k = phasor:k(cps * gk12) // multiplier increases speed
  env:k = tablekt:k(ndx, int(gk11), 1, 0, 1) // read thru table
  // printk 1, kenv
  // printk2 int(gk11)
  outall (sig * env) / 10570  // zak amp * gain from envelope table
  zacl 0, 1                   // clear a-rate variables or they will increase and clip
endin
</CsInstruments>
<CsScore>
// Table #1, a sine wave.

i 1 0 36
i 2 0 36
i 3 0 36
i 4 0 36

e
</CsScore>
</CsoundSynthesizer>
