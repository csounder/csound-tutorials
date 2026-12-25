<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-strange-attractor-bass-modern.csd: Bass from a Planet
// Hans Mikelson. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)

// <Header>
// Designer: Hans Mikelson
// Email:
// Name: dyntern
// Description: Synth Bass
// Channels: 2
// instrs: 1
// Type: Synthesis
// Instrument: Bass
// Method: Mathematical
// Opcodes: linseg, oscil, butterhp, planet
// Samples: no
// Files: no
// MIDI: no
// AudioIn: no
// GUI: no
// Rating: 7
// Other:
// </Header>

instr 10

  dur:i = p3                                         // Duration
  iamp:i = p4 * 0.5                                  // Amplitude
  fqc:i = cpspch(p5)                                 // Frequency
  panl:i = sqrt(p6)                                  // Pan left
  panr:i = sqrt(1 - p6)                              // Pan right
  mass1:i = p7                                       // Mass 1
  mass2:i = p8                                       // Mass 2

  kamp:k = linseg:k(0, 0.02, 1, dur - 0.04, 1, 0.02, 0)

  // Mass1   Mass2   Sep  X  Y   Z   VX  VY  VZ   h     Friction
  axp:a, ayp:a, azp:a planet mass1, mass2, 2.2, 2, 0.1, 0.1, 0.5, 0.6, -0.1, 0.0002, 0.01

  rosl:a = oscil:a(2 + azp, 3.01 * fqc, 1)           // Rose Curve
  axl:a = oscil:a(rosl, fqc, 1, 0.10)                // Convert from polar to
  ayl:a = oscil:a(rosl, fqc, 1, 0.35)                // rectangular coordinates
  azl:a = (1 + 0.01 * (ayp + axp)) * cos((1 + axp * 0.1) * (axl + 1) * (ayl + 1) * 0.7) / (1 + (axl - azp) * (axl - azp) * 0.1) - 0.5 // Compute a bumpy 3D surfaceay

  rosr:a = oscil:a(4 + 2 * azp, 2.99 * fqc, 1, 0.2)  // Rose Curve
  axr:a = oscil:a(rosr, fqc, 1, 0.10)                // Convert from polar to
  ayr:a = oscil:a(rosr, fqc, 1, 0.35)                // rectangular coordinates
  azr:a = (1 + 0.01 * (ayp + axp)) * cos((1 + axp * 0.02) * (axr + 1) * (ayr + 1) * 0.5) / (1 + (axr - azp) * (axr - azp) * 0.1) - 0.5 // Compute a bumpy 3D surfaceay

  outl:a = butterhp(azl, 10)
  outr:a = butterhp(azr, 10)

  outs outl * iamp * kamp * panl, outr * iamp * kamp * panr

endin
</CsInstruments>
<CsScore>
//   Sta Dur Amp Pitch Pan Mass1 Mass2
i 10 0   20  .61 5.00  .3  .5    .35
i 10 5   15  .61 6.00  .7  .6    .43
i 10 10  10  .61 6.07  .5  .35   .80
</CsScore>
</CsoundSynthesizer>
