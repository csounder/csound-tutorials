<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-pitch-wheel-synth-modern.csd: Basic Analog Synth 2: Pitch Wheel and Filter Wheel
// Jim Hearon. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Initialize the global variables.

// Roller, pitch
gpitch@global:k init 4         // , 2 to 6
red1:i = 128
green1:i = 255
blue1:i = 255

// Check box, pitch

gbut1@global:k init 0          // pitch

// Roller, mod
gmod@global:k init 6000        // , 20 to 8000
red1 = 0
green1 = 255
blue1 = 0

// Check box, mod

gbut2@global:k init 0          // mod

// VCO

gk5@global:k init 1.14         // Amplitude, 0.001 to 1

red1 = 128
green1 = 255
blue1 = 255

// gk6,ih6  FLknob  "Freq", 0.001, sr/2, -1, 1, -1,55, 135, 45
gk6@global:k init 200          // Frequency, 20 to 8000
red1 = 255
green1 = 0
blue1 = 0

gk7@global:k init 0.5          // Pulse width, 0.0001 to 1

red1 = 0
green1 = 255
blue1 = 0

// VCF Moogvcf

gk9@global:k init 0.7          // Resonance, 0.0001 to 1

red1 = 255
green1 = 255
blue1 = 0

zakinit 3, 5

instr 1
  // VCO w/PITCH wheel

  gpitch2@global:k init 0
  goct@global:k = octcps(gk6)  // convert cps to octptdecimal

  // if pitch wheel unchecked use reg freq dial
  if (gbut1 == 0) then
  a1:a = vco2(gk5, gk6, 2, gk7, 0, 0.5)
  zawm a1, 1, 1                // write vco to zak space
  endif
  // if mod wheel checked use 2-octave pitch variation
  if (gbut1 == 1) then
  if (gpitch >= 4) then
  gpitch2 = (gpitch % 4) * -1  // invert pitch wheel
  elseif (gpitch < 4) then
  gpitch2 = 4 - (gpitch % 4)
  endif
  a1 = vco2(gk5, cpsoct(goct + gpitch2), 2, gk7, 0, 0.5)
  zawm a1, 1, 1                // write vco + lfo to zak space
  endif
endin

instr 2
  // VCF w/MOD wheel
  // filter-cutoff frequency
  fco:i = 2000

  gmod2@global:k init 0
  a2:a = zar(1)                // read za variable 1

  // if mod wheel unchecked use set i-rate cutoff freq
  if (gbut2 == 0) then
  a3:a = moogvcf2(a2, fco, gk9) // gk9 is resonance
  zawm a3, 2, 0                // write VCF a-rate output to zak space
  endif
  // if mod wheel checked use mod wheel k-rate cutoff freq
  if (gbut2 == 1) then
  gmod2 = (gmod * -1) + (8200) // invert mod wheel
  a3 = moogvcf2(a2, gmod2, gk9)
  zawm a3, 2, 0
  endif
endin

instr 3
  // AUDIO outs

  sig:a = zarg(2, 1)           // read a-rate from zak space w/no extra gain
  outs sig, sig

  zacl 0, 1                    // clear a-rate variables or they will increase and clip

endin
</CsInstruments>
<CsScore>
i 1 0 36
i 2 0 36
i 3 0 36
e
</CsScore>
</CsoundSynthesizer>
