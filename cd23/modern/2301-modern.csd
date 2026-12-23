<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2301-modern.csd: Distance Cues, One by One
// Richard W. E. Furse. From The Csound Book, CD-ROM chapter 23. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gssnd@global:i = 332           // speed of sound

instr 1                        // a pulse moves past the listener
  cues:i = p4                  // how many distance cues
  kx:k = linseg:k(p5, p3, p6)  // x is ahead, y is to the left
  ky:k = linseg:k(p7, p3, p8)
  kd:k = sqrt(kx * kx + ky * ky)
  pulse:k = phasor:k(6)
  ain:a = vco2(0.6, 220)
  ain = ain * (1 - pulse)^2
  // cue 1: the inverse square law
  amp:k = 1 / (kd + 0.3)
  aout:a = ain
  // cue 2: delay and doppler shift
  if cues < 2 kgoto done
  dummy:a delayr 1
  aout = deltapi(kd / gssnd + 0.0008)
  delayw ain
  // cue 3: air filtering
  if cues < 3 kgoto done
  aout = tone(aout, 22000 / (1 + kd))
done:
  // two cardioid microphones at 45 degrees
  angle:i = 0.7854
  respl:k = 0.5 * (cos(angle) * kx + sin(angle) * ky) / (kd + 0.001) + 0.5
  respr:k = 0.5 * (cos(angle) * kx - sin(angle) * ky) / (kd + 0.001) + 0.5
  outch 1, aout * amp * respl, 2, aout * amp * respr
endin
</CsInstruments>
<CsScore>
// ONLY THE LEVEL, FROM 30 METERS LEFT TO 30 METERS RIGHT
//ins  strt  dur  cues  x1  x2   y1  y2
i 1    0     4.5  1     1   1    30  -30

// WITH DOPPLER SHIFT
//ins  strt  dur  cues  x1  x2   y1  y2
i 1    5     4.5  2     1   1    30  -30

// AND WITH AIR FILTERING
//ins  strt  dur  cues  x1  x2   y1  y2
i 1    10    4.5  3     1   1    30  -30

// FROM 40 METERS AHEAD TO THE LISTENER
//ins  strt  dur  cues  x1  x2   y1  y2
i 1    15    4.5  3     40  1.2  0   0
</CsScore>
</CsoundSynthesizer>
