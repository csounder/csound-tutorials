<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-01_01_1-modern.csd: Waveforms and Envelopes
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1)  // fundamental
Tab2@global:i = ftgen(2, 0, 1024, 10, 1, .2, .05)  // three harmonics
Tab3@global:i = ftgen(3, 0, 2048, 10, 1, .2, .08, .07)  // four harmonics
Tab4@global:i = ftgen(4, 0, 2048, 10, 1, .4, .2, .1, .1, .05)  // six harmonics
Tab5@global:i = ftgen(5, 0, 1024, 10, 1, .5, .3, .2, .15, .12)  // six harmonics
Tab6@global:i = ftgen(6, 0, 1024, 10, 1, 1, 1, .3, .3, .3, 1, 1, 1, 1)  // ten harmonics
Tab7@global:i = ftgen(7, 0, 1024, 10, 1, 2, 3, 4, 5, 6, 5, 4, 3, 2, 1)  // eleven harmonics
Tab8@global:i = ftgen(8, 0, 1024, 10, 1, 2, 3, 5, 8, 13, 1, 2, 3, 5, 8, 13)  // fibonacci twice
Tab9@global:i = ftgen(9, 0, 1024, 10, .8, 1.2, 1.2, .8, .8, 1.2, 1.3, .8, .1, .3, 0)  // ca. alternating
Tab10@global:i = ftgen(10, 0, 1024, 9, 1, 1, 0, 1, 1, .05)  // phase diff
Tab11@global:i = ftgen(11, 0, 1024, 9, 10, 1, 0, 11, 1, 0, 12, 1, 0, 13, 1, 0, 14, 1, 0, 15, 1, 0, 16, 1, 0, 17, 1, 0, 18, 1, 0, 19, 1, 0)  // start at 10th
Tab41@global:i = ftgen(41, 0, 1024, 7, 0, 128, 10, 256, 10, 256, -10, 256, -10, 128, 0)  // 50% pulse(square)
Tab42@global:i = ftgen(42, 0, 1024, 7, 0, 6, 1, 500, 1, 12, -1, 500, -1, 6, 0)  // steeper square
Tab43@global:i = ftgen(43, 0, 1024, 7, 0, 6, 1, 200, 1, 12, -1, 800, -1, 6, 0)  // 20% pulse
Tab44@global:i = ftgen(44, 0, 1024, 7, 0, 6, 1, 100, 1, 12, -1, 900, -1, 6, 0)  // 10% pulse
Tab45@global:i = ftgen(45, 0, 1024, 7, 0, 500, 1, 24, -1, 500, 0)  // sawtooth
Tab46@global:i = ftgen(46, 0, 1024, 7, 0, 256, 1, 256, 0, 256, -1, 256, 0)  // triangle
Tab32@global:i = ftgen(32, 0, 512, 7, 0, 12, .99, 500, 0)
Tab33@global:i = ftgen(33, 0, 512, 7, 0, 1, 0, 49, .2, 90, .6, 40, .99, 25, .9, 45, .5, 50, .25, 50, .12, 50, .06, 50, .02, 62, 0)
Tab34@global:i = ftgen(34, 0, 512, 7, 0, 1, 0, 49, .2, 100, .6, 50, .99, 150, .2, 162, 0)
Tab35@global:i = ftgen(35, 0, 512, -7, 0, 1, 0, 49, .2, 200, .5, 100, .2, 162, 0)  // softer
Tab36@global:i = ftgen(36, 0, 512, 7, 0, 1, 0, 79, .5, 60, .5, 20, .99, 120, .4, 140, .6, 92, 0)
Tab37@global:i = ftgen(37, 0, 512, 7, 0, 1, 0, 149, .4, 200, .99, 50, .5, 50, .24, 62, 0)
Tab51@global:i = ftgen(51, 0, 513, 5, 1024, 512, 1)  // plucked
Tab52@global:i = ftgen(52, 0, 513, 5, 1, 12, 1024, 500, 1)  // percussive
Tab53@global:i = ftgen(53, 0, 513, 5, 1, 256, 1024, 256, 1)  // 50/50
Tab54@global:i = ftgen(54, 0, 513, 5, 1, 100, 250, 100, 500, 100, 750, 100, 1024, 112, 1)  // five steps
Tab55@global:i = ftgen(55, 0, 513, 5, 1, 100, 1024, 100, 1, 112, 1, 100, 1024, 100, 1)  // twin peaks
Tab56@global:i = ftgen(56, 0, 513, 5, 1, 1, 100, 20, 12, 1024, 400, 1)  // 1/5th delay
Tab57@global:i = ftgen(57, 0, 513, 5, 1, 1, 125, 20, 12, 1024, 375, 1)  // 1/4th delay
Tab58@global:i = ftgen(58, 0, 513, 5, 1, 500, 1024, 12, 1)  // reverse f52
Tab59@global:i = ftgen(59, 0, 513, 5, 1, 48, 1024, 300, 900, 164, 1)  // moderate

// accci:     01_01_1.orc
// synthesis: simple(01),
// basic instrument(01)
// general purpose(1)
// coded:     jpg 8/93

instr 1       // ****************************************************************
  dur:i = p3
  amp:i = p4
  fq1:i = p5
  if1:i = p6  // free choice of envelope
  if2:i = p7  // and waveform

  a2:a = oscili:a(amp, 1 / dur, if2)
  a1:a = oscili:a(a2, fq1, if1)
  outall a1
endin
</CsInstruments>
<CsScore>
// ACCCI: 01_01_1.SCO
// coded: jpg 8/93

// This instrument demonstrates a substantial number of
// different waveforms & envelopes

// GEN functions
// waveforms

// linear waveforms

// linear envelopes

// exponential envelopes: post-normalized (2**10)

// score
//                            wav   env
//  start idur iamp ifq1 if1 if2
i 1 0     2    .244 440  1   59  // carriers with percussive env
i 1 6     .    .    .    2   .
i 1 12    .    .    .    3   .
i 1 18    .    .    .    4   .
i 1 24    .    .    .    5   .
i 1 30    .    .    .    6   .
i 1 36    .    .    .    7   .
i 1 42    .    .    .    8   .
i 1 48    .    .    .    9   .

i 1 54 . . 220 10 .
i 1 60 . . .   11 .  // periodicity and pitch

i 1 66 . . . 41 .  // linear waveforms
i 1 72 . . . 42 .
i 1 78 . . . 43 .
i 1 84 . . . 44 .
i 1 90 . . . 45 .
i 1 96 . . . 46 .

s

i 1 10 2 .244 330 42 32  // linear envelopes
i 1 16 . .    .   .  33
i 1 22 . .    .   .  34
i 1 28 . .    .   .  35
i 1 34 . .    .   .  36
i 1 40 . .    .   .  37

s

i 1 10 2 .244 444 42 51  // exponential envelopes
i 1 16 . .    .   .  52
i 1 22 . .    .   .  53
i 1 28 . .    .   .  54
i 1 34 . .    .   .  55
i 1 40 . .    .   .  56
i 1 46 . .    .   .  57
i 1 52 . .    .   .  58
i 1 58 . .    .   .  59

e
</CsScore>
</CsoundSynthesizer>
