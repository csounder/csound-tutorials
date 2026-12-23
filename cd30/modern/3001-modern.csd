<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3001-modern.csd: Three Branches
// Kim Cascone. From The Csound Book, CD-ROM chapter 30. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Inharmonic@global:i = ftgen(3, 0, 512, 9, 10, 1, 0, 16, 1.5, 0, 22, 2, 0, 23, 1.5, 0)  // INHARMONIC WAVE
Sine4@global:i      = ftgen(4, 0, 512, 9, 1, 1, 0)  // SINE
Decay@global:i      = ftgen(8, 0, 512, 5, 256, 512, 1)  // EXPONENTIAL DECAY
ADSR@global:i       = ftgen(10, 0, 512, 7, 0, 50, 1, 50, .5, 300, .5, 112, 0)  // ADSR
Sine@global:i       = ftgen(11, 0, 2048, 10, 1)  // SINE
Pan@global:i        = ftgen(17, 0, 1024, 7, .5, 256, 1, 256, .5, 256, 0, 256, .5)  // TRIANGLE WITH OFFSET

grvbsig@global:a init 0                        // to the reverb

instr 1                                        // three branches: noise, ring modulation, low sine
  i1:i = p5 * 0.3
  i2:i = p4 * 0.98
  i3:i = 1 / p3
  i4:i = p5 * 0.6
  i5:i = p4
  freq1:k = p6
  freq2:k = p7
  amp2:k = p8
  // 1 - noise branch
  a1:a = randi:a(i4, p9)
  a1 = oscil:a(a1, i3, 10)
  a1 = oscil:a(a1, 3000, 11)                   // A1 is the noise output
  amp1:k = linen:k(amp2, p3 * 0.2, p3, p3 * 0.2)
  sig1:a = oscil:a(amp1, freq1, 11)            // amp is controlled by linen, freq is controlled by p6
  sig2:a = oscil:a(amp2, freq2, 3)             // amp is controlled by p8, freq is controlled by p7
  osc2:a = sig1 * sig2
  a2:a = osc2 * 0.085 / 8192                   // the output A2 is scaled
  k3:k = oscil:k(i4, i3, 8)                    // F8 = exp env
  a3:a = oscil:a(k3, i5, 4)                    // F4 = sine wave (lo res)
  a3 = a3 * 0.5                                // A3 provides the low sine tone
  amp:i = p8 * 0.4
  aout:a = a1 + a2 + a3
  kcf:k = linseg:k(0, p3 / 2, 850, p3 / 2, 0)  // this controls the filter frq
  kpan:k = oscil:k(1, 0.1, 17)                 // triangle with offset (0-1) controls panning
  alp:a = butterlp(aout, kcf)                  // three branches are mixed & fed through butterlp
  env:k = linen:k(amp, p3 * 0.8, p3, p3 * 0.2) // this is the main env on the output
  lpout:a = env * alp
  outch 1, lpout * kpan, 2, lpout * (1 - kpan) // stereo outs
  grvbsig = grvbsig + (lpout * 0.2)            // send .2 of the sig to rvb
endin

instr 99                                       // global reverb
  a1:a = reverb2(grvbsig, p4, p5)
  outch 1, a1, 2, a1
  grvbsig = 0
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  freq  amp     ring1  ring2  rmamp  noise
i 1    0     15   200   0.7324  60     134    50     70
i 1    12    15   100   0.7324  400    210    50     100
i 1    24    15   500   0.6104  500    450    50     1000
//ins  strt  dur  time  hfdiff
i 99   0     43   6     .2
</CsScore>
</CsoundSynthesizer>
