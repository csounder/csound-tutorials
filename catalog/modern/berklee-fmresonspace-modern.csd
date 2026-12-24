<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-fmresonspace-modern.csd: FM Voice Walking Past
// Robert Walen. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 7, 0, 4096, 1)
Tab2@global:i = ftgen(2, 0, 4096, 7, 1, 3000, 0, 1096, 0)
Tab3@global:i = ftgen(3, 0, 4096, 10, 1)
Tab4@global:i = ftgen(4, 0, 1025, 7, 1, 1024, 0)

// p1   p2   p3    p4   p5   p6   p7   p8   p9  p10
// inst st.   time  dB  pch  X0   Y0   X1   Y1  #notes/second

instr 1

  // set constants for use of instruments

  ic:i = 344                 // speed of sound 344 meters/second
  leftear:i = -0.11          // point on x axis of left ear in meters
  rightear:i = 0.11          // point on x axis of right ear in meters
  yaxispoint:i = 0           // line on y axis which both ears lie
  freq:i = cpspch(p5)        // convert from PCH notation to hertz
  amp:i = ampdbfs(p4)        // convert from db to amplitude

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

  // determine current distance and previous distance
  // set the previous = current distance at start of inst.

  dleft2:k = (instphs > 0 ? dleft1 : distleft)
  dright2:k = (instphs > 0 ? dright1 : distright)
  dleft1 = distleft
  dright1 = distright
  instphs = instphs + 1      // increment phase value of inst.

  // calculate doppler shift

  chdleft:k = dleft1 - dleft2
  chdright:k = dright1 - dright2
  chfreqleft:k = (ic / (ic + (chdleft * kr)))
  chfreqright:k = (ic / (ic + (chdright * kr)))
  // kfreqleft     =         ( (p6-p8)>0  ?  1/kchfreqleft  :  kchfreqleft)
  // kfreqright    =         ( (p6-p8)>0  ?  1/kchfreqright  :  kchfreqright)

  // calculate amplitude mod relating to distance

  phleft:k = abs(dleft1) * 10
  phright:k = abs(dright1) * 10
  calcleft:k = tablei:k(phleft, 4)
  calcright:k = tablei:k(phright, 4)
  calcleft = (phleft > ftlen(4) ? 0 : calcleft)
  calcright = (phright > ftlen(4) ? 0 : calcright)
  ampleft:k = amp * calcleft
  ampright:k = amp * calcright

  freqleft1:k = freq * chfreqleft
  freqleft2:k = freqleft1 * 2
  freqleft3:k = freqleft1 * (7 / 6)
  freqleft4:k = freqleft1 / 6
  freqright1:k = freq * chfreqright
  freqright2:k = freqright1 * 2
  freqright3:k = freqright1 * (7 / 6)
  freqright4:k = freqright1 / 6

  k1:k = linseg:k(0, (p3 * 0.1), 1, (p3 * 0.15), 1, (p3 * 0.75), 0)
  k2:k = linseg:k(0, (p3 * 0.25), 1, (p3 * 0.25), 1, (p3 * 0.5), 0)
  k3:k = linseg:k(0, (p3 * 0.5), 1, (p3 * 0.25), 1, (p3 * 0.25), 0)
  k4:k = linseg:k(0, (p3 * 0.75), 1, (0.15 * p3), 1, (p3 * 0.1), 0)

  left1:a = foscili(ampleft, freqleft1, 1, 2, 4 * k1, 3)
  left2:a = foscili(ampleft, freqleft2, 1, 2, 4 * k1, 3)
  left3:a = foscili(ampleft, freqleft3, 1, 2, 4 * k1, 3)
  left4:a = foscili(ampleft, freqleft4, 1, 2, 4 * k1, 3)
  right1:a = foscili(ampright, freqright1, 1, 2, 4 * k1, 3)
  right2:a = foscili(ampright, freqright2, 1, 2, 4 * k1, 3)
  right3:a = foscili(ampright, freqright3, 1, 2, 4 * k1, 3)
  right4:a = foscili(ampright, freqright4, 1, 2, 4 * k1, 3)

  filtleft1:a = reson(left1, (k1 * 900) - 250, 25)
  filtleft2:a = reson(left2, (k2 * 900) - 250, 25)
  filtleft3:a = reson(left3, (k3 * 900) - 250, 25)
  filtleft4:a = reson(left4, (k4 * 900) - 250, 25)
  filtright1:a = reson(right1, (k1 * 900) - 250, 25)
  filtright2:a = reson(right2, (k2 * 900) - 250, 25)
  filtright3:a = reson(right3, (k3 * 900) - 250, 25)
  filtright4:a = reson(right4, (k4 * 900) - 250, 25)

  totfiltsleft:a = filtleft1 + filtleft2 + filtleft3 + filtleft4
  totfiltsright:a = filtright1 + filtright2 + filtright3 + filtright4

  balleft:a = balance(totfiltsleft, left1)
  balright:a = balance(totfiltsright, right1)

  // kampenv  expseg    0.00000001, .5, 1, p3-1, 1, .5, 0.00000001

  left:a = balleft           // *kampenv
  right:a = balright         // *kampenv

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

// F4  0 1025 8  0.930000 22 0.670000 56 0.370000 165 0.110000 195 0.050000 225 0.000000 361 0.000000
// P1   p2   p3    p4   p5   p6   p7   p8   p9  p10
// inst st.   time  dB  pch  X0   Y0   X1   Y1  #notes/second

i 1 .5    3 -10.2 7.00 0    300 5   -300 15
i 1 2.875 5 -10.2 7.00 -300 15  -10 10

e
</CsScore>
</CsoundSynthesizer>
