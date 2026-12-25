<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// c4x-bohlen-pierce-resonators-modern.csd: Drums on a Bohlen-Pierce Scale
// Christopher Saunders. From The Csound Catalog: Csound for Live: More Devices. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 8192, 10, 1)

// ;Create a table of MIDI pitch numbers
// ;Those MIDI pitches become the center fequency of bandpass filters

gpitchtable@global:i = ftgen(1, 0, 8, -2, 60, 65, 70, 72, 74, 76, 79, 85)
gbol@global:i = ftgen(223434, 0, 32, -2, 13, 3, 261.625565, 60, 1 / 1, 27 / 25, 25 / 21, 9 / 7, 7 / 5, 75 / 49, 5 / 3, 9 / 5, 49 / 25, 15 / 7, 7 / 3, 63 / 25, 25 / 9, 3 / 1)
grig@global:k init 1

instr 10
  gxfade@global:k init 1                      // Mix, 0 to 1

  gbw1@global:k init 3
  gbw2@global:k init 3
  gbw3@global:k init 4
  gbw4@global:k init 4
  gbw5@global:k init 5
  gbw6@global:k init 5
  gbw7@global:k init 6
  gbw8@global:k init 8

  gport@global:k init 0.05                    // Glide, 0 to 0.5

endin

instr 1
  in1:a = diskin2:a("drumsMlp.wav", 1, 0, 1)  // the sound that goes in
  in2:a = diskin2:a("drumsMlp.wav", 1, 0, 1)  // the sound that goes in
  // Left Channel
  cf1:k = table:k(1, gpitchtable)
  bol1:k = cpstun(grig, cf1, gbol)
  cf1 = portk(bol1, gport)
  al1:a = reson(in1, cf1, gbw1)
  cf2:k = table:k(2, gpitchtable)
  bol2:k = cpstun(grig, cf2, gbol)
  cf2 = portk(bol2, gport)
  al2:a = reson(in1, cf2, gbw2)
  cf3:k = table:k(3, gpitchtable)
  bol3:k = cpstun(grig, cf3, gbol)
  cf3 = portk(bol3, gport)
  al3:a = reson(in1, cf3, gbw3)
  cf4:k = table:k(4, gpitchtable)
  bol4:k = cpstun(grig, cf4, gbol)
  cf4 = portk(bol4, gport)
  al4:a = reson(in1, cf4, gbw4)
  cf5:k = table:k(5, gpitchtable)
  bol5:k = cpstun(grig, cf5, gbol)
  cf5 = portk(bol5, gport)
  al5:a = reson(in1, cf5, gbw5)
  cf6:k = table:k(6, gpitchtable)
  bol6:k = cpstun(grig, cf6, gbol)
  cf6 = portk(bol6, gport)
  al6:a = reson(in1, cf6, gbw6)
  cf7:k = table:k(7, gpitchtable)
  bol7:k = cpstun(grig, cf7, gbol)
  cf7 = portk(bol7, gport)
  al7:a = reson(in1, cf7, gbw7)
  cf8:k = table:k(8, gpitchtable)
  bol8:k = cpstun(grig, cf8, gbol)
  cf8 = portk(bol8, gport)
  al8:a = reson(in1, cf8, gbw8)

  outl:a = al1 + al2 + al3 + al4 + al5 + al6 + al7 + al8
  al:a = balance(outl, in1)

  // Right Channel

  cf1 = table:k(1, gpitchtable)
  bol1 = cpstun(grig, cf1, gbol)
  cf1 = portk(bol1, gport)
  ar1:a = reson(in2, cf1, gbw1)
  cf2 = table:k(2, gpitchtable)
  bol2 = cpstun(grig, cf2, gbol)
  cf2 = portk(bol2, gport)
  ar2:a = reson(in2, cf2, gbw2)
  cf3 = table:k(3, gpitchtable)
  bol3 = cpstun(grig, cf3, gbol)
  cf3 = portk(bol3, gport)
  ar3:a = reson(in2, cf3, gbw3)
  cf4 = table:k(4, gpitchtable)
  bol4 = cpstun(grig, cf4, gbol)
  cf4 = portk(bol4, gport)
  ar4:a = reson(in2, cf4, gbw4)
  cf5 = table:k(5, gpitchtable)
  bol5 = cpstun(grig, cf5, gbol)
  cf5 = portk(bol5, gport)
  ar5:a = reson(in2, cf5, gbw5)
  cf6 = table:k(6, gpitchtable)
  bol6 = cpstun(grig, cf6, gbol)
  cf6 = portk(bol6, gport)
  ar6:a = reson(in2, cf6, gbw6)
  cf7 = table:k(7, gpitchtable)
  bol7 = cpstun(grig, cf7, gbol)
  cf7 = portk(bol7, gport)
  ar7:a = reson(in2, cf7, gbw7)
  cf8 = table:k(8, gpitchtable)
  bol8 = cpstun(grig, cf8, gbol)
  cf8 = portk(bol8, gport)
  ar8:a = reson(in2, cf8, gbw8)

  outr:a = ar1 + ar2 + ar3 + ar4 + ar5 + ar6 + ar7 + ar8
  ar:a = balance(outr, in2)

  outleft:a = al * sin(gxfade * 1.5707963) + in1 * cos(gxfade * 1.5707963)
  outright:a = ar * sin(gxfade * 1.5707963) + in2 * cos(gxfade * 1.5707963)

  outs outleft * 0.8, outright * 0.8
endin
</CsInstruments>
<CsScore>
i 10 0 12
i 1  0 12
e
</CsScore>
</CsoundSynthesizer>
