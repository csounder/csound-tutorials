<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-itddistdb-modern.csd: Seventy-Seven Clicks in Space
// Robert Walen. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 1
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

  ic:i = 344                 // speed of sound 344 meters/second
  leftear:i = -0.11          // point on x axis of left ear in meters
  rightear:i = 0.11          // point on x axis of right ear in meters
  yaxispoint:i = 0           // line on y axis which both ears lie
  freq:i = cpspch(p5)        // convert from PCH notation to hertz
  amp:i = ampdb(p4)          // convert from db to amplitude

  // set movement between points

  kx:k = line:k(p6, p3, p8)  // x axis movement
  ky:k = line:k(p7, p3, p9)  // y axis movement

  // compute distance between point (kx, ky) and listener

  distleft:k = sqrt(((kx - leftear) * (kx - leftear)) + ((ky - yaxispoint) * (ky - yaxispoint)))
  distright:k = sqrt(((kx - rightear) * (kx - rightear)) + ((ky - yaxispoint) * (ky - yaxispoint)))

  // calculate amplitude mod relating to distance

  phleft:k = abs(distleft)
  phright:k = abs(distright)
  calcleft:k = tablei:k(phleft, 4)
  calcright:k = tablei:k(phright, 4)
  calcleft = (phleft > ftlen(4) ? 0 : calcleft)
  calcright = (phright > ftlen(4) ? 0 : calcright)
  ampleft:k = amp * calcleft
  ampright:k = amp * calcright

  // make sound from variables

  a2amp:a = expseg:a(1, p3, 0.00000001)

  left:a = oscili:a(a2amp * ampleft, freq, 3)
  right:a = oscili:a(a2amp * ampright, freq, 3)

  // set interaural time delay

  diffdist:k = left - right
  deldiff:k = diffdist / ic
  dump:a delayr 0.125
  sigleft:a = deltapi(0.0625 - deldiff)
  delayw left

  sigright:a = delay(right, 0.0625)

  outs sigleft / 32768, sigright / 32768

endin
</CsInstruments>
<CsScore>
// Function 1 is table of normalized phase values
// Function 2 is table of amplitude envelope generator
// Function 3 is table of sine wave for sound generatior

// P1   p2   p3    p4   p5   p6   p7   p8   p9  p10
// inst st.   time  dB  pch  X0   Y0   X1   Y1  #notes/second

i 1 .1 .2 85 8.00 -10 1 -10 1 2
s
i 1 .1 .2 85 8.00 -8 1 -8 1 2
s
i 1 .1 .2 85 8.00 -6 1 -6 1 2
s
i 1 .1 .2 85 8.00 -4 1 -4 1 2
s
i 1 .1 .2 85 8.00 -2 1 -2 1 2
s
i 1 .1 .2 85 8.00 0 1 0 1 2
s
i 1 .1 .2 85 8.00 2 1 2 1 2
s
i 1 .1 .2 85 8.00 4 1 4 1 2
s
i 1 .1 .2 85 8.00 6 1 6 1 2
s
i 1 .1 .2 85 8.00 8 1 8 1 2
s
i 1 .1 .2 85 8.00 10 1 10 1 2
s
i 1 .1 .2 85 8.00 -10 2 -10 2 2
s
i 1 .1 .2 85 8.00 -8 2 -8 2 2
s
i 1 .1 .2 85 8.00 -6 2 -6 2 2
s
i 1 .1 .2 85 8.00 -4 2 -4 2 2
s
i 1 .1 .2 85 8.00 -2 2 -2 2 2
s
i 1 .1 .2 85 8.00 0 2 0 2 2
s
i 1 .1 .2 85 8.00 2 2 2 2 2
s
i 1 .1 .2 85 8.00 4 2 4 2 2
s
i 1 .1 .2 85 8.00 6 2 6 2 2
s
i 1 .1 .2 85 8.00 8 2 8 2 2
s
i 1 .1 .2 85 8.00 10 2 10 2 2
s
i 1 .1 .2 85 8.00 -10 4 -10 4 2
s
i 1 .1 .2 85 8.00 -8 4 -8 4 2
s
i 1 .1 .2 85 8.00 -6 4 -6 4 2
s
i 1 .1 .2 85 8.00 -4 4 -4 4 2
s
i 1 .1 .2 85 8.00 -2 4 -2 4 2
s
i 1 .1 .2 85 8.00 0 4 0 4 2
s
i 1 .1 .2 85 8.00 2 4 2 4 2
s
i 1 .1 .2 85 8.00 4 4 4 4 2
s
i 1 .1 .2 85 8.00 6 4 6 4 2
s
i 1 .1 .2 85 8.00 8 4 8 4 2
s
i 1 .1 .2 85 8.00 10 4 10 4 2
s
i 1 .1 .2 85 8.00 -10 8 -10 8 2
s
i 1 .1 .2 85 8.00 -8 8 -8 8 2
s
i 1 .1 .2 85 8.00 -6 8 -6 8 2
s
i 1 .1 .2 85 8.00 -4 8 -4 8 2
s
i 1 .1 .2 85 8.00 -2 8 -2 8 2
s
i 1 .1 .2 85 8.00 0 8 0 8 2
s
i 1 .1 .2 85 8.00 2 8 2 8 2
s
i 1 .1 .2 85 8.00 4 8 4 8 2
s
i 1 .1 .2 85 8.00 6 8 6 8 2
s
i 1 .1 .2 85 8.00 8 8 8 8 2
s
i 1 .1 .2 85 8.00 10 8 10 8 2
s
i 1 .1 .2 85 8.00 -10 16 -10 16 2
s
i 1 .1 .2 85 8.00 -8 16 -8 16 2
s
i 1 .1 .2 85 8.00 -6 16 -6 16 2
s
i 1 .1 .2 85 8.00 -4 16 -4 16 2
s
i 1 .1 .2 85 8.00 -2 16 -2 16 2
s
i 1 .1 .2 85 8.00 0 16 0 16 2
s
i 1 .1 .2 85 8.00 2 16 2 16 2
s
i 1 .1 .2 85 8.00 4 16 4 16 2
s
i 1 .1 .2 85 8.00 6 16 6 16 2
s
i 1 .1 .2 85 8.00 8 16 8 16 2
s
i 1 .1 .2 85 8.00 10 16 10 16 2
s
i 1 .1 .2 85 8.00 -10 32 -10 32 2
s
i 1 .1 .2 85 8.00 -8 32 -8 32 2
s
i 1 .1 .2 85 8.00 -6 32 -6 32 2
s
i 1 .1 .2 85 8.00 -4 32 -4 32 2
s
i 1 .1 .2 85 8.00 -2 32 -2 32 2
s
i 1 .1 .2 85 8.00 0 32 0 32 2
s
i 1 .1 .2 85 8.00 2 32 2 32 2
s
i 1 .1 .2 85 8.00 4 32 4 32 2
s
i 1 .1 .2 85 8.00 6 32 6 32 2
s
i 1 .1 .2 85 8.00 8 32 8 32 2
s
i 1 .1 .2 85 8.00 10 32 10 32 2
s
i 1 .1 .2 85 8.00 -10 64 -10 64 2
s
i 1 .1 .2 85 8.00 -8 64 -8 64 2
s
i 1 .1 .2 85 8.00 -6 64 -6 64 2
s
i 1 .1 .2 85 8.00 -4 64 -4 64 2
s
i 1 .1 .2 85 8.00 -2 64 -2 64 2
s
i 1 .1 .2 85 8.00 0 64 0 64 2
s
i 1 .1 .2 85 8.00 2 64 2 64 2
s
i 1 .1 .2 85 8.00 4 64 4 64 2
s
i 1 .1 .2 85 8.00 6 64 6 64 2
s
i 1 .1 .2 85 8.00 8 64 8 64 2
s
i 1 .1 .2 85 8.00 10 64 10 64 2
s
</CsScore>
</CsoundSynthesizer>
