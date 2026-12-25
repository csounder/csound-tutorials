<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-self-generative-modern.csd: A Piece that Writes Itself
// Dennis van der Sanden. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 16
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1, 1)
Tab2@global:i = ftgen(2, 0, 4096, 10, 1, .75, .5, .4, .3, .2)

instr 10
  i_BPM:i = 110
  k_metro_whole:k = metro((i_BPM * 0.25) / 60)
  k_metro_half:k = metro((i_BPM * 0.5) / 60)
  k_metro_quarter:k = metro((i_BPM * 1.0) / 60)
  k_metro_eight:k = metro((i_BPM * 2.0) / 60)
  k_metro_sixteenth:k = metro((i_BPM * 4.0) / 60)

  if k_metro_whole == 1 then
  k_rand:k = random:k(0, 2)
  if k_rand > 1 then
  k_Dur:k = random:k(1, 3)
  k_Amp:k = random:k(0.3, 0.6)
  event "i", 5, 0, k_Dur, k_Amp            // trigger ney
  event "i", 6, 0, k_Dur, k_Amp            // trigger glnoi
  endif
  endif

  if k_metro_half == 1 then                // on metro beat generate value
  k_rand = random:k(0, 2)
  if k_rand > 0.25 then                    // probability 87.5% for half note
  k_Cps:k[] = fillarray:k(6.00, 6.03, 6.05, 6.07, 6.10)
  k_random:k = random:k(0, 5)
  k_choose_note:k = int(k_random)
  k_freq:k = k_Cps[k_choose_note]
  k_pitch:k = cpspch(k_freq)
  k_kick_pitch:k = expseg:k(130.81, 0.3, 65.41, 0.5, 32.70)
  k_Dur = random:k(1, 3)
  k_Amp = random:k(0.3, 0.6)
  // p1  p2   p3   p4        p5
  event "i", 1, 0, k_Dur, k_pitch, k_Amp   // trigger pluck
  event "i", 2, 0, 1, k_kick_pitch, k_Amp  // trigger kick
  endif
  endif

  if k_metro_quarter == 1 then
  k_rand = random:k(0, 2)
  if k_rand > 0.5 then                     // probability 75% for quarter
  k_Cps = fillarray:k(7.00, 7.03, 7.05, 7.07, 7.10)
  k_random = random:k(0, 5)
  k_choose_note = int(k_random)
  k_freq = k_Cps[k_choose_note]
  k_pitch = cpspch(k_freq)
  k_Dur = random:k(1, 3)
  k_dur_snare:k = random:k(0.1, 0.25)
  k_pitch_snare:k = expseg:k(261, 0.2, 65.41, 0.2, 32)
  k_Amp = random:k(0.3, 0.6)
  // p1 p2  p3  p4     p5
  event "i", 1, 0, k_Dur, k_pitch, k_Amp   // trigger pluck
  event "i", 3, 0, k_dur_snare, k_pitch_snare, k_Amp // trigger snare
  endif
  endif

  if k_metro_eight == 1 then
  k_rand = random:k(0, 2)
  if k_rand > 1 then                       // prob ~50%
  k_Cps = fillarray:k(8.00, 8.03, 8.05, 8.07, 8.10)
  k_random = random:k(0, 5)
  k_choose_note = int(k_random)
  k_freq = k_Cps[k_choose_note]
  k_pitch = cpspch(k_freq)
  k_Dur = random:k(1, 3)
  k_Amp = random:k(0.3, 0.6)
  event "i", 1, 0, k_Dur, k_pitch, k_Amp   // trigger pluck
  endif
  endif

  if k_metro_sixteenth == 1 then
  k_rand = random:k(0, 2)
  if k_rand > 1.5 then                     // prob ~25%
  kCps:k[] = fillarray:k(8.00, 8.03, 8.05, 8.07, 8.10)
  k_random = random:k(0, 5)
  k_choose_note = int(k_random)
  k_freq = kCps[k_choose_note]
  k_pitch = cpspch(k_freq)
  k_Dur = random:k(1, 3)
  k_Amp = random:k(0.3, 0.6)
  event "i", 1, 0, k_Dur, k_pitch, k_Amp   // trigger pluck
  event "i", 4, 0, k_Dur, k_pitch, k_Amp
  endif
  endif
endin

instr 11
  BPM:i = 110
  k_metro_half:k = metro((BPM * 0.5) / 60)
  k_metro_quarter:k = metro((BPM * 1.0) / 60)
  k_metro_eight:k = metro((BPM * 2.0) / 60)
  k_metro_sixteenth:k = metro((BPM * 4.0) / 60)

  if k_metro_half == 1 then                // on metro beat generate value
  k_rand:k = random:k(0, 2)
  if k_rand > 0.25 then                    // probability 87.5% for half note
  k_Cps:k[] = fillarray:k(6.00, 6.02, 6.03, 6.07, 6.08, 6.10)
  k_random:k = random:k(0, 5)
  k_choose_note:k = int(k_random)
  k_freq:k = k_Cps[k_choose_note]
  k_pitch:k = cpspch(k_freq)
  k_kick_pitch:k = expseg:k(130.81, 0.3, 65.41, 0.5, 32.70)
  k_Dur:k = random:k(1, 3)
  k_Amp:k = random:k(0.3, 0.6)
  // p1  p2   p3   p4        p5
  event "i", 1, 0, k_Dur, k_pitch, k_Amp   // trigger pluck
  event "i", 2, 0, 1, k_kick_pitch, k_Amp  // trigger kick
  endif
  endif

  if k_metro_quarter == 1 then
  k_rand = random:k(0, 2)
  if k_rand > 0.5 then                     // probability 75% for quarter
  k_Cps = fillarray:k(7.00, 7.02, 7.03, 7.07, 7.08, 7.10)
  k_random = random:k(0, 5)
  k_choose_note = int(k_random)
  k_freq = k_Cps[k_choose_note]
  k_pitch = cpspch(k_freq)
  k_Dur = random:k(1, 3)
  k_dur_snare:k = random:k(0.1, 0.25)
  k_pitch_snare:k = expseg:k(261, 0.2, 65.41, 0.2, 32)
  k_Amp = random:k(0.3, 0.6)
  // p1  p2  p3  p4     p5
  event "i", 1, 0, k_Dur, k_pitch, k_Amp   // trigger pluck
  event "i", 3, 0, k_dur_snare, k_pitch_snare, k_Amp // trigger snare
  endif
  endif

  if k_metro_eight == 1 then
  k_rand = random:k(0, 2)
  if k_rand > 1 then                       // prob ~50%
  k_Cps = fillarray:k(8.00, 8.02, 8.03, 8.07, 8.08, 8.10)
  k_random = random:k(0, 5)
  k_choose_note = int(k_random)
  k_freq = k_Cps[k_choose_note]
  k_pitch = cpspch(k_freq)
  k_Dur = random:k(1, 3)
  k_Amp = random:k(0.3, 0.6)
  event "i", 1, 0, k_Dur, k_pitch, k_Amp   // trigger pluck
  endif
  endif

  if k_metro_sixteenth == 1 then
  k_rand = random:k(0, 2)
  if k_rand > 1.5 then                     // prob ~25%
  k_Cps = fillarray:k(8.00, 8.02, 8.03, 8.07, 8.08, 8.10)
  k_random = random:k(0, 5)
  k_choose_note = int(k_random)
  k_freq = k_Cps[k_choose_note]
  k_pitch = cpspch(k_freq)
  k_Dur = random:k(1, 3)
  k_Amp = random:k(0.3, 0.6)
  event "i", 1, 0, k_Dur, k_pitch, k_Amp   // trigger pluck
  event "i", 4, 0, k_Dur, k_pitch, k_Amp   // trigger hat
  endif
  endif
endin

instr 1                                    // Pluck
  k_Env:k = linen:k(p5, 0.008, p3, 0.7)
  a_pluck:a = pluck(k_Env, p4, p4, 0, 1)
  a_LFO:a = oscil:a(1, 8)
  a_cutoff:a = 1000 + (a_LFO * 500)
  a_filtered:a = butterlp(a_pluck, a_cutoff)
  outs (a_filtered * 0.8) * 0.89, (a_filtered * 0.8) * 0.89
endin

instr 2                                    // kick
  k_env_fm_kick:k = linen:k(0.3, 0.008, p3, 0.7)
  k_env_osc_kick:k = linen:k(0.6, 0.008, p3, 0.7)
  k_env_noise_kick:k = linen:k(0.003, 0.008, p3, 0.7)
  k_env_pluck_kick:k = linen:k(0.2, 0.008, p3, 0.7)
  k_env_thump_kick:k = linen:k(0.5, 0.008, p3, 0.7)
  a_kick_fm_gen:a = foscil(k_env_fm_kick, p4, 1, 0.6, 0.3, 1)
  a_kick_osc_gen:a = oscil:a(k_env_osc_kick, p4, 1)
  a_kick_noise_gen:a = noise(k_env_noise_kick, -0.8)
  a_kick_pluck_gen:a = pluck(k_env_pluck_kick, p4, 65, 1, 3, 0.4)
  a_kick_thump_gen:a = oscil:a(k_env_thump_kick, 32.7, 1)
  a_kick_gen:a = a_kick_fm_gen + a_kick_osc_gen + a_kick_noise_gen + a_kick_pluck_gen + a_kick_thump_gen
  outs (a_kick_gen * 0.3) * 0.89, (a_kick_gen * 0.3) * 0.89
endin

instr 3                                    // snare
  k_env_pluck_snare:k = linen:k(0.25, 0.008, p3, 0.2)
  k_env_osc_snare:k = linen:k(0.1, 0.001, p3, 0.3)
  k_env_fm_snare:k = linen:k(0.2, 0.001, p3, 0.2)
  k_env_noise_snare:k = linen:k(0.2, 0.001, p3, 0.3)
  a_snare_low_gen:a = pluck(k_env_pluck_snare, 261.63, 130.81, 0, 3, 0.2)
  a_snare_mid_gen:a = pluck(k_env_pluck_snare, 1000, 300, 0, 3, 0.2)
  a_snare_osc_gen:a = oscil:a(k_env_osc_snare, p4, 2)
  a_snare_fm_gen:a = foscil(k_env_fm_snare, 650, 0.3, 0.8, 0.3, 2)
  a_snare_noise_gen:a = noise(k_env_noise_snare, 0.9)
  a_snare_gen:a = a_snare_low_gen + a_snare_mid_gen + a_snare_osc_gen + a_snare_fm_gen + a_snare_noise_gen
  outs (a_snare_gen * 0.4) * 0.89, (a_snare_gen * 0.4) * 0.89
endin

instr 4                                    // hat
  k_env_hat:k = linen:k(0.4, 0.008, p3, 0.7)
  k_env_osc_hat:k = linen:k(0.3, 0.001, p3, 0.3)
  a_hat_low_gen:a = pluck(k_env_hat, 261.63, 130.81, 0, 3, 0.2)
  a_hat_mid_gen:a = pluck(k_env_hat, 2093, 1046.5, 0, 3, 0.2)
  a_hat_gen:a = a_hat_low_gen + a_hat_mid_gen
  outs (a_hat_gen * 0.4) * 0.89, (a_hat_gen * 0.4) * 0.89
endin

instr 5                                    // sampled instrument
  k_amp_ney:k = linseg:k(0.8, 0.1, -1, 0.1, 0.8, 0.1, -1, 0.1, 0.8, 0.1, -1, 0.1, 0.8, 0.1, -1, 0.1, 0.8) // tremolo
  k_env_ney:k = linen:k(k_amp_ney, 0.001, p3, 0.2)
  a_ney_sample_r:a = soundin("stoneflute.aif")
  a_ney_sample_l:a = a_ney_sample_r
  outs (a_ney_sample_r * (0.3 * k_env_ney)) * 0.89, (a_ney_sample_l * (0.3 * k_env_ney)) * 0.89
endin

instr 6                                    // sampled instrument glnoi (csound coll)
  k_amp_glnoi:k = linseg:k(0.8, 0.05, -1, 0.05, 0.8, 0.05, -1, 0.05, 0.8, 0.05, -1, 0.05, 0.8, 0.05, -1, 0.05, 0.8) // fast tremolo
  k_env_glnoi:k = linen:k(k_amp_glnoi, 0.001, p3, 0.4)
  a_glnoi_sample_r:a, a_glnoi_sample_l:a soundin "backgroundNoise1.wav"
  outs (a_glnoi_sample_r * (0.3 * k_env_glnoi)) * 0.89, (a_glnoi_sample_l * (0.3 * k_env_glnoi)) * 0.89
endin
</CsInstruments>
<CsScore>
i 10 0      17.455
i 11 17.455 17.455
i 10 34.909 5.091
e
</CsScore>
</CsoundSynthesizer>
