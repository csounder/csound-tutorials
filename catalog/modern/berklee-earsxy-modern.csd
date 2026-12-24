<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-earsxy-modern.csd: A Sound on a Straight Line
// Robert Walen. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 7, 0, 4096, 1)
Tab2@global:i = ftgen(2, 0, 4096, 7, 1, 3000, 0, 1096, 0)
Tab3@global:i = ftgen(3, 0, 4096, 10, 1)
Tab4@global:i = ftgen(4, 0, 1025, 8, 0.930000, 22, 0.670000, 56, 0.370000, 165, 0.110000, 195, 0.050000, 225, 0.000000, 361, 0.000000)

// p1   p2   p3    p4   p5   p6   p7   p8   p9  p10
// inst st.   time  dB  pch  X0   Y0   X1   Y1  #notes/second

instr 1

  // set constants for use of instruments

  ic:i = 344                    // speed of sound 344 meters/second
  leftear:i = -0.11             // point on x axis of left ear in meters
  rightear:i = 0.11             // point on x axis of right ear in meters
  yaxispoint:i = 0              // line on y axis which both ears lie
  freq:i = cpspch(p5)           // convert from PCH notation to hertz
  iamp:i = ampdbfs(p4)          // convert from db to amplitude

  // initialize variables for use at start of instrument

  instphs:k init 0
  dleft1:k init 0
  dright1:k init 0

  // set movement between points

  kx:k = line:k(p6, p3, p8)     // x axis movement
  ky:k = line:k(p7, p3, p9)     // y axis movement

  // compute distance between point (kx, ky) and listener

  distleft:k = sqrt(((kx - leftear) * (kx - leftear)) + ((ky - yaxispoint) * (ky - yaxispoint)))
  distright:k = sqrt(((kx - rightear) * (kx - rightear)) + ((ky - yaxispoint) * (ky - yaxispoint)))

  // determine current distance and previous distance
  // set the previous = current distance at start of inst.

  dleft2:k = (instphs > 0 ? dleft1 : distleft)
  dright2:k = (instphs > 0 ? dright1 : distright)
  dleft1 = distleft
  dright1 = distright
  instphs = instphs + 1         // increment phase value of inst.

  // calculate doppler shift

  chdleft:k = dleft1 - dleft2
  chdright:k = dright1 - dright2
  chfreqleft:k = (ic / (ic + (chdleft * kr)))
  chfreqright:k = (ic / (ic + (chdright * kr)))

  // calculate amplitude mod relating to distance

  phleft:k = abs(dleft1)
  phright:k = abs(dright1)
  calcleft:k = tablei:k(phleft, 4)
  calcright:k = tablei:k(phright, 4)
  calcleft = (phleft > ftlen(4) ? 0 : calcleft)
  calcright = (phright > ftlen(4) ? 0 : calcright)
  ampleft:k = iamp * calcleft
  ampright:k = iamp * calcright

  // set up oscillator which reads func. table for repeated note amp.

  aphs:a = oscili:a(1, p10, 1)  // phase generator from 0 to 1
  aamp:a = tablei:a(aphs * ftlen(2), 2) // amplitude env. generator

  // make sound from variables

  left:a = oscili:a(aamp * ampleft, freq * chfreqleft, 3)
  right:a = oscili:a(aamp * ampright, freq * chfreqright, 3)

  // set interaural time delay

  diffdist:k = dleft1 - dright1
  deldiff:k = diffdist / ic
  dump:a delayr 0.125
  sigleft:a = deltapi(0.0625 - deldiff)
  delayw left
  sigright:a = delay(right, 0.0625)

  outs sigleft, sigright

endin
</CsInstruments>
<CsScore>
// Function 1 is table of normalized phase values
// Function 2 is table of amplitude envelope generator
// Function 3 is table of sine wave for sound generatior

// P1   p2   p3    p4   p5   p6   p7   p8   p9  p10
// inst st.   time  dB  pch  X0   Y0   X1   Y1  #notes/second

i 1 .25 3.25 -5 9.00 0 .001 0 5 30
e
i 1 3.25 6.5 -84 30 0 -30 0

e
</CsScore>
</CsoundSynthesizer>
