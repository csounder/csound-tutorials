<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-analog-rezzy-modern.csd: Analog Rezzy Synth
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
// Name: analogfilt1
// Description: Analog Rezzy Synth featuring 'moogvcf' opcode
// Channels: 2
// instrs: 2
// Type:Synthesis
// Instrument: Synth
// Method: subtractive
// Opcodes: vco, moogvcf
// Samples: no
// Files: no
// MIDI: no
// AudioIn: no
// GUI: no
// Rating: 6
// Other: freq, amp and bandwith are set with tables
// </Header>

// Analog sounding filters
// coded by Hans Mikelson May 2000

// Analog sounding filter?
instr 10

  dur:i = p3          // Duration
  amp:i = p4          // Amplitude
  fqc:i = cpspch(p5)  // Pitch
  panl:i = sqrt(p6)   // Pan left
  panr:i = sqrt(1 - p6) // Pan right
  iq:i = p7           // Q
  iq2:i = 1.25 - p7   // BW
  fco:i = p8          // Cut-off frequency
  otf:i = p9          // Overtone frequency table
  ota:i = p10         // Overtone amplitude table
  otbw:i = p11        // Overtone bandwidth table
  wave:i = p12        // Waveform

  dclk:k = linseg:k(0, 0.002, 1, dur - 0.004, 1, 0.002, 0)
  fcoe:k = linseg:k(0.5, 0.1 * dur, 1, 0.2 * dur, 0.7, 0.6 * dur, 0.6, 0.1 * dur, 0.5)

  sqr:a = vco(1, fqc, wave, 1, 1, 1)

  otf1:i = table:i(0, otf)
  otf2:i = table:i(1, otf)
  otf3:i = table:i(2, otf)
  otf4:i = table:i(3, otf)

  ota1:i = table:i(0, ota)
  ota2:i = table:i(1, ota)
  ota3:i = table:i(2, ota)
  ota4:i = table:i(3, ota)

  otb1:i = table:i(0, otbw)
  otb2:i = table:i(1, otbw)
  otb3:i = table:i(2, otbw)
  otb4:i = table:i(3, otbw)

  fco1:k = fco * fcoe * otf1
  fco2:k = fco * fcoe * otf2
  fco3:k = fco * fcoe * otf3
  fco4:k = fco * fcoe * otf4

  flt1:a = moogvcf(sqr, fco1, iq)

  if (fco2 > sr / 2) kgoto next3
  flt2:a = butbp(sqr, fco2, fco2 * iq2 * otb2)
  outl:a = flt1 * ota1 + flt2 * ota2

  if (fco3 > sr / 2) kgoto next3
  flt3:a = butbp(sqr, fco3, fco3 * iq2 * otb3)
  outl = outl + flt3 * ota3

  if (fco4 > sr / 2) kgoto next3
  flt4:a = butbp(sqr, fco4, fco4 * iq2 * otb4)
  outl = outl + flt4 * ota4

next3:

  outl = outl * dclk * amp
  outr:a = outl
  outs (outl * panl) / 32768, (outr * panr) / 32768

endin

// Analog sounding filter?
instr 11

  dur:i = p3          // Duration
  amp:i = p4          // Amplitude
  fqc:i = cpspch(p5)  // Pitch
  panl:i = sqrt(p6)   // Pan left
  panr:i = sqrt(1 - p6) // Pan right
  iq:i = p7           // Q
  iq2:i = 1.25 - p7   // BW
  fco:i = p8          // Cut-off frequency
  otf:i = p9          // Overtone frequency table
  ota:i = p10         // Overtone amplitude table
  otbw:i = p11        // Overtone bandwidth table
  wave:i = p12        // Waveform

  dclk:k = linseg:k(0, 0.002, 1, dur - 0.004, 1, 0.002, 0)
  fcoe:k = linseg:k(0.5, 0.1 * dur, 1, 0.2 * dur, 0.7, 0.6 * dur, 0.6, 0.1 * dur, 0.5)

  otf1:i = table:i(0, otf)
  otf2:i = table:i(1, otf)
  otf3:i = table:i(2, otf)
  otf4:i = table:i(3, otf)

  ota1:i = table:i(0, ota)
  ota2:i = table:i(1, ota)
  ota3:i = table:i(2, ota)
  ota4:i = table:i(3, ota)

  otb1:i = table:i(0, otbw)
  otb2:i = table:i(1, otbw)
  otb3:i = table:i(2, otbw)
  otb4:i = table:i(3, otbw)

  fco1:k = fco * fcoe * otf1
  fco2:k = fco * fcoe * otf2
  fco3:k = fco * fcoe * otf3
  fco4:k = fco * fcoe * otf4

  sqr:a = vco(1, fqc, wave, 1, 1, 1)
  flt1:a = moogvcf(sqr, fco1, iq)

  if (fco2 > sr / 2) kgoto next3
  flt2:a = butbp(sqr / iq2 / 3, fco2, fco2^iq2 * otb2)
  outl:a = flt1 * ota1 + flt2 * ota2

  if (fco3 > sr / 2) kgoto next3
  flt3:a = butbp(sqr / iq2 / 3, fco3, fco3^iq2 * otb3)
  outl = outl + flt3 * ota3

  if (fco4 > sr / 2) kgoto next3
  flt4:a = butbp(sqr / iq2 / 3, fco4, fco4^iq2 * otb4)
  outl = outl + flt4 * ota4

next3:

  outl = outl * dclk * amp
  outr:a = outl
  outs (outl * panl) / 32768, (outr * panr) / 32768

endin
</CsInstruments>
<CsScore>
f 10 0 4 -2 1 2 3 4
f 11 0 4 -2 1 1 1 1
f 12 0 4 -2 1 1 1 1

//   Sta Dur Amp   Pitch Pan Q   Fco  OTF OTA OTBW Wave
i 11 0   .2  30000 7.00  .5  .85 1000 10  11  12   1
i 11 +   .   .     7.00  .5  .85 2000 .   .   .    .
i 11 .   .   .     7.00  .5  .85 3000 .   .   .    .
i 11 .   .   .     7.00  .5  .85 4000 .   .   .    .
i 11 .   .   .     7.00  .5  .85 5000 .   .   .    .
i 11 .   .   .     7.00  .5  .85 6000 .   .   .    .
s

i 11 0 .2 30000 7.00 .5 .80 2000 10 11 12 1
i 11 + .  .     7.00 .5 <   2000 .  .  .  .
i 11 . .  .     7.07 .5 <   2000 .  .  .  .
i 11 . .  .     7.00 .5 <   2000 .  .  .  .
i 11 . .  .     7.00 .5 <   2000 .  .  .  .
i 11 . 1  .     7.05 .5 1.2 2000 .  .  .  .
s

f 10 0 4 -2 1 2 3 4  // Frequency
f 11 0 4 -2 1 1 1 1  // Amplitude
f 12 0 4 -2 8 16 32 64  // Bandwidth

//   Sta Dur Amp   Pitch Pan Q   Fco  OTF OTA OTBW Wave
i 11 0   .2  30000 7.00  .5  .85 1000 10  11  12   1
i 11 +   .   .     7.00  .5  .85 2000 .   .   .    .
i 11 .   .   .     7.00  .5  .85 3000 .   .   .    .
i 11 .   .   .     7.00  .5  .85 4000 .   .   .    .
i 11 .   .   .     7.00  .5  .85 5000 .   .   .    .
i 11 .   .   .     7.00  .5  .85 6000 .   .   .    .
s

i 11 0 .2 30000 7.00 .5 .80 2000 10 11 12 1
i 11 + .  .     7.00 .5 <   2000 .  .  .  .
i 11 . .  .     7.07 .5 <   2000 .  .  .  .
i 11 . .  .     7.00 .5 <   2000 .  .  .  .
i 11 . .  .     7.00 .5 <   2000 .  .  .  .
i 11 . 1  .     7.05 .5 1.2 2000 .  .  .  .

s

f 10 0 4 -2 1 .5 1.5 6  // Frequency
f 11 0 4 -2 1 1 1 1  // Amplitude
f 12 0 4 -2 8 16 32 64  // Bandwidth

//   Sta Dur Amp   Pitch Pan Q   Fco  OTF OTA OTBW Wave
i 11 0   .2  20000 7.00  .5  .85 1000 10  11  12   2
i 11 +   .   .     7.00  .5  .85 2000 .   .   .    .
i 11 .   .   .     7.00  .5  .85 3000 .   .   .    .
i 11 .   .   .     7.00  .5  .85 4000 .   .   .    .
i 11 .   .   .     7.00  .5  .85 5000 .   .   .    .
i 11 .   .   .     7.00  .5  .85 6000 .   .   .    .
s

i 11 0 .2 20000 7.00 .5 .80 2000 10 11 12 2
i 11 + .  .     7.00 .5 <   2000 .  .  .  .
i 11 . .  .     7.07 .5 <   2000 .  .  .  .
i 11 . .  .     7.00 .5 <   2000 .  .  .  .
i 11 . .  .     7.00 .5 <   2000 .  .  .  .
i 11 . 1  .     7.05 .5 1.2 2000 .  .  .  .
s

f 10 0 4 -2 1 2 3 4  // Frequency
f 11 0 4 -5 1 4 10  // Amplitude
f 12 0 4 -5 1 4 200  // Bandwidth

//   Sta Dur Amp   Pitch Pan Q   Fco  OTF OTA OTBW Wave
i 11 0   .2  10000 7.00  .5  .85 1000 10  11  12   2
i 11 +   .   .     7.00  .5  .85 2000 .   .   .    .
i 11 .   .   .     7.00  .5  .85 3000 .   .   .    .
i 11 .   .   .     7.00  .5  .85 4000 .   .   .    .
i 11 .   .   .     7.00  .5  .85 5000 .   .   .    .
i 11 .   .   .     7.00  .5  .85 6000 .   .   .    .
s

i 11 0 .2 10000 7.00 .5 .80 2000 10 11 12 1
i 11 + .  .     7.00 .5 <   2000 .  .  .  .
i 11 . .  .     7.07 .5 <   2000 .  .  .  .
i 11 . .  .     7.00 .5 <   2000 .  .  .  .
i 11 . .  .     7.00 .5 <   2000 .  .  .  .
i 11 . 1  .     7.05 .5 1.2 2000 .  .  .  .

s
f 10 0 4 -2 1 2 3 4
f 11 0 4 -2 1 1 1 1
f 12 0 4 -2 1 1 1 1

//   Sta Dur Amp   Pitch Pan Q   Fco  OTF OTA OTBW Wave
i 10 0   .2  30000 7.00  .5  .85 1000 10  11  12   1
i 10 +   .   .     7.00  .5  .85 2000 .   .   .    .
i 10 .   .   .     7.00  .5  .85 3000 .   .   .    .
i 10 .   .   .     7.00  .5  .85 4000 .   .   .    .
i 10 .   .   .     7.00  .5  .85 5000 .   .   .    .
i 10 .   .   .     7.00  .5  .85 6000 .   .   .    .
s

i 10 0 .2 30000 7.00 .5 .80 2000 10 11 12 2
i 10 + .  .     7.00 .5 <   2000 .  .  .  .
i 10 . .  .     7.07 .5 <   2000 .  .  .  .
i 10 . .  .     7.00 .5 <   2000 .  .  .  .
i 10 . .  .     7.00 .5 <   2000 .  .  .  .
i 10 . 1  .     7.05 .5 1.2 2000 .  .  .  .
</CsScore>
</CsoundSynthesizer>
