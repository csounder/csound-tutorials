<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 4003-modern.csd: Sound that Circles
// Luca Pavan. From The Csound Book, CD-ROM chapter 40. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Voice@global:i   = ftgen(1, 0, 262144, 1, "voice.flac", 0, 0, 0)  // FIVE SECONDS OF A SINGING VOICE
PanR@global:i    = ftgen(5, 0, 512, 7, 1, 256, 0, 256, 1)  // ONE TURN, RIGHT
PanL@global:i    = ftgen(6, 0, 512, 7, 0, 256, 1, 256, 0)  // ONE TURN, LEFT
Center@global:i  = ftgen(7, 0, 1024, 7, 0, 256, 1, 256, 0, 512, 0)  // HIGH FREQUENCIES IN FRONT, NONE BEHIND
Damping@global:i = ftgen(8, 0, 1024, 7, 1, 256, 0, 256, 1, 512, 1)  // REVERB DAMPING FOR ONE TURN
Window@global:i  = ftgen(9, 0, 16384, 9, .5, 1, 0)  // HALF SINE FOR SNDWARP
Beta512@global:i = ftgen(10, 0, 512, -21, 9, 1, 1, 2)  // BETA DISTRIBUTION, 512 POINTS

grvbsig1@global:a init 0
grvbsig2@global:a init 0

instr 1                                     // the impossible planet
  dur:i = p3
  iamp:i = p4
  attack:i = p6
  irelease:i = p7
  fcmin:i = p8                              // lowest central frequency
  fcmax:i = p9                              // highest
  band:k = p10
  circles:i = p13                           // number of sound rotations
  itime:i = p14
  ipitch:i = p15
  func:i = p17
  kamp:k = linen:k(iamp, attack, dur, irelease)
  pan1:k = oscili:k(p11, circles / dur, 6)
  kpan2:k = oscili:k(p12, circles / dur, 5)
  ktime:k = oscili:k(itime, 1 / dur, func)  // how many times longer
  kpitch:k = oscili:k(ipitch, 1 / dur, func) // the pitch, from the same random table
  ktime = (ktime < 0.01 ? 0.01 : ktime)
  sig:a = sndwarp(1, ktime, kpitch, 1, 0, 800, 400, 1, 9, 0)
  rampsig1:a = kamp * sig
  rampsig:a = rampsig1
  if p18 == 0 goto cont
  // the partials of an orchestra bell
  a1:a = reson(rampsig1, 1214.4, 20)
  a2:a = reson(rampsig1, 1760, 20)
  a3:a = reson(rampsig1, 2376, 20)
  a4:a = reson(rampsig1, 3929.2, 20)
  a5:a = reson(rampsig1, 5869.6, 20)
  a6:a = reson(rampsig1, 8201.6, 20)
  a7:a = reson(rampsig1, 14022.8, 20)
  rampsig2:a = a1 + a2 + a3 + a4 + a5 + a6 + a7
  rampsig = balance2(rampsig2, rampsig1)
cont:
  // the high frequencies go away when the sound is behind you
  centro:k = oscili:k(fcmax, circles / dur, 7)
  utfilt1:a = butterbp(rampsig * pan1, fcmin + centro, band)
  utfilt2:a = butterbp(rampsig * kpan2, fcmin + centro, band)
  revhdif:k = oscili:k(0.5, circles / dur, 8)
  rev1:a = reverb2(utfilt1, 3, 0.5 + revhdif)
  rev2:a = reverb2(utfilt2, 3, 0.5 + revhdif)
  out1:a = utfilt1 + rev1 * 0.2
  out2:a = utfilt2 + rev2 * 0.3
  if p16 == 1 goto endtwo                   // the direction of the rotation
  outch 1, out1, 2, out2
  grvbsig1 = grvbsig1 + out1 * 0.2
  grvbsig2 = grvbsig2 + out2 * 0.3
  goto endtot
endtwo:
  outch 1, out2, 2, out1
  grvbsig1 = grvbsig1 + out2 * 0.2
  grvbsig2 = grvbsig2 + out1 * 0.3
endtot:
endin

instr 99                                    // global reverb, without the lowest frequencies
  sig1:a = reverb(grvbsig1, 3)
  sig2:a = reverb(grvbsig2, 2.5)
  sig1 = butterhp(sig1, 65)
  sig2 = butterhp(sig2, 65)
  outch 1, sig1, 2, sig2
  grvbsig1 = 0
  grvbsig2 = 0
endin
</CsInstruments>
<CsScore>
// FOUR TURNS IN 16 SECONDS
//ins  strt  dur  amp  skip  atk  rel  fmin  fmax  band  panL  panR  rot  time  pitch  dir  func  filt
i 1    0     16   .5   0     .5   3    200   5000  5000  1     1     4    60    .4     0    10    0

// THE OTHER DIRECTION
//ins  strt  dur  amp  skip  atk  rel  fmin  fmax  band  panL  panR  rot  time  pitch  dir  func  filt
i 1    17    16   .5   0     .5   3    200   5000  5000  1     1     4    60    .4     1    10    0

// SIXTEEN TURNS, WITH THE FILTERS
//ins  strt  dur  amp  skip  atk  rel  fmin  fmax  band  panL  panR  rot  time  pitch  dir  func  filt
i 1    34    16   .5   0     .5   3    200   5000  5000  1     1     16   60    .4     0    10    1
//ins  strt  dur
i 99   0     54
</CsScore>
</CsoundSynthesizer>
