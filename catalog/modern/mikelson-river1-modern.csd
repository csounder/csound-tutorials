<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-river1-modern.csd: Down by the River
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// down by the river
// by hans mikelson

// p4 amps are here doubled
// guitar
instr 1

  block2:a init 0
  block3:a init 0

  amp:k = linseg:k(0.0, 0.015, p4 * 2, p3 - 0.065, p4 * 2, 0.05, 0.0)
  blk:a = pluck(amp, p5, p5, 0, 1)

  block2 = blk - block3 + 0.99 * block2  // this is a DC blocking filter
  block3 = blk                           // used to prevent drift away from
  sig:a = block2                         // zero.

  af1:a = reson(sig, 110, 80)
  af2:a = reson(sig, 220, 80)
  af3:a = reson(sig, 440, 80)

  balnc:a = balance(0.8 * af1 + af2 + 0.4 * af3 + 0.4 * sig, sig)

  outall balnc
endin

// hammer/pull
instr 2
  amp:k = linseg:k(0.0, 0.015, p4 * 2, p3 - 0.065, p4 * 2, 0.05, 0.0)
  freq:k = linseg:k(p5, p7 * p3, p5, 0.005, p6, (1 - p7) * p3 - 0.005, p6)
  sig:a = pluck(amp, freq, p5, 0, 1)
  af1:a = reson(sig, 110, 80)
  af2:a = reson(sig, 220, 100)
  af3:a = reson(sig, 440, 80)
  aout:a = balance(0.6 * af1 + af2 + 0.6 * af3 + 0.4 * sig, sig)
  outall aout
endin

// harmonics
instr 3
  amp:k = linseg:k(0.0, 0.015, p4 * 2, p3 - 0.035, p4 * 2, 0.02, 0.0)
  sig:a = pluck(amp, p5, p5, 0, 6)
  outall sig
endin
</CsInstruments>
<CsScore>
// DOWN BY THE RIVER
// BY HANS MIKELSON
//  Start Dur Volume Pitch
i 1 0     0.4 .244   61.735
i 1 0.2   0.4 .305   246.94
i 1 0.4   0.4 .      329.63
i 1 0.6   0.4 .      103.83
i 1 0.8   0.4 .      493.88
i 1 1     0.4 .      329.63
i 1 1.2   0.4 .244   61.735
i 1 1.4   0.4 .305   123.47
i 1 1.6   0.4 .244   61.735
i 1 1.8   0.4 .305   246.94
i 1 2     0.4 .      329.63
i 1 2.2   0.4 .      103.83
i 1 2.4   0.4 .      311.13
i 1 2.6   0.4 .      246.94
i 1 2.8   0.4 .244   61.735
i 1 3     0.4 .305   329.63
i 1 3.2   0.4 .      103.83
i 1 3.4   0.4 .      311.13
i 1 3.6   0.4 .      329.63
i 1 3.8   0.4 .      103.83
i 1 4     0.4 .      493.88
i 1 4.2   0.4 .      369.99
i 1 4.4   0.4 .244   61.735
i 1 4.6   0.4 .      123.47
i 1 4.8   0.4 .      61.735
i 1 5     0.4 .305   415.3
i 1 5.2   0.4 .      329.63
i 1 5.4   0.4 .244   61.735
i 1 5.6   0.4 .      123.47
i 1 5.8   0.4 .244   61.735
i 1 6     0.2 .305   246.94
i 1 6.2   0.2 .      329.63

e
</CsScore>
</CsoundSynthesizer>
