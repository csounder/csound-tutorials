<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-fractional-noise-modern.csd: Fractional Noise by Midpoints
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

opcode FracNoise_rec(it0:i, kx0:k, it1:i, kx1:k, kh:k, disp:k, kt:k, krand:k):k
  // helper function for FracNoise

  kout:k init 3.14
  idt:i = it1 - it0
  xnew:k = (kx0 + kx1) / 2 + disp * krand

  cggoto (idt > 1 / kr), recurse
  kout = xnew
  goto end

recurse:
  tmid:i = idt / 2 + it0

  ckgoto (kt > tmid), secondhalf
  kout = FracNoise_rec(it0, kx0, tmid, xnew, kh, disp * kh, kt, krand)
  kgoto end

secondhalf:
  kout = FracNoise_rec(tmid, xnew, it1, kx1, kh, disp * kh, kt, krand)

end:
  xout kout
endop

opcode FracNoise, k, iiikj
  // fractional noise at krate
  // uses mid-point displacement
  // ix0: initial value
  // it1: duration
  // ix1: final value
  // kh: 0 for a straight line, 1 for pink noise
  // idisp: maximum size of the displacement
  ix0:i, it1:i, ix1:i, kh:k, idisp:i xin

  kt:k = line:k(0, it1, it1)
  rand02:k = linrand:k(2)
  krand:k = rand02 - 1
  kdisp:k init idisp
  cggoto (idisp != -1), skipdefault
  kdisp = kh * (ix1 - ix0)
skipdefault:

  kout:k = FracNoise_rec(0, ix0, it1, ix1, kh, kdisp, kt, krand)
  xout kout

endop

instr 1
  // Define kcps as a frequency value that linearly declines
  // from 880 to 220. It declines over the period set by p3.
  cps:k = FracNoise(880, p3, 220, 0.2, 300)

  a1:a = oscil:a(0.61, cps, 1)
  outall a1
endin
</CsInstruments>
<CsScore>
// Table #1, a sine wave.

// Play Instrument #1 for two seconds.
i 1 0 2
e
</CsScore>
</CsoundSynthesizer>
