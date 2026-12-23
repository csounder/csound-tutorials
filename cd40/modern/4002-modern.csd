<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 4002-modern.csd: Wind through a Bell
// Luca Pavan. From The Csound Book, CD-ROM chapter 40. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Voice@global:i   = ftgen(1, 0, 262144, 1, "voice.flac", 0, 0, 0)  // FIVE SECONDS OF A SINGING VOICE
Window@global:i  = ftgen(9, 0, 16384, 9, .5, 1, 0)  // HALF SINE FOR SNDWARP
Beta512@global:i = ftgen(10, 0, 512, -21, 9, 1, 1, 2)  // BETA DISTRIBUTION, 512 POINTS
Beta128@global:i = ftgen(12, 0, 128, -21, 9, 1, 1, 2)  // BETA DISTRIBUTION, 128 POINTS

instr 1                                       // wind, with or without the bank of filters
  dur:i = p3
  iamp:i = p4
  itime:i = p5
  ipitch:i = p6
  func:i = p7
  filt:i = p8
  kamp:k = linen:k(iamp, 0.5, dur, 2)
  ktime:k = oscili:k(itime, 1 / dur, func)    // how many times longer
  kpitch:k = oscili:k(ipitch, 1 / dur, func)  // the pitch, from the same random table
  ktime = (ktime < 0.01 ? 0.01 : ktime)
  sig:a = sndwarp(1, ktime, kpitch, 1, 0, 800, 400, 1, 9, 0)
  rampsig1:a = kamp * sig
  rampsig:a = rampsig1
  if filt == 0 goto cont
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
  outall rampsig
endin
</CsInstruments>
<CsScore>
// WITHOUT THE FILTERS
//ins  strt  dur  amp  time  pitch  func  filt
i 1    0     14   .7   150   .2     10    0

// WITH THE FILTERS
//ins  strt  dur  amp  time  pitch  func  filt
i 1    15    14   .7   150   .2     10    1
i 1    30    20   .7   50    .4     12    1
</CsScore>
</CsoundSynthesizer>
