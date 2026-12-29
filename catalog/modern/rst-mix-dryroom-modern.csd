<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-mix-dryroom-modern.csd: Take the Room out of the Drums
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Take the Room out of the Drums
// made for this library by Dr.B & Dr.C, December 2026
// A stroke is quick, and the room behind it is slow. Every bin gets a line that falls from the last stroke.
// What dies away more slowly than this line is the room.

gSize@global:i = 1024                          // the window: 513 bins, 43 Hz wide
gBins@global:i = gSize / 2 + 1
gLate@global:i = gSize + 0                     // how late the spectrum comes back, in samples

gRaw@global:i = ftgen(0, 0, gSize + 1, -2, 0)
gAmp@global:i = ftgen(0, 0, gSize + 1, -2, 0)
gSum@global:i = ftgen(0, 0, gSize + 1, -2, 0)
gMean@global:i = ftgen(0, 0, gSize + 1, -2, 0)
gLine@global:i = ftgen(0, 0, gSize + 1, -2, 0)
gGain@global:i = ftgen(0, 0, gSize + 1, -2, 0)

opcode Smooth(iin:i, iout:i, isum:i, bins:i):void // each bin becomes the mean of its neighbors, a third of an octave wide
  kn:k = 0
  ksum:k = 0
  while kn < bins do
  tablew ksum, kn, isum
  ksum += table:k(kn, iin)
  kn += 1
  od
  tablew ksum, bins, isum
  kn = 0
  while kn < bins do
  klo:k = max(0, int(kn * 0.8) - 2)
  khi:k = min(bins, int(kn * 1.25) + 3)
  tablew (table:k(khi, isum) - table:k(klo, isum)) / (khi - klo), kn, iout
  kn += 1
  od
endop

instr 1
  depth:k init 24                              // Take the room down by, in decibels, 0 to 48
  fall:k init 0.18                             // A stroke may ring for, in seconds, .04 to 1
  sens:k init 5                                // A new stroke is louder by, in decibels, 1 to 15
  low:k init 90                                // Do not touch what is below, 20 to 400
  only:k init 0                                // Hear only the room, 0 to 1
  aL:a, aR:a diskin2 "mix-drumroom.wav", 1, p2, 1
  fmid:f = pvsanal((aL + aR) * 0.5, gSize, gSize / 4, gSize, 1)
  fL:f = pvsanal(aL, gSize, gSize / 4, gSize, 1)
  fR:f = pvsanal(aR, gSize, gSize / 4, gSize, 1)
  new:k = pvsftw(fmid, gRaw)
  if new == 1 then
  Smooth gRaw, gAmp, gSum, gBins               // a stroke is wide, and never one bin alone
  down:k = ampdb(-60 * gSize / 4 / sr / fall)  // the line falls by 60 decibels in this time
  jump:k = ampdb(sens)
  least:k = ampdb(-depth)
  kn:k = 0
  while kn < gBins do
  amp:k = table:k(kn, gAmp)
  mean:k = table:k(kn, gMean)
  kline:k = table:k(kn, gLine) * down
  if amp > mean * jump then                    // a stroke: the line jumps up to it
  kline = max(kline, amp)
  endif
  tablew kline, kn, gLine
  tablew mean + (amp - mean) * (amp > mean ? 0.5 : 0.2), kn, gMean
  want:k = limit(kline / (amp + 0.0000001), least, 1)
  want = (kn * sr / gSize < low ? 1 : want)
  was:k = table:k(kn, gGain)
  tablew was + (want - was) * (want > was ? 0.9 : 0.35), kn, gGain
  kn += 1
  od
  endif
  fL2:f = pvsmaska(fL, gGain, 1)
  fR2:f = pvsmaska(fR, gGain, 1)
  aoL:a = pvsynth(fL2)
  aoR:a = pvsynth(fR2)
  afL:a = pvsynth(fL)
  afR:a = pvsynth(fR)
  outs aoL + (afL - 2 * aoL) * only, aoR + (afR - 2 * aoR) * only
endin

instr 2                                        // the drums in their room
  aL:a, aR:a diskin2 "mix-drumroom.wav", 1, p2, 1
  outs aL, aR
endin
</CsInstruments>
<CsScore>
i 1 0    9.2
i 2 9.2  4.6
i 1 13.8 4.6
e
</CsScore>
</CsoundSynthesizer>
