<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-gauss-panner-modern.csd: Gaussian Impulses in Motion
// Peiman Khosravi. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

instr test

  kpan:k = linseg:k(0, 0.2, 0, 0.2, 2, 0.1, 0, 0.1, 2, 0.1, 0, 3, 0)
  amp:a = linseg:a(0, 0.2, 0, 1, 1, 0.1, 0, 0.1, 0.5, 0.1, 0)
  kpitch:k = linseg:k(20, 0.2, 405, 0.1, 400, 0.1, 431, 0.1, 300, 0.1, 410, 1, 400)
  // printk2 kpitch

  aout:a = gausstrig:a(10000, kpitch, 0.03)
  // kpan = kpan+1

  // printk2 kpan
  if kpan <= 1 then
  pan1:k = 1 - kpan
  else
  kpan2:k = kpan - 1
  endif

  prev1:k init 0
  new1:k = pan1
  if prev1 == 1 && new1 < 1 then
  zero1:k = 1
  reinit decay1
  endif
  prev1 = new1

  prev2:k init 0
  new2:k = kpan2
  if prev2 == 1 && new2 < 1 then
  zero2:k = 1
  reinit decay2
  endif
  prev2 = new2

  zero1 init 0

decay1:
  atrace1:a = expseg:a(1, 10, 0.000001)
  atrace1 = atrace1 * zero1
  rireturn

  zero2 init 0

decay2:
  atrace2:a = expseg:a(1, 10, 0.000001)
  atrace2 = atrace2 * zero2
  rireturn

  ktrace1:k = 1
  ktrace2:k = 1

  atrace1 = aout * atrace1 * ktrace1
  atrace2 = aout * atrace2 * ktrace2

  outL:a, outR:a pan2 aout * amp, kpan * 0.5, 2

  // printk2 kpan1
  // printk2 kpan2

  traceL:a = (atrace1 * (1 - pan1)) + (outL)
  traceR:a = (atrace2 * (1 - kpan2)) + (outR)

  outs traceL / 13653, traceR / 13653
  // outs aoutL, aoutR

endin
</CsInstruments>
<CsScore>
i "test" 0 30
</CsScore>
</CsoundSynthesizer>
