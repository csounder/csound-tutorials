<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// vsd-tap-reverb-modern.csd: Virtual Sound: Reverb from One Delay Line
// Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Modern (Csound 7) style.
// From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

ga1@global:a init 0

instr 1                                 // plucked notes for the reverb
  amp:i = ampdbfs(p4)
  a1:a = pluck(amp, cpspch(p5), cpspch(p5), 0, 1)
  env:k = linen:k(1, 0.002, p3, 0.05)
  outall a1 * env * 0.5
  ga1 = ga1 + a1 * env * p6
endin

instr 99
  // the input signal is ga1
  feed:a init 0                         // init feedback variable
  loop:i = 1
  ar:a delayr 0.2                       // delay line must be larger then the actual
  // delay times in the deltapi below

  ar1:a = deltapi(0.063 * loop)
  ar2:a = deltapi(0.071 * loop)
  ar3:a = deltapi(0.107 * loop)
  ar4:a = deltapi(0.129 * loop)
  delayw ga1 + feed
  feed = (ar1 + ar2 + ar3 + ar4) * 0.2  // sum up the reflected signals
  // and feed them back to the delay
  aout:a = ar + ar1 + ar2 + ar3 + ar4
  outall aout
  ga1 = 0
endin
</CsInstruments>
<CsScore>
//   score written for this library
i 1  0.0   .25     1.4 8.00 .3
i 1  1.1   .25     1.4 8.04 .3
i 1  2.2   .25     1.4 8.07 .3
i 1  3.3   .25     1.4 9.00 .3
i 1  4.4   .25     1.4 7.09 .3
i 1  5.5   .25     1.4 8.05 .3
i 99 0     10
</CsScore>
</CsoundSynthesizer>
