<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-itdnoise-modern.csd: Noise in Space, with Test Signal
// Robert Walen. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 7, 0, 4096, 1)
Tab2@global:i = ftgen(2, 0, 4096, 7, 1, 3000, 0, 1096, 0)
Tab3@global:i = ftgen(3, 0, 4096, 10, 1)

// p1   p2   p3    p4   p5   p6   p7   p8   p9  p10
// inst st.   time  dB  pch  X0   Y0   X1   Y1  #notes/second

// make a calabration test signal before lecture starts

instr 1

  // set constants for use of instruments

  ic:i = 344                 // speed of sound 344 meters/second
  dbdist:i = 0.001           // distance at which p4 is db of sound
  leftear:i = -0.22          // point on x axis of left ear in meters
  rightear:i = 0.22          // point on x axis of right ear in meters
  yaxispoint:i = 0           // line on y axis which both ears lie
  freq:i = cpspch(p5)        // convert from PCH notation to hertz
  amp:i = ampdb(p4)          // convert from db to amplitude
  eardist:i = sqrt((leftear - rightear) * (leftear - rightear))
  maxdelay:i = eardist / ic  // maximum interaural delay time

  // initialize variables for use at start of instrument

  instphs:k init 0
  dleft1:k init 0
  dright1:k init 0

  // set movement between points

  kx:k = line:k(p6, p3, p8)  // x axis movement
  ky:k = line:k(p7, p3, p9)  // y axis movement

  // compute distance between point (kx, ky) and listener

  distleft:k = sqrt(((kx - leftear) * (kx - leftear)) + ((ky - yaxispoint) * (ky - yaxispoint)))
  distright:k = sqrt(((kx - rightear) * (kx - rightear)) + ((ky - yaxispoint) * (ky - yaxispoint)))

  // make sound from variables

  a2amp:a = expseg:a(1, 0.3, 0.000001, p4 - 0.3, 0.000001)
  anoise:a = rand:a(0.61)

  left:a = anoise * a2amp
  right:a = anoise * a2amp

  // set interaural time delay

  diffdist:k = distleft - distright
  deldiff:k = diffdist / ic
  dump:a delayr 0.125
  sigleft:a = deltapi(0.0625 - deldiff)
  delayw left
  leftsig:a = balance(sigleft, left)
  sigright:a = delay(right, 0.0625)
  rightsig:a = balance(sigright, right)

  outs sigleft, sigright

endin
</CsInstruments>
<CsScore>
// Function 1 is table of normalized phase values
// Function 2 is table of amplitude envelope generator
// Function 3 is table of sine wave for sound generatior

// P1   p2   p3    p4   p5   p6   p7   p8   p9  p10
// inst st.   time  dB  pch  X0   Y0   X1   Y1  #notes/second

i 1 .5 2 85 7.00 -10 1 -10 1 2
s
i 1 .5 2 85 7.00 -8 1 -8 1 2
s
i 1 .5 2 85 7.00 -6 1 -6 1 2
s
i 1 .5 2 85 7.00 -4 1 -4 1 2
s
i 1 .5 2 85 7.00 -2 1 -2 1 2
s
i 1 .5 2 85 7.00 0 1 0 1 2
s
i 1 .5 2 85 7.00 2 1 2 1 2
s
i 1 .5 2 85 7.00 4 1 4 1 2
s
i 1 .5 2 85 7.00 6 1 6 1 2
s
i 1 .5 2 85 7.00 8 1 8 1 2
s
i 1 .5 2 85 7.00 10 1 10 1 2

e
</CsScore>
</CsoundSynthesizer>
