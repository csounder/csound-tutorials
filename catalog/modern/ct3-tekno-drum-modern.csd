<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-tekno-drum-modern.csd: Techno Bass Drum
// René Nyffenegger. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4097, 10, 1)

instr 1
  p3 = 0.3
  i_len:i = 0.3
  i_frq_start:i = 200
  i_frq_end:i = 20

  i_pow_amp:i = 5
  i_pow_frq:i = 0.4

  i_pow_sig:i = 0.7

  phase:k = phasor:k(1 / i_len)

  amp:k = pow:k(phase, i_pow_amp)
  amp = 1 - amp

  frq:k = pow:k(phase, i_pow_frq)
  frq = (i_frq_start - i_frq_end) * (1 - frq) + i_frq_end

  ksig:k = oscili:k(amp, frq, 1)

  if ksig < 0 goto neg

  ksig = pow:k(ksig, i_pow_sig)

  goto out
neg:

  ksig = pow:k(-ksig, i_pow_sig)
  ksig = -ksig

out:
  asig:a = upsamp(ksig)
  outall asig * 0.85
endin
</CsInstruments>
<CsScore>
t0 150

i 1 0 1
i 1 1 1
i 1 2 1
i 1 3 1
i 1 4 1
i 1 5 1
i 1 6 1
</CsScore>
</CsoundSynthesizer>
