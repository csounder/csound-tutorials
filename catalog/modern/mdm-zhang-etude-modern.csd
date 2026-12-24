<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-zhang-etude-modern.csd: Noise and Strings
// Shengzheng Zhang. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

instr 128                                              // from instrument 128 and 134, for a mixture of a sine and filtered pluck

  anoise:a = rand:a(0.153)

  envs:k = madsr:k(0.1, 0.2, 0.8, 0.5)
  amp:i = 10000 * p5 / 127
  kcf:k = cpsmidinn(p4)                                // from midi to cps with 12 pb range

  kbw:k = kcf / 100
  filt:a = reson(anoise, kcf, kbw, 2)
  filtladd:a = reson(filt * 2, kcf * 2, kbw, 2)
  outs filtladd * envs / 1.5, filtladd * envs / 1.5
  resgn:i = 0.2                                        // resonance

  envp:k = madsr:k(0.01, 0.6, 0.8, 3)
  icf:i = cpsmidinn(p4)
  plk:a = pluck(envp * 0.305, icf * 2, icf * 2, 0, 1)  // one oct higher than sine
  cut:k = icf * 6                                      // cutoff from 6th harmonics
  abpf:a = butterbp(plk, cut, cut * 0.2)
  lpf:a = butterlp(plk, cut)
  mix:a = lpf + (abpf * resgn)
  outs mix, mix

endin

instr 129                                              // noise scape
  env:k = adsr:k(3, p3 - 3, 0.3, 1)
  amp:i = p4
  frq:i = 0.153
  cut:k = lfo:k(1, 0.3)
  anoise:a = rand:a(frq)
  filt:a = tone(anoise, 1000 + cut * 500)
  outs filt * env, filt * env

endin
</CsInstruments>
<CsScore>
i 129 0 14 4000
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 128 0   0.66 48 100
i 128 0.6 0.66 55 80
i 128 1.2 0.66 60 90
i 128 1.8 0.66 63 85
i 128 2.4 0.66 67 95
i 128 3   0.66 72 110
i 128 3.6 0.66 70 90
i 128 4.2 1.32 67 80
i 128 5.4 3    48 85
i 128 5.4 3    60 85
i 128 5.4 3    63 85
i 128 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
