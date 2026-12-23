<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 4001-modern.csd: Wind from a Voice
// Luca Pavan. From The Csound Book, CD-ROM chapter 40. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Voice@global:i   = ftgen(1, 0, 262144, 1, "voice.flac", 0, 0, 0)  // FIVE SECONDS OF A SINGING VOICE
Window@global:i  = ftgen(9, 0, 16384, 9, .5, 1, 0)  // HALF SINE FOR SNDWARP
Beta512@global:i = ftgen(10, 0, 512, -21, 9, 1, 1, 2)  // BETA DISTRIBUTION, 512 POINTS
Beta256@global:i = ftgen(11, 0, 256, -21, 9, 1, 1, 2)  // BETA DISTRIBUTION, 256 POINTS
Beta128@global:i = ftgen(12, 0, 128, -21, 9, 1, 1, 2)  // BETA DISTRIBUTION, 128 POINTS
Beta64@global:i  = ftgen(13, 0, 64, -21, 9, 1, 1, 2)  // BETA DISTRIBUTION, 64 POINTS
Beta32@global:i  = ftgen(14, 0, 32, -21, 9, 1, 1, 2)  // BETA DISTRIBUTION, 32 POINTS

instr 1                                       // wind
  dur:i = p3
  iamp:i = p4
  itime:i = p5
  ipitch:i = p6
  func:i = p7
  kamp:k = linen:k(iamp, 0.5, dur, 2)
  ktime:k = oscili:k(itime, 1 / dur, func)    // how many times longer
  kpitch:k = oscili:k(ipitch, 1 / dur, func)  // the pitch, from the same random table
  ktime = (ktime < 0.01 ? 0.01 : ktime)
  sig:a = sndwarp(1, ktime, kpitch, 1, 0, 800, 400, 1, 9, 0)
  outall sig * kamp
endin
</CsInstruments>
<CsScore>
// THE TIME IS UP TO 150 TIMES LONGER, THE PITCH UP TO .1
//ins  strt  dur  amp  time  pitch  func
i 1    0     12   .7   150   .1     10
i 1    13    12   .7   100   .2     11
i 1    26    12   .7   50    .4     12
i 1    39    12   .7   50    .4     13

// THE SHORT TABLE: WIDE STEPS
//ins  strt  dur  amp  time  pitch  func
i 1    52    12   .7   50    .4     14
</CsScore>
</CsoundSynthesizer>
