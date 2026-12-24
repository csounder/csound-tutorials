<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ezn-realtime-analog-modern.csd: Analog Synth from 1999
// Hans Mikelson. From The Csound Catalog: The Csound Ezine. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 128, -5, 100, 128, 5000)  // Fco
Tab3@global:i = ftgen(3, 0, 128, -7, 10000, 128, 30000)  // Amp

// Real Time Midi Controlled Csound
// by Hans Mikelson  March 1999
// Tested with Maldonado's Csound on a 300 MHz Pentium
// I use the following one line batch file csm.bat:
// csound -+K -+q -b128 -+p4 -+O %1.orc %1.sco
// Called as follows for anmod.orc & anmod.sco:
// csm anmod
gfqc@global:i = 440

// Simple analog saw
instr 1

  vel:i = p5                                         // Velocity
  iamp:i = tablei:i(vel, 3)                          // Convert to amplitude
  fqc:i = cpsmidinn(p4)                              // Get the note in cps

  // Amp   Rise, Dec, AtDec
  kamp:k = linenr:k(iamp, 0.05, 0.05, 0.05)          // Declick envelope

  // Low pass filter frequency
  fce:k = expseg:k(0.2, 0.1, 1, 0.2, 0.8, 0.1, 0.8)  // Fco envelope
  fcs:k = midictrl:k(50, 10)                         // Fco controller
  fco:k = tablei:k(fce * fcs, 2)                     // Change scaling form 0-127 to 20-20000

  // Low pass filter resonance
  rzs:k = midictrl:k(56, 20)                         // Q controller
  rez:k = rzs * 0.01                                 // Adjust 0-127 to 0-1.27

  // Amp Fqc   Wave PW   Sine Delay
  sig:a = vco(1, fqc, 1, 1, 1, 0.1)                  // Oscillator 1
  aout:a = moogvcf(sig, fco, rez)                    // Filter 1

  outs (aout * kamp) / 91022, (aout * kamp) / 91022  // Output

endin

// Chorus sweep saw pad
instr 2

  wave:i = 1                                         // Sine
  vel:i = p5                                         // Velocity
  iamp:i = tablei:i(vel, 3)                          // Convert to Amp
  fqc:i = cpsmidinn(p4)                              // Get the note in cps
  rtfq:i = sqrt(fqc)                                 // sqrt(frequency)
  ofqc:i = 1 / fqc                                   // 1/frequency
  fqcl:i = fqc * 0.998                               // Stereo detuning for left oscillator
  fqcr:i = fqc * 1.002                               // Stereo detuning for right oscillator

  // Amp   Rise, Dec, AtDec
  kamp:k = linenr:k(iamp, 0.2, 0.2, 0.2)             // Declick envelope

  lfo2:k = oscil:k(0.2, 0.5, 1)                      // Low frequency sweep
  fce:k = expseg:k(0.2, 0.1, 1, 0.2, 0.8, 0.1, 0.8)  // Fco envelope
  fcs:k = midictrl:k(50, 10)                         // Fco controller
  fc2:k = tablei:k(fce * fcs * (1 + lfo2), 2)        // Change scaling form 0-127 to 20-20000
  fc3:k = fce * fc2 * rtfq                           // Sweep frequency and avoid stepping
  fc4:k = (fc3 <= 10000) ? fc3 : 10000
  fco:k = port(fc4, 0.01)

  rzs:k = midictrl:k(56)                             // Q controller
  rezm:k = rzs * 0.01                                // Adjust 0-127 to 0-1.27

  kmw:k = midictrl:k(1)                              // Modwheel
  lfo1:k = oscil:k(kmw * 0.0001, 6, 1)
  vbr:k = 1 + lfo1

  sig2:a = vco(1, fqcl * vbr * 1.01, 1, 1, 1, ofqc)  // Oscillator 1

  // Amp Fqc              Wave  PW   Sine Delay
  sigl:a = vco(1, fqcl * vbr, 1, 1, 1, ofqc)         // Oscillator 1
  outl:a = moogvcf(sigl + sig2, fco, rezm)           // Filter 1

  sigr:a = vco(1, fqcr * vbr, 1, 1, 1, ofqc)         // Oscillator 2
  outr:a = moogvcf(sigr - sig2, fco, rezm)           // Filter 2

  outs (outl * kamp) / 91022, (outr * kamp) / 91022  // Output

endin

// Pulse width modulation with portamento
instr 3

  wave:i = 1                                         // Sine
  iamp:i = p5                                        // Velocity
  iamp = iamp * 200 + 10000                          // Convert to Amp
  fqco:i = gfqc
  ifqc:i = cpsmidinn(p4)                             // Get the note in cps
  gfqc = ifqc
  dfqc:i = abs(fqco - ifqc)
  kfqc:k = linseg:k(fqco, 0.001 * dfqc + 0.01, ifqc, 0.1, ifqc) // Linear pitch portamento

  rtfq:k = sqrt(kfqc)                                // sqrt(frequency)
  ofqc:k = 1 / kfqc                                  // 1/frequency
  fqcl:k = kfqc * 0.999                              // Stereo detuning for left oscillator
  fqcr:k = kfqc * 1.001                              // Stereo detuning for right oscillator

  // Amp   Rise, Dec, AtDec
  kamp:k = linenr:k(iamp, 0.05, 0.05, 0.05)          // Declick envelope
  fce:k = expseg:k(0.2, 0.1, 1, 0.2, 0.8, 0.1, 0.8)  // Fco envelope
  fcs:k = midictrl:k(50, 10)                         // Fco controller
  fc2:k = exp(fcs * 0.05)                            // Exponential controller
  rzs:k = midictrl:k(56, 20)                         // Q controller
  rezm:k = rzs * 0.01                                // Adjust 0-127 to 0-1.27

  fco:k = port(fce * fc2 * rtfq, 0.01)               // Sweep frequency and avoid stepping

  lfo1:k = oscil:k(0.4, kfqc * 0.005, 1)
  kpw:k = 1 + lfo1

  // Amp Fqc    Wave PW   Sine Delay
  sigl:a = vco(1, fqcl, 2, kpw, 1, 0.1)              // Oscillator 1
  outl:a = moogvcf(sigl, fco, rezm)                  // Filter 1

  sigr:a = vco(1, fqcr, 2, kpw, 1, 0.1)              // Oscillator 2
  outr:a = moogvcf(sigr, fco, rezm)                  // Filter 2

  outs (outl * kamp) / 91022, (outr * kamp) / 91022  // Output

endin

// Simple analog square with rezzy
instr 4

  vel:i = p5                                         // Velocity
  iamp:i = tablei:i(vel, 3)                          // Convert to amplitude
  fqc:i = cpsmidinn(p4)                              // Get the note in cps

  // Amp   Rise, Dec, AtDec
  kamp:k = linenr:k(iamp, 0.05, 0.05, 0.05)          // Declick envelope

  // Low pass filter frequency
  fce:k = expseg:k(0.2, 0.1, 1, 0.2, 0.8, 0.1, 0.8)  // Fco envelope
  fcs:k = midictrl:k(50, 10)                         // Fco controller
  fco:k = tablei:k(fce * fcs, 2)                     // Change scaling form 0-127 to 20-20000

  // Low pass filter resonance
  rez:k = midictrl:k(56)                             // Q controller

  // Mod wheel vibrato
  kmw:k = midictrl:k(1)                              // Modwheel
  lfo1:k = oscil:k(kmw * 0.0002, 6, 1)
  vbr:k = 1 + lfo1

  // Amp   Fqc        Wave PW   Sine Delay
  sig:a = vco(1, fqc * vbr, 2, 1, 1, 0.1)            // Oscillator 1
  aout:a = rezzy(sig, fco, rez)                      // Filter 1

  outs (aout * kamp) / 91022, (aout * kamp) / 91022  // Output

endin

// Simple analog saw
instr 5

  // Get note velocity and pitch
  vel:i = p5                                         // Velocity
  iamp:i = tablei:i(vel, 3)                          // Convert to amplitude
  fqc:i = cpsmidinn(p4)                              // Get the note in cps

  // Amp   Rise, Dec, AtDec
  kamp:k = linenr:k(iamp, 0.05, 0.05, 0.05)          // Declick envelope

  // Low pass filter frequency
  fce:k = expseg:k(0.2, 0.1, 1, 0.2, 0.8, 0.1, 0.8)  // Fco envelope
  fcs:k = midictrl:k(50, 10)                         // Fco controller
  fco:k = tablei:k(fce * fcs, 2)                     // Change scaling form 0-127 to 20-20000

  // Low pass filter resonance
  rez:k = midictrl:k(56)                             // Q controller

  // Mod wheel vibrato
  kmw:k = midictrl:k(1)                              // Modwheel
  lfo1:k = oscil:k(kmw * 0.0002, 6, 1)
  vbr:k = 1 + lfo1

  // Amp   Fqc        Wave PW   Sine Delay
  sig:a = vco(1, fqc * vbr, 1, 1, 1, 0.1)            // Oscillator 1
  aout:a = rezzy(sig, fco, rez, 1)                   // Filter 1

  outs (aout * kamp) / 91022, (aout * kamp) / 91022  // Output

endin

// Simple analog saw with pareq
instr 6

  // Get note velocity and pitch
  vel:i = p5                                         // Velocity
  iamp:i = tablei:i(vel, 3)                          // Convert to amplitude
  fqc:i = cpsmidinn(p4)                              // Get the note in cps

  // Amp   Rise, Dec, AtDec
  kamp:k = linenr:k(iamp, 0.05, 0.05, 0.05)          // Declick envelope

  // Low pass filter frequency
  fce:k = expseg:k(0.2, 0.1, 1, 0.2, 0.8, 0.1, 0.8)  // Fco envelope
  fcs:k = midictrl:k(50, 10)                         // Fco controller
  fco:k = tablei:k(fce * fcs, 2)                     // Change scaling form 0-127 to 20-20000

  // Low pass filter resonance
  rzs:k = midictrl:k(56)                             // Q controller
  rez:k = rzs * 0.1

  // Mod wheel vibrato
  kmw:k = midictrl:k(1)                              // Modwheel
  lfo1:k = oscil:k(kmw * 0.0002, 6, 1)
  vbr:k = 1 + lfo1

  // Amp   Fqc        Wave PW   Sine Delay
  sig:a = vco(1, fqc * vbr, 1, 1, 1, 0.1)            // Oscillator 1
  aout:a = pareq(sig, fco, 0.01, rez, 2)             // High shelf

  outs (aout * kamp * 0.5) / 91022, (aout * kamp * 0.5) / 91022 // Output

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

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 8.8  0.66 48 100
i 2 9.4  0.66 55 80
i 2 10   0.66 60 90
i 2 10.6 0.66 63 85
i 2 11.2 0.66 67 95
i 2 11.8 0.66 72 110
i 2 12.4 0.66 70 90
i 2 13   1.32 67 80
i 2 14.2 3    48 85
i 2 14.2 3    60 85
i 2 14.2 3    63 85
i 2 14.2 3    67 85

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 17.6 0.66 48 100
i 3 18.2 0.66 55 80
i 3 18.8 0.66 60 90
i 3 19.4 0.66 63 85
i 3 20   0.66 67 95
i 3 20.6 0.66 72 110
i 3 21.2 0.66 70 90
i 3 21.8 1.32 67 80
i 3 23   3    48 85
i 3 23   3    60 85
i 3 23   3    63 85
i 3 23   3    67 85

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 4 26.4 0.66 48 100
i 4 27   0.66 55 80
i 4 27.6 0.66 60 90
i 4 28.2 0.66 63 85
i 4 28.8 0.66 67 95
i 4 29.4 0.66 72 110
i 4 30   0.66 70 90
i 4 30.6 1.32 67 80
i 4 31.8 3    48 85
i 4 31.8 3    60 85
i 4 31.8 3    63 85
i 4 31.8 3    67 85
</CsScore>
</CsoundSynthesizer>
