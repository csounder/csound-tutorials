<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-spatial4-modern.csd: Straight Through the Head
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

instr 1
  setksmps 1

  // set constants for use of instruments

  ic:i = 344                    // speed of sound 344 meters/second
  dbdist:i = 0.001              // distance at which p4 is db of sound
  leftear:i = -0.11             // point on x axis of left ear in meters
  rightear:i = 0.11             // point on x axis of right ear in meters
  freq:i = cpspch(p5)           // convert from PCH notation to hertz
  iamp:i = ampdbfs(p4)          // convert from db to amplitude
  eardist:i = sqrt((leftear - rightear) * (leftear - rightear))
  maxdelay:i = eardist / ic     // maximum interaural delay time

  // initialize variables for use at start of instrument

  instphs:k init 0
  dleft1:k init 0
  dright1:k init 0

  // set movement between points

  kx:k = line:k(p6, p3, p8)     // x axis movement
  ky:k = line:k(p7, p3, p9)     // y axis movement

  // compute distance between point (kx, ky) and listener

  distleft:k = sqrt(((kx - leftear) * (kx - leftear)) + (ky * ky))
  distright:k = sqrt(((kx - rightear) * (kx - rightear)) + (ky * ky))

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
  // kfreqleft     =         ( (p6-p8)>0  ?  1/kchfreqleft  :  kchfreqleft)
  // kfreqright    =         ( (p6-p8)>0  ?  1/kchfreqright  :  kchfreqright)

  // calculate timing difference between recepters

  delayleft:k = dleft1 / ic
  delayright:k = dright1 / ic
  itdleft:k = delayleft - delayright
  itdright:k = delayright - delayleft

  // calculate amplitude using inverse square law

  calcleft:k = 1 / (sqrt(dleft1 * dleft1 * dleft1))
  calcright:k = 1 / (sqrt(dright1 * dright1 * dright1))

  ampleft:k = iamp * calcleft
  ampright:k = iamp * calcright

  ampmod:k = expseg:k(0.0000001, p3 / 8, 0.0001, p3 / 8, 0.01, p3 / 4, 1, p3 / 4, 0.01, p3 / 8, 0.0001, p3 / 8, 0.0000001)

  // set up oscillator which reads func. table for repeated note amp.

  aphs:a = oscili:a(1, p10, 1)  // phase generator from 0 to 1
  aamp:a = tablei:a(aphs * ftlen(2), 2) // amplitude env. generator

  // make sound from variables

  left:a = oscili:a(iamp * aamp * ampmod, freq * chfreqleft, 3)
  right:a = oscili:a(iamp * aamp * ampmod, freq * chfreqright, 3)

  // set interaural time delay

  dump:a delayr 0.0007
  sigleft:a = deltapi(0.0014 - itdleft)
  delayw left
  // aleftsig      balance   asigleft, aleft
  dump delayr 0.0007
  sigright:a = deltapi(0.0014 - itdright)
  delayw right
  // arightsig     balance   asigright, aright

  outs sigleft, sigright

endin
</CsInstruments>
<CsScore>
// Function 1 is table of normalized phase values
// Function 2 is table of amplitude envelope generator
// Function 3 is table of sine wave for sound generatior

// P1   p2   p3    p4   p5   p6   p7   p8   p9  p10
// inst st.   time  dB  pch  X0   Y0   X1   Y1  #notes/second

i 1 .5 2 0 9.00 4.3125 0 -4.3125 0 15
e
i 1 .5 1 -5 9.07 10 .01 10 .01 10
s
i 1 .5 5 -15 8.00 -10 .01 -10 .01 10
s
i 1 .5 3 0 9.00 -200 0 200 0 15
e
</CsScore>
</CsoundSynthesizer>
