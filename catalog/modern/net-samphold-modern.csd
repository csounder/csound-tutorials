<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-samphold-modern.csd: Sample and Hold
// Kim Cascone. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab10@global:i = ftgen(10, 0, 512, 7, 0, 50, 1, 50, .5, 300, .5, 112, 0)  // ADSR
Tab11@global:i = ftgen(11, 0, 2048, 10, 1)  // SINEWAVE HI-RES
Tab14@global:i = ftgen(14, 0, 512, 7, 1, 17, 1, 0, 0, 495)  // PULSE FOR S&H CLK OSC
Tab17@global:i = ftgen(17, 0, 1024, 7, .5, 256, 1, 256, .5, 256, 0, 256, .5)  // TRIANGLE WITH OFFSET

// cascone.orc

// reverb initialization

grvbsig@global:a init 0

// delay initialization

gsig@global:a init 0

// instrument 4 - sample & hold

instr 4

  krt:k = p6                        // krt is the frq of randh output & clk osc
  isd:i = p4                        // isd holds the value of the seed for randh
  krnd:k = randh:k(1000, krt, isd)  // noise input to s&h
  clk:k = oscil:k(100, krt, 14)     // f14 is a duty cycle wave
  ksh:k = samphold:k(krnd, clk)     // S&H
  a2:a = oscil:a(0.458, ksh, 11)
  a3:a = oscil:a(a2, 1 / p3, 10)    // F10=ADSR-A3 is the output

  kpan:k = oscil:k(1, 0.04, 17)

  sig1:a = a3 * kpan
  sig2:a = a3 * (1 - kpan)

  outs sig1, sig2

  grvbsig = grvbsig + (a3 * 0.2)

endin

// instr 99 - global reverb

instr 99

  a1:a = reverb2(grvbsig, p4, p5)
  outs a1, a1

  grvbsig = 0

endin
</CsInstruments>
<CsScore>
// SAMPHOLD.SCO

// REVERB
//   INST STRT DUR DLTIME
i 99 0    20   2.6 .6

// SAMPLE & HOLD
//  STRT DUR ISEED AMP CLK
i 4 0    3   .3    2.5 7
i 4 5    5   .456  9   8.5
i 4 11   6   .334  7   10
i 4 18   10  .625  2   7
</CsScore>
</CsoundSynthesizer>
