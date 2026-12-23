<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3002-modern.csd: Sample and Hold
// Kim Cascone. From The Csound Book, CD-ROM chapter 30. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
ADSR@global:i  = ftgen(10, 0, 512, 7, 0, 50, 1, 50, .5, 300, .5, 112, 0)  // ADSR
Sine@global:i  = ftgen(11, 0, 2048, 10, 1)  // SINE
Clock@global:i = ftgen(14, 0, 512, 7, 1, 17, 1, 0, 0, 495)  // PULSE FOR THE S&H CLOCK
Pan@global:i   = ftgen(17, 0, 1024, 7, .5, 256, 1, 256, .5, 256, 0, 256, .5)  // TRIANGLE WITH OFFSET

grvbsig@global:a init 0            // to the reverb

instr 4                            // sample and hold
  krt:k = p6                       // this is the frq of the randh output & clk osc
  isd:i = p4                       // p4 holds the value of the seed of randh ug
  krn:k = randh:k(1000, krt, isd)  // noise input to s&h
  clk:k = oscil:k(100, krt, 14)    // kclk clocks the s&h -- F14 is a duty cycle wave
  ksh:k = samphold:k(krn, clk)
  a2:a = oscil:a(600 / 4096, ksh, 11) // sine osc controlled by s&h
  a3:a = oscil:a(a2, 1 / p3, 10)   // F10=ADSR -- A3 is the output
  kpan:k = oscil:k(1, 0.04, 17)
  sig1:a = a3 * kpan
  sig2:a = a3 * (1 - kpan)
  outch 1, sig1, 2, sig2
  grvbsig = grvbsig + (a3 * 0.2)
endin

instr 99                           // global reverb
  a1:a = reverb2(grvbsig, p4, p5)
  outch 1, a1, 2, a1
  grvbsig = 0
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  seed   x    clock
i 4    0     3    0.3    2.5  7
i 4    4     5    0.456  9    8.5
i 4    10    6    0.334  7    10
i 4    17    10   0.625  2    7
//ins  strt  dur  time  hfdiff
i 99   0     31   6     .2
</CsScore>
</CsoundSynthesizer>
