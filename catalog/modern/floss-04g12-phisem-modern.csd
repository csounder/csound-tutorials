<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04g12-phisem-modern.csd: Things That Shake
// Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1  // tambourine
  Amp:i = p4
  Dettack:i = 0.01
  Num:i = p5
  Damp:i = p6
  MaxShake:i = 0
  Freq:i = p7
  Freq1:i = p8
  Freq2:i = p9
  Sig:a = tambourine(Amp, Dettack, Num, Damp, MaxShake, Freq, Freq1, Freq2)
  outall Sig
endin

instr 2  // bamboo
  Amp:i = p4
  Dettack:i = 0.01
  Num:i = p5
  Damp:i = p6
  MaxShake:i = 0
  Freq:i = p7
  Freq1:i = p8
  Freq2:i = p9
  Sig:a = bamboo(Amp, Dettack, Num, Damp, MaxShake, Freq, Freq1, Freq2)
  outall Sig
endin

instr 3  // sleighbells
  Amp:i = p4
  Dettack:i = 0.01
  Num:i = p5
  Damp:i = p6
  MaxShake:i = 0
  Freq:i = p7
  Freq1:i = p8
  Freq2:i = p9
  Sig:a = sleighbells(Amp, Dettack, Num, Damp, MaxShake, Freq, Freq1, Freq2)
  outall Sig
endin
</CsInstruments>
<CsScore>
// p4 = amp.
// p5 = number of timbrels
// p6 = damping
// p7 = freq (main)
// p8 = freq 1
// p9 = freq 2

// tambourine
i 1 0 1 0.1  32 0.47 2300 5600 8100
i 1 + 1 0.1  32 0.47 2300 5600 8100
i 1 + 2 0.1  32 0.75 2300 5600 8100
i 1 + 2 0.05 2  0.75 2300 5600 8100
i 1 + 1 0.1  16 0.65 2000 4000 8000
i 1 + 1 0.1  16 0.65 1000 2000 3000
i 1 8 2 0.01 1  0.75 1257 2653 6245
i 1 8 2 0.01 1  0.75 673  3256 9102
i 1 8 2 0.01 1  0.75 314  1629 4756

b 10

// bamboo
i 2 0 1 0.4 1.25 0.0  2800 2240 3360
i 2 + 1 0.4 1.25 0.0  2800 2240 3360
i 2 + 2 0.4 1.25 0.05 2800 2240 3360
i 2 + 2 0.2 10   0.05 2800 2240 3360
i 2 + 1 0.3 16   0.01 2000 4000 8000
i 2 + 1 0.3 16   0.01 1000 2000 3000
i 2 8 2 0.1 1    0.05 1257 2653 6245
i 2 8 2 0.1 1    0.05 1073 3256 8102
i 2 8 2 0.1 1    0.05 514  6629 9756

b 20

// sleighbells
i 3 0 1 0.7 1.25 0.17 2500 5300 6500
i 3 + 1 0.7 1.25 0.17 2500 5300 6500
i 3 + 2 0.7 1.25 0.3  2500 5300 6500
i 3 + 2 0.4 10   0.3  2500 5300 6500
i 3 + 1 0.5 16   0.2  2000 4000 8000
i 3 + 1 0.5 16   0.2  1000 2000 3000
i 3 8 2 0.3 1    0.3  1257 2653 6245
i 3 8 2 0.3 1    0.3  1073 3256 8102
i 3 8 2 0.3 1    0.3  514  6629 9756
e
</CsScore>
</CsoundSynthesizer>
