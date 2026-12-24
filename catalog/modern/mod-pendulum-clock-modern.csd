<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-pendulum-clock-modern.csd: Spinning Pendulum around a Clock
// Takahiko Tsuchiya. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Spinning Pendulum around Clock v01
// Takahiko Tsuchiya, Summer 2011
// Please be warned that the scanned synth in this piece is not completely stable.
// Your headphones / speakers may explode.

// global variables
gtempo@global:i = 20
grvbl@global:a init 0
grvbr@global:a init 0
gdlyl@global:a init 0
gdlyr@global:a init 0
turnon 21
turnon 22

// f-tables
gnitp@global:i = ftgen(1, 0, 128, 7, 0, 64, 1, 64, 0)
gntvl@global:i = ftgen(2, 0, 128, -7, 0, 128, 0)
gmass@global:i = ftgen(3, 0, 128, -7, 1, 128, 1)
gcntf@global:i = ftgen(4, 0, 128, -7, 0, 128, 2)
gdamp@global:i = ftgen(5, 0, 128, -7, 1, 128, 1)
gtrjc@global:i = ftgen(6, 0, 128, -5, 0.001, 128, 128)
gspmt1@global:i = ftgen(7, 0, 16384, -23, "128-string")
gspmt2@global:i = ftgen(8, 0, 16384, -23, "128-stringcircular")
gsine@global:i = ftgen(9, 0, 4096, 10, 1)
gsaw@global:i = ftgen(10, 0, 4096, 7, -1, 4096, 1)
gbisq@global:i = ftgen(11, 0, 512, 7, -1, 256, -1, 0, 1, 256, 1)

// instruments
instr 1999       // the end
  event_i "e", 0, 45
endin

instr 1          // scanned synth harm voices
  rate:i = rnd(0.05) + 0.005
  mass:k = 2
  stfev:k = expseg:k(1, rnd(0.3), rnd(1), rnd(1) + 10, 2)
  stiff:k = 0.1  // irate*kmass*kstfev
  cntrf:k = 0.1  // irate*kmass*rnd(1)
  damp:k = -0.01
  left:i = 0.1
  right:i = 0.5
  kx:k = 0
  ky:k = 0
  ain:a = a(0)
  disp:i = 0
  scanu 1, rate, 2, 3, 7, 4, 5, mass, stiff, cntrf, damp, left, right, kx, ky, ain, disp, 1
  scanu 1, rate, 2, 3, 8, 4, 5, mass, stiff, cntrf, damp, left, right, kx, ky, ain, disp, 2

  iamp:i = ampdbfs(0)
  aenv:k = madsr:k(2, 0, 1, 0.5)
  ampsc:i = p6
  kamp:k = iamp * aenv * ampsc
  frq1:i = cpspch(p4)
  frq2:i = cpspch(p5)
  dur:i = (p3 * 60 / gtempo / 2) / 2 - 0.2
  transit:i = p3 * 60 / gtempo * 0.02
  lfoamp:k = 0.2
  klfo:k = oscil:k(lfoamp, 0.5, 9)
  frq:k = expseg:k(frq1, dur, frq1, transit, frq2, dur, frq2)
  sig1:a = scans(kamp, frq + klfo, 6, 1)
  sig2:a = scans(kamp, frq + klfo, 6, 2)

  lpfqcnt:i = 400 + rnd(100)
  lpev:k = madsr:k(1, 0.5, 0.7, 1)
  lpflw:k = p4 - 7
  lplfo:k = oscil:k(0.1, 0.15, 9)
  lpfrq:k = lpfqcnt * lpev * lpflw * (lplfo + 1)
  sig1 = butlp(sig1, lpfrq)
  sig2 = butlp(sig2, lpfrq)
  sig1 = butlp(sig1, lpfrq)
  sig2 = butlp(sig2, lpfrq)

  brfrq:k = 450
  brbd:k = 600
  sig1 = butbr(sig1, brfrq, brbd)
  sig2 = butbr(sig2, brfrq, brbd)

  ipan:i = rnd(1)
  kpan:k = expseg:k(ipan, p3 * 60 / gtempo, 1 - ipan)
  sig1 = clip(sig1, 0, 32767)
  sig2 = clip(sig2, 0, 32767)
  outs sig1 * kpan, sig2 * (1 - kpan)

  dlysnd:i = 0.8
  gdlyl = gdlyl + (sig1 * dlysnd)
  gdlyr = gdlyr + (sig2 * dlysnd)
  rvbsnd:i = 0.9
  grvbl = grvbl + (sig1 * rvbsnd)
  grvbr = grvbr + (sig2 * rvbsnd)
endin

instr 4          // bass
  kgain:k = ampdbfs(-30)
  ampenv:k = madsr:k(8, 0, 1, 8)
  alfo:k = oscil:k(0.3, 0.1, 9)
  amp:k = kgain * ampenv * (alfo + 1)
  frq:i = cpspch(p4)
  detune:i = 1.005
  sig1:a = oscil:a(amp, frq / detune, 10)
  sig2:a = oscil:a(amp, frq * detune, 10)
  sig3:a = oscil:a(amp, frq / 2, 9)
  sig1 = sig1 + sig3
  sig2 = sig2 + sig3

  lpfq:i = 450
  lpev:k = madsr:k(1.5, 0.5, 0.7, 1)
  sig1 = butlp(sig1, lpfq * lpev)
  sig2 = butlp(sig2, lpfq * lpev)
  sig1 = butlp(sig1, lpfq * lpev)
  sig2 = butlp(sig2, lpfq * lpev)

  sig1 = clip(sig1, 0, 32767)
  sig2 = clip(sig2, 0, 32767)
  outs sig1, sig2

  dlysnd:i = 0.8
  gdlyl = gdlyl + (sig1 * dlysnd)
  gdlyr = gdlyr + (sig2 * dlysnd)
  rvbsnd:i = 0.8
  grvbl = grvbl + (sig1 * rvbsnd)
  grvbr = grvbr + (sig2 * rvbsnd)
endin

// effects
instr 21         // delay
  lpt:i = 60 / gtempo * 0.1 // delay time (cycle)
  rvbt:i = 10    // feedback
  dly1:a = comb(gdlyl, rvbt, lpt)
  dly2:a = comb(gdlyr, rvbt, lpt)
  dly1 = clip(dly1, 0, 32767)
  dly2 = clip(dly2, 0, 32767)
  outs dly1, dly2
  gdlyl = 0
  gdlyr = 0

  sndrvb:i = 0
  grvbl = grvbl + (dly1 * sndrvb)
  grvbr = grvbr + (dly2 * sndrvb)
endin

instr 22         // verb
  rvb1:a, rvb2:a freeverb grvbl, grvbr, 0.95, 0.1
  rvb1 = clip(rvb1, 0, 32767)
  rvb2 = clip(rvb2, 0, 32767)
  outs rvb1, rvb2
  grvbl = 0
  grvbr = 0
endin
</CsInstruments>
<CsScore>
// f0 99
t 0 20  // BPM

// dur pitch1 pitch2 amp
i 1 0 0  8.12 8.11 0
i . + .
i . . 2  .    .    .5
i . . 1  .    .    .8
i . . 1  .    .    <
i . . 2  .    .    1
i . . 3  .    .    <
i . . 5
i . . 8
i . . 13 .    .    .5
i . . 8  .    .    <
i . . 5
i . . 3
i . . 2  8.11 8.12
i . . 1  .    .    1
i . . 1  .    .    <
i . . 2
i . . 3
i . . 5
i . . 8
i . . 13 .    .    .6

i 1 0 0  8.07 8.08 0
i . + .
i . . 5  .    .    .06
i . . 3  .    .    <
i . . 2
i . . 1  .    .    .7
i . . 1  .    .    <
i . . 2
i . . 3  .    .    .9
i . . 5  .    .    <
i . . 8
i . . 13 .    .    .5
i . . 8  8.08 8.07 <
i . . 5
i . . 3
i . . 2
i . . 1  .    .    1
i . . 1
i . . 2
i . . 3
i . . 5
i . . 8

i 1 0 0  8.04 8.03 0
i . + .
i . . 13 .    .    .6
i . . 8  .    .    <
i . . 5
i . . 3
i . . 2
i . . 1  .    .    .9
i . . 1  .    .    <
i . . 2
i . . 3
i . . 5  .    .    .5
i . . 8  .    .    <
i . . 13 9.03 9.04 .7
i . . 8  .    .    <
i . . 5
i . . 3
i . . 2  .    .    .9
i . . 1
i . . 1
i . . 2
i . . 3

i 4    0 0  1.00
i .    + .
i .    . 11 7.12
i .    . .  7.08
i .    . .  7.04
i .    . .  6.12
i .    . .  6.08
i .    . .  6.04
i .    . .  6.00
i 1999 0 45  // stops after 45 seconds
</CsScore>
</CsoundSynthesizer>
