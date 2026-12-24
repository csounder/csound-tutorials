<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-mandel-modern.csd: Sound of the Mandelbrot Set
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 7, 1, 512, 1, 0, -1, 512, -1)

// Mandelbrot Set Orchestra
// by Hans Mikelson

instr 10

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)
  xtrace:k init p6
  ytrace:k init p7
  xstep:k init p8
  ystep:k init p9 * fqc / 55      // make scan area independent of frequency.
  lpmax:i = p10
  clk:k init 1
  out2:a init 0
  cntold:k init 0
  kdy:k init 1

  fco:k = linseg:k(200, dur * 0.3, 5000, dur * 0.2, 300, dur * 0.2, 1000, dur * 0.3, 10000)

  clkold:k = clk
  clk = oscil:k(1, fqc, 2)        // Clock
  dclick:k = linseg:k(0, 0.001, amp, dur - 0.002, amp, 0.001, 0)

  kcount:k = 0
  kx:k = 0
  ky:k = 0

mandloop:
  // iteration for calculating the mandelbrot set.

  kxx:k = kx * kx - ky * ky + xtrace
  kyy:k = 2 * kx * ky + ytrace
  kx = kxx
  ky = kyy
  kcount = kcount + 1

  if ((kx * kx + ky * ky < 4) && (kcount < lpmax)) goto mandloop

  // update the traces.
  ytrace = ytrace + ystep         // step in the y direction (i complex)

  if (clkold == clk) goto endif1  // clock time-out, reverse scan direction.

  kdy = -kdy
  ystep = kdy * ystep
  xtrace = xtrace + xstep

endif1:

  out1:a = kcount * dclick
  out2 = tone(out1, fco)
  cntold = kcount

  outs out2 / 32768, out2 / 32768
endin
</CsInstruments>
<CsScore>
// Mandelbrot Set Score
// by Hans Mikelson

// f1=Sine, f2= Square

// Waveform from the Mandelbrot set.
//   Sta Dur Amp Pitch XCorner YCorner XStep YStep MaxLoop
i 10 0   4.0 60  6.03  -0.8    -0.8    .002  .002  400
i 10 +   0.5 .   6.05  -0.6    -0.8    .0002 .002  400
i 10 .   0.5 .   6.07  -0.6    -0.8    .0002 .002  400
i 10 .   0.5 .   8.00  -0.6    -0.8    .0002 .002  400
i 10 +   2.0 50  6.03  -0.8    -0.7    .002  .002  400
i 10 .   2.0 50  6.03  -0.8    -0.6    .002  .002  400
i 10 .   2.0 50  6.03  -0.8    -0.5    .002  .002  400
</CsScore>
</CsoundSynthesizer>
