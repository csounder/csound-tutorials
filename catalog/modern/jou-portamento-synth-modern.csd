<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-portamento-synth-modern.csd: Basic Analog Synth 3: Portamento
// Jim Hearon. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Initialize the global variables.

// VCO
gk1@global:k init 0.732  // Amplitude, 0.001 to 20000
red1:i = 128
green1:i = 255
blue1:i = 255

gk2@global:k init 200    // Frequency, 20 to 8000
red1 = 255
green1 = 0
blue1 = 0

gk3@global:k init 0.5    // Pulse width, 0.0001 to 1
red1 = 255
green1 = 128
blue1 = 0

// portamento

gk4@global:k init 0.001  // Time, .001 to 1
red1 = 0
green1 = 255
blue1 = 0

// Check box, Portamento On/Off
gbut1@global:k init 0    // Portamento

zakinit 3, 5
instr 1
  // VCO
  // if portamento unchecked use freq dial without glide
  if (gbut1 == 0) then
  a1:a = vco2(gk1, gk2, 2, gk3, 0, 0.5)
  zawm a1, 1, 1          // write vco to zak space
  endif
  // if portamento checked use glide
  if (gbut1 == 1) then
  val:k = portk(gk2, gk4)
  a1 = vco2(gk1, val, 2, gk3, 0, 0.5)
  zawm a1, 1, 1          // write vco to zak space
  endif
endin

instr 2
  // AUDIO outs
  sig:a = zarg(1, 1)     // read a-rate from zak space w/no extra gain
  outs sig, sig
  zacl 0, 1              // clear a-rate variables or they will increase and clip
endin
</CsInstruments>
<CsScore>
i 1 0 40
i 2 0 40
e
</CsScore>
</CsoundSynthesizer>
