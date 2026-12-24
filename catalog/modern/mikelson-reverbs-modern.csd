<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-reverbs-modern.csd: Clicks in a Matrix of Delays
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)

// Reverbs
// Coded by Hans Mikelson
// May 1999

zakinit 50, 50

// Click
instr 10

  dur:i = p3                  // Duration
  iamp:i = p4                 // Amplitude
  ioutch:i = p5               // Output Channel
  oamp:i = p6

  aamp:a = linseg:a(0, 0.004, iamp, dur * 0.5 - 0.004, 0, dur * 0.5, 0)
  sig:a = rand:a(aamp)        // Noise impulse

  zaw sig, ioutch             // Send to the channel
  outs sig * oamp, sig * oamp

endin

// Audio
instr 11

  dur:i = p3                  // Duration
  amp:i = p4                  // Amplitude
  iinch:i = p5
  ioutch:i = p6               // Output Channel

  sig:a = diskin:a(iinch, 1)  // Read "soundin" file

  zaw sig, ioutch             // Send to the channel
  outs sig, sig

endin

// Reverb
// 6 Delay
instr 50

  dur:i = p3                  // Duration
  amp:i = p4                  // Amplitude
  time:i = p5                 // Decay time in milliseconds
  dens:i = p6                 // Reverb density
  iinch:i = p7                // Input Channel
  ioutch:i = p8               // Output Channel
  ifc:i = p9                  // Filter frequency
  pfco:i = p10                // Pre filter
  isa:i = p11                 // Signal Amplitude
  iq:i = sqrt(0.5)            // Quality factor

  a1:a init 0                 // Initialize the six feedback channels
  a2:a init 0
  a3:a init 0
  a4:a init 0
  a5:a init 0
  a6:a init 0

  itim1:i = rnd(time * 0.75) + time // Generate six random times based
  itim2:i = rnd(time * 0.75) + time // on the input time.
  itim3:i = rnd(time * 0.75) + time
  itim4:i = rnd(time * 0.75) + time
  itim5:i = rnd(time * 0.75) + time
  itim6:i = rnd(time * 0.75) + time

  at1:a = oscil:a(itim1 * 0.05, 0.50, 1, 0.2) // Low frequency oscillators
  at2:a = oscil:a(itim2 * 0.05, 0.56, 1, 0.4) // for the variable delays
  at3:a = oscil:a(itim3 * 0.05, 0.54, 1, 0.6) // are used to prevent "ringing"
  at4:a = oscil:a(itim4 * 0.05, 0.51, 1, 0.7) // If these are set too fast
  at5:a = oscil:a(itim5 * 0.05, 0.53, 1, 0.9) // or too deep there will be
  at6:a = oscil:a(itim6 * 0.05, 0.55, 1) // flanging or pitch shifting.

  atim1:a = itim1 + at1 + 5   // Add some offset to the delays
  atim2:a = itim2 + at2 + 5
  atim3:a = itim3 + at3 + 5
  atim4:a = itim4 + at4 + 5
  atim5:a = itim5 + at5 + 5
  atim6:a = itim6 + at6 + 5

  g11:i = 0.45 * dens         // Feedback matrix
  g12:i = 0.33 * dens         // just some random numbers
  g13:i = -0.31 * dens        // an person could try experimenting
  g14:i = -0.29 * dens        // with these.
  g15:i = 0.25 * dens
  g16:i = -0.23 * dens

  g21:i = -0.32 * dens
  g22:i = -0.35 * dens
  g23:i = 0.36 * dens
  g24:i = 0.26 * dens
  g25:i = -0.23 * dens
  g26:i = 0.24 * dens

  g31:i = 0.31 * dens
  g32:i = 0.35 * dens
  g33:i = 0.37 * dens
  g34:i = -0.32 * dens
  g35:i = -0.30 * dens
  g36:i = -0.29 * dens

  g41:i = -0.33 * dens
  g42:i = -0.32 * dens
  g43:i = -0.35 * dens
  g44:i = 0.37 * dens
  g45:i = 0.33 * dens
  g46:i = 0.31 * dens

  g51:i = -0.33 * dens
  g52:i = 0.32 * dens
  g53:i = -0.35 * dens
  g54:i = 0.37 * dens
  g55:i = -0.33 * dens
  g56:i = 0.31 * dens

  g61:i = 0.33 * dens
  g62:i = -0.32 * dens
  g63:i = 0.35 * dens
  g64:i = -0.37 * dens
  g65:i = 0.33 * dens
  g66:i = -0.31 * dens

  iv1:i = 0.5                 // Level for the high shelf filter
  iv2:i = 0.5                 // .5 means high cut mode
  iv3:i = 0.5
  iv4:i = 0.5
  iv5:i = 0.5
  iv6:i = 0.5

  fc1:i = 5000 * ifc          // Frequency for the high shelf filter
  fc2:i = 5200 * ifc
  fc3:i = 5400 * ifc
  fc4:i = 5300 * ifc
  fc5:i = 4800 * ifc
  fc6:i = 4900 * ifc

  sig1:a = zar(iinch)         // Read the zak channel
  sig:a = butterlp(sig1, pfco) // Pre filter the signal

  // Variable delay matrix with multiple cross feedback, may need to increase max delay time
  aa1:a = vdelay3(sig + g11 * a1 + g12 * a2 + g13 * a3 + g14 * a4 + g15 * a5 + g16 * a6, atim1, 1000)
  aa2:a = vdelay3(sig + g21 * a1 + g22 * a2 + g23 * a3 + g24 * a4 + g25 * a5 + g26 * a6, atim2, 1000)
  aa3:a = vdelay3(sig + g31 * a1 + g32 * a2 + g33 * a3 + g34 * a4 + g35 * a5 + g36 * a6, atim3, 1000)
  aa4:a = vdelay3(sig + g41 * a1 + g42 * a2 + g43 * a3 + g44 * a4 + g45 * a5 + g46 * a6, atim4, 1000)
  aa5:a = vdelay3(sig + g51 * a1 + g52 * a2 + g53 * a3 + g54 * a4 + g55 * a5 + g56 * a6, atim5, 1000)
  aa6:a = vdelay3(sig + g61 * a1 + g62 * a2 + g63 * a3 + g64 * a4 + g65 * a5 + g66 * a6, atim6, 1000)

  // pareq set to high shelf mode
  a1 = pareq(aa1, fc1, iv1, iq, 2)
  a2 = pareq(aa2, fc2, iv2, iq, 2)
  a3 = pareq(aa3, fc3, iv3, iq, 2)
  a4 = pareq(aa4, fc4, iv4, iq, 2)
  a5 = pareq(aa5, fc5, iv5, iq, 2)
  a6 = pareq(aa6, fc6, iv6, iq, 2)

  aout:a = butterhp(sig * isa + (a1 + a2 + a3 + a4 + a5 + a6) * amp, 20) // Block the DC

  zaw aout, ioutch            // Write to the channel

endin

// Reverb
// 4 Delay type
instr 51

  dur:i = p3                  // Duration
  amp:i = p4                  // Amplitude
  time:i = p5                 // Decay time
  dens:i = p6                 // Reverb density
  iinch:i = p7                // Input Channel
  ioutch:i = p8               // Output Channel
  ifc:i = p9                  // Filter frequency
  pfco:i = p10                // Pre filter
  isa:i = p11                 // Signal Amplitude
  iq:i = sqrt(0.5)            // Quality factor

  a1:a init 0
  a2:a init 0
  a3:a init 0
  a4:a init 0

  itim1:i = rnd(time * 0.75) + time
  itim2:i = rnd(time * 0.75) + time
  itim3:i = rnd(time * 0.75) + time
  itim4:i = rnd(time * 0.75) + time

  at1:a = oscil:a(itim1 * 0.05, 0.50, 1, 0.9)
  at2:a = oscil:a(itim2 * 0.05, 0.56, 1, 0.8)
  at3:a = oscil:a(itim3 * 0.05, 0.54, 1, 0.3)
  at4:a = oscil:a(itim4 * 0.05, 0.51, 1, 0.1)

  atim1:a = itim1 + at1 + 20
  atim2:a = itim2 + at2 + 20
  atim3:a = itim3 + at3 + 20
  atim4:a = itim4 + at4 + 20

  g11:i = 0.45 * dens
  g12:i = 0.33 * dens
  g13:i = -0.31 * dens
  g14:i = -0.29 * dens

  g21:i = -0.32 * dens
  g22:i = -0.35 * dens
  g23:i = 0.36 * dens
  g24:i = 0.26 * dens

  g31:i = 0.31 * dens
  g32:i = 0.35 * dens
  g33:i = 0.37 * dens
  g34:i = -0.32 * dens

  g41:i = -0.33 * dens
  g42:i = -0.32 * dens
  g43:i = -0.35 * dens
  g44:i = 0.37 * dens

  iv1:i = 0.5
  iv2:i = 0.5
  iv3:i = 0.5
  iv4:i = 0.5

  fc1:i = 5000 * ifc
  fc2:i = 5200 * ifc
  fc3:i = 5400 * ifc
  fc4:i = 5300 * ifc

  sig1:a = zar(iinch)
  sig:a = butterlp(sig1, pfco)

  aa1:a = vdelay3(sig + g11 * a1 + g12 * a2 + g13 * a3 + g14 * a4, atim1, 1000)
  aa2:a = vdelay3(sig + g21 * a1 + g22 * a2 + g23 * a3 + g24 * a4, atim2, 1000)
  aa3:a = vdelay3(sig + g31 * a1 + g32 * a2 + g33 * a3 + g34 * a4, atim3, 1000)
  aa4:a = vdelay3(sig + g41 * a1 + g42 * a2 + g43 * a3 + g44 * a4, atim4, 1000)

  a1 = pareq(aa1, fc1, iv1, iq, 2)
  a2 = pareq(aa2, fc2, iv2, iq, 2)
  a3 = pareq(aa3, fc3, iv3, iq, 2)
  a4 = pareq(aa4, fc4, iv4, iq, 2)

  aout:a = butterhp(sig * isa + (a1 + a2 + a3 + a4) * amp, 20)

  zaw aout, ioutch

endin

// Reverb
// 3 Delay type
instr 52

  dur:i = p3                  // Duration
  amp:i = p4                  // Amplitude
  time:i = p5                 // Decay time
  dens:i = p6                 // Reverb density
  iinch:i = p7                // Input Channel
  ioutch:i = p8               // Output Channel
  ifc:i = p9                  // Filter frequency
  pfco:i = p10                // Pre filter
  isa:i = p11                 // Signal Amplitude
  iq:i = sqrt(0.5)            // Quality factor

  a1:a init 0
  a2:a init 0
  a3:a init 0

  itim1:i = rnd(time * 0.75) + time
  itim2:i = rnd(time * 0.75) + time
  itim3:i = rnd(time * 0.75) + time

  at1:a = oscil:a(itim1 * 0.05, 0.30, 1, 0.1)
  at2:a = oscil:a(itim2 * 0.05, 0.36, 1, 0.8)
  at3:a = oscil:a(itim3 * 0.05, 0.34, 1, 0.2)

  atim1:a = itim1 + at1 + 20
  atim2:a = itim2 + at2 + 20
  atim3:a = itim3 + at3 + 20

  g11:i = 0.45 * dens
  g12:i = 0.33 * dens
  g13:i = -0.31 * dens

  g21:i = -0.32 * dens
  g22:i = -0.35 * dens
  g23:i = 0.36 * dens

  g31:i = 0.31 * dens
  g32:i = 0.35 * dens
  g33:i = 0.37 * dens

  iv1:i = 0.5
  iv2:i = 0.5
  iv3:i = 0.5

  fc1:i = 5000 * ifc
  fc2:i = 5200 * ifc
  fc3:i = 5400 * ifc

  sig1:a = zar(iinch)
  sig:a = butterlp(sig1, pfco)

  aa1:a = vdelay3(sig + g11 * a1 + g12 * a2 + g13 * a3, atim1, 1000)
  aa2:a = vdelay3(sig + g21 * a1 + g22 * a2 + g23 * a3, atim2, 1000)
  aa3:a = vdelay3(sig + g31 * a1 + g32 * a2 + g33 * a3, atim3, 1000)

  a1 = pareq(aa1, fc1, iv1, iq, 2)
  a2 = pareq(aa2, fc2, iv2, iq, 2)
  a3 = pareq(aa3, fc3, iv3, iq, 2)

  aout:a = butterhp(sig * isa + (a1 + a2 + a3) * amp, 20)

  zaw aout, ioutch

endin

// Reverb
// 2 Delay type
instr 53

  dur:i = p3                  // Duration
  amp:i = p4                  // Amplitude
  time:i = p5                 // Decay time
  dens:i = p6                 // Reverb density
  iinch:i = p7                // Input Channel
  ioutch:i = p8               // Output Channel
  ifc:i = p9                  // Filter frequency
  pfco:i = p10                // Pre filter
  isa:i = p11                 // Signal Amplitude
  iq:i = sqrt(0.5)            // Quality factor

  a1:a init 0
  a2:a init 0

  itim1:i = rnd(time * 0.75) + time
  itim2:i = rnd(time * 0.75) + time

  at1:a = oscil:a(itim1 * 0.05, 0.20, 1, 0.1)
  at2:a = oscil:a(itim2 * 0.05, 0.26, 1, 0.7)

  atim1:a = itim1 + at1 + 20
  atim2:a = itim2 + at2 + 20

  g11:i = 0.45 * dens
  g12:i = -0.33 * dens

  g21:i = -0.32 * dens
  g22:i = 0.35 * dens

  iv1:i = 0.5
  iv2:i = 0.5

  fc1:i = 5000 * ifc
  fc2:i = 5200 * ifc

  sig1:a = zar(iinch)
  sig:a = butterlp(sig1, pfco)

  aa1:a = vdelay3(sig + g11 * a1 + g12 * a2, atim1, 1000)
  aa2:a = vdelay3(sig + g21 * a1 + g22 * a2, atim2, 1000)

  a1 = pareq(aa1, fc1, iv1, iq, 2)
  a2 = pareq(aa2, fc2, iv2, iq, 2)

  aout:a = butterhp(sig * isa + (a1 + a2) * amp, 20)

  zaw aout, ioutch

endin

// Mixer
instr 90

  nch1:i = p4                 // Input 1
  nch2:i = p5                 // Input 2
  amp:i = p6

  sigl:a = zar(nch1)
  sigr:a = zar(nch2)

  outs sigl * amp, sigr * amp

endin

instr 99
  zacl 0, 49
endin
</CsInstruments>
<CsScore>
// REVERB
// CODED BY HANS MIKELSON
// JULY 6, 1999

// a0 0 1
// SMALL DEAD ROOM
//   STA DUR  AMP  OUTCH OUTAMP
i 10 0   .005 .778 1     1

//   STA DUR AMP TIME DENS INCH OUTCH FC  PREFCO SIGAMP
i 50 0   1   .4  10   .41  1    2     .62 2000   0
i 50 0   1   .4  11   .42  1    3     .63 2000   0

//   STA DUR INCH1 INCH2 AMP
i 90 0   1   2     3     4
s

// a0 0 1
// MEDIUM DEAD ROOM
//   STA DUR  AMP  OUTCH OUTAMP
i 10 0   .005 .778 1     1

//   STA DUR AMP TIME DENS INCH OUTCH FC  PREFCO SIGAMP
i 50 0   1   .7  12   .41  1    2     .32 4000   0
i 50 0   1   .4  33   .55  2    3     .53 2000   1
i 50 0   1   .4  31   .54  2    4     .53 2000   1

//   STA DUR INCH1 INCH2 AMP
i 90 0   1   3     4     4
s

// a0 0 1
// LARGE DEAD ROOM
//   STA DUR  AMP  OUTCH OUTAMP
i 10 0   .005 .778 1     1

//   STA DUR AMP TIME DENS INCH OUTCH FC  PREFCO SIGAMP
i 50 0   1   .3  12   .41  1    2     .82 6000   0
i 50 0   1   .5  33   .35  2    3     .43 5000   1
i 50 0   1   .8  53   .65  3    4     .23 2000   1
i 50 0   1   .8  51   .64  3    5     .23 2000   1

//   STA DUR INCH1 INCH2 AMP
i 90 0   1   4     5     4
s

// a0 0 1
// SMALL LIVE ROOM
//   STA DUR  AMP  OUTCH OUTAMP
i 10 0   .005 .778 1     1

//   STA DUR AMP TIME DENS INCH OUTCH FC  PREFCO SIGAMP
i 50 0   1   .4  9.5  .81  1    2     1.1 15000  0
i 50 0   1   .4  9.7  .85  2    3     1.2 15000  1

//   STA DUR INCH1 INCH2 AMP
i 90 0   1   2     3     2
s

// a0 0 1
// MEDIUM LIVE ROOM
//   STA DUR  AMP  OUTCH OUTAMP
i 10 0   .005 .778 1     1

//   STA DUR AMP TIME DENS INCH OUTCH FC  PREFCO SIGAMP
i 50 0   1   .4  12   .81  1    2     .92 15000  0
i 50 0   1   .4  33   .85  2    3     .93 8000   1
i 50 0   1   .4  31   .84  2    4     .93 8000   1

//   STA DUR INCH1 INCH2 AMP
i 90 0   1   2     2     1.5
i 90 0   1   3     4     2.0
s

// a0 0 1
// LARGE LIVE ROOM
//   STA DUR  AMP  OUTCH OUTAMP
i 10 0   .005 .778 1     1

//   STA DUR AMP TIME DENS INCH OUTCH FC  PREFCO SIGAMP
i 50 0   1   .4  12   .51  1    2     .92 15000  0
i 50 0   1   .5  33   .75  2    3     .83 10000  1
i 50 0   1   .7  53   .85  3    4     .63 5000   1
i 50 0   1   .7  51   .84  3    5     .63 5000   1

//   STA DUR INCH1 INCH2 AMP
i 90 0   1   3     3     2
i 90 0   1   4     5     2
s

// a0 0 2
// SMALL BRIGHT HALL REVERB
//   STA DUR  AMP  OUTCH OUTAMP
i 10 0   .005 .778 1     1

//   STA DUR AMP TIME DENS INCH OUTCH FC PREFCO SIGAMP
i 50 0   2   .5  8    .61  1    2     .8 17000  0
i 50 0   2   .6  25   .72  2    3     .8 10000  1
i 50 0   2   .7  40   .82  3    4     .7 8000   1
i 51 0   2   .8  83   1.0  4    5     .6 4000   1
i 51 0   2   .8  87   1.0  4    6     .6 4000   1

//   STA DUR INCH1 INCH2 AMP
i 90 0   2   2     2     1.0
i 90 0   2   3     3     1.5
i 90 0   2   5     6     1.0
s

// a0 0 2
// SMALL DARK HALL REVERB
//   STA DUR  AMP  OUTCH OUTAMP
i 10 0   .005 .778 1     1

//   STA DUR AMP TIME DENS INCH OUTCH FC PREFCO SIGAMP
i 50 0   2   .5  8    .71  1    2     .8 15000  0
i 50 0   2   .6  25   .82  2    3     .6 8000   1
i 50 0   2   .7  40   .92  3    4     .4 6000   1
i 51 0   2   .8  83   1.0  4    5     .3 3000   1
i 51 0   2   .8  87   1.0  4    6     .3 3000   1

//   STA DUR INCH1 INCH2 AMP
i 90 0   2   2     2     1.0
i 90 0   2   3     3     1.2
i 90 0   2   5     6     1.8
s

// a0 0 2
// SMALL HALL REVERB DARKER STILL
//   STA DUR  AMP  OUTCH OUTAMP
i 10 0   .005 .778 1     1

//   STA DUR AMP TIME DENS INCH OUTCH FC PREFCO SIGAMP
i 50 0   2   .5  8    .51  1    2     .6 12000  0
i 50 0   2   .6  25   .62  2    3     .4 8000   1
i 50 0   2   .7  40   .82  3    4     .3 3000   1
i 51 0   2   .8  83   1.0  4    5     .2 2000   1
i 51 0   2   .8  87   1.0  4    6     .2 2000   1

//   STA DUR INCH1 INCH2 AMP
i 90 0   2   2     2     0.5
i 90 0   2   3     3     1.0
i 90 0   2   5     6     2.5
s

// a0 0 3
// LARGE HALL REVERB
//   STA DUR  AMP  OUTCH OUTAMP
i 10 0   .005 .778 1     1

//   STA DUR AMP TIME DENS INCH OUTCH FC PREFCO SIGAMP
i 50 0   3   .5  8    .61  1    2     .9 17000  0
i 50 0   3   .7  25   .72  2    3     .8 10000  1
i 50 0   3   .8  60   .82  3    4     .7 8000   1
i 51 0   3   1   133  1.0  4    5     .6 4000   1
i 51 0   3   1   137  1.0  4    6     .6 4000   1

//   STA DUR INCH1 INCH2 AMP
i 90 0   3   3     3     1
i 90 0   3   4     4     1.5
i 90 0   3   5     6     1
s

// a0 0 6
// LARGE TUNNEL REVERB
//   STA DUR  AMP  OUTCH OUTAMP
i 10 0   .005 .778 1     1

//   STA DUR AMP TIME DENS INCH OUTCH FC  PREFCO SIGAMP
i 50 0   6   .1  8.5  .71  1    2     1.2 8000   0
i 50 0   6   .4  25   .82  2    3     .83 6000   1
i 50 0   6   .7  80   .98  3    4     .73 3000   1
i 51 0   6   .8  153  1.2  4    5     .52 1000   1
i 51 0   6   .8  157  1.2  4    6     .52 1000   1

//   STA DUR INCH1 INCH2 AMP
i 90 0   6   3     3     8
i 90 0   6   4     4     8.5
i 90 0   6   5     6     8
</CsScore>
</CsoundSynthesizer>
