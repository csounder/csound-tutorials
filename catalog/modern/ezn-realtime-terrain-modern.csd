<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ezn-realtime-terrain-modern.csd: Wave Terrain for a Keyboard
// Hans Mikelson. From The Csound Catalog: The Csound Ezine. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 128, -5, 100, 128, 5000)  // Fco
Tab3@global:i = ftgen(3, 0, 128, -7, 10000, 128, 30000)  // Amp
Tab19@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)

// Real Time Midi Controlled Csound
// by Hans Mikelson  March 1999
// Tested with Maldonado's Csound on a 300 MHz Pentium
// I use the following one line batch file csm.bat:
// csound -+K2 -+q -b128 -+p4 -+O %1.orc %1.sco
// Called as follows for rterrain.orc & rterrain.sco:
// csm anmod

// Terrain instrument
instr 1

  vel:i = p5                                // Velocity
  iamp:i = tablei:i(vel, 3)                 // Convert to amplitude
  fqc1:i = cpsmidinn(p4)                    // Get the note in cps
  fqc:i = fqc1 * 0.25                       // Lower it 2 octaves
  petl:i = 1.30                             // Number of petals on
  petr:i = 1.32                             // the rose curve

  // Amp   Rise, Dec, AtDec
  kamp:k = linenr:k(iamp, 0.05, 0.05, 0.05) // Declick envelope

  // Low pass filter frequency
  fce:k = mxadsr:k(0.02, 0.1, 0.5, 0.2)     // Accent envelope
  fco:k = (0.2 + fce) * vel * 0.05          // Add an offset and scale

  rosl:a = oscil:a(fco, petl * fqc, 1)      // Rose Curve
  axl:a = oscil:a(rosl, fqc, 1)             // Convert from polar to
  ayl:a = oscil:a(rosl, fqc, 1, 0.25)       // rectangular coordinates

  azl:a = sin(sqrt(axl * axl + ayl * ayl))  // Compute a bumpy 3D surface
  outl:a = azl * azl - 0.5                  // Remove some DC offset

  rosr:a = oscil:a(fco, petr * fqc, 1)      // Rose Curve
  axr:a = oscil:a(rosr, fqc, 1)             // Convert from polar to
  ayr:a = oscil:a(rosr, fqc, 1, 0.25)       // rectangular coordinates

  azr:a = sin(sqrt(axr * axr + ayr * ayr))  // Compute a bumpy 3D surface
  outr:a = azr * azr - 0.5                  // Remove some DC offset

  outs (outl * kamp) / 66873, (outr * kamp) / 66873 // Output

endin
</CsInstruments>
<CsScore>
// Real Time Midi Controlled Csound
// Tested with Maldonado's Csound

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
