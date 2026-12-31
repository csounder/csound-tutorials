<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// vsd-allpass-reverb-modern.csd: Virtual Sound: Reverb from Allpass Filters
// Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Modern (Csound 7) style.
// From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

grev@global:a init 0

instr 1  // plucked notes for the reverb
  amp:i = ampdb(p4)
  a1:a = pluck(amp, cpspch(p5), cpspch(p5), 0, 1)
  env:k = linen:k(1, 0.002, p3, 0.05)
  outs ((a1 * env * 0.5) / 5851)*0.525, ((a1 * env * 0.5) / 5851)*0.525
  grev = grev + a1 * env * p6
endin

instr 99
  // garev = input signal
  // irevt=riverberation time

  a1:a = alpass(grev, 5, 0.04996)
  a2:a = alpass(a1 * 0.72, 5, 0.05465)
  a3:a = alpass(a2 * 0.961, 5, 0.02418)
  outl:a = alpass(a3 * 0.649, 5, 0.01785)
  outr:a = alpass(a3 * 0.646, 5, 0.01795)
  outs (outl / 5851)*0.525, (outr / 5851)*0.525
  grev = 0
endin
</CsInstruments>
<CsScore>
//   score written for this library
i 1  0.0   .25     78  8.00 .3
i 1  1.1   .25     78  8.04 .3
i 1  2.2   .25     78  8.07 .3
i 1  3.3   .25     78  9.00 .3
i 1  4.4   .25     78  7.09 .3
i 1  5.5   .25     78  8.05 .3
i 99 0     13
</CsScore>
</CsoundSynthesizer>
