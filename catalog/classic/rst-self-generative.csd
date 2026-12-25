<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-self-generative.csd: A Piece that Writes Itself
; Dennis van der Sanden. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         16
nchnls    =         2
0dbfs     =         1

          instr     10
i_BPM     =         110
k_metro_whole metro     (i_BPM * 0.25) / 60
k_metro_half metro     (i_BPM * 0.5) / 60
k_metro_quarter metro     (i_BPM * 1.0) / 60
k_metro_eight metro     (i_BPM * 2.0) / 60
k_metro_sixteenth metro     (i_BPM * 4.0) / 60

          if k_metro_whole == 1 then
k_rand    random    0, 2
          if k_rand > 1 then
k_Dur     random    1, 3
k_Amp     random    0.3, 0.6
          event     "i", 5, 0, k_Dur, k_Amp                     ; trigger ney
          event     "i", 6, 0, k_Dur, k_Amp                     ; trigger glnoi
          endif
          endif

          if k_metro_half == 1 then                             ; on metro beat generate value
k_rand    random    0, 2
          if k_rand > 0.25 then                                 ; probability 87.5% for half note
k_Cps[]   fillarray 6.00, 6.03, 6.05, 6.07, 6.10
k_random  random    0, 5
k_choose_note =         int(k_random)
k_freq    =         k_Cps[k_choose_note]
k_pitch   =         cpspch(k_freq)
k_kick_pitch expseg    130.81, 0.3, 65.41, 0.5, 32.70
k_Dur     random    1, 3
k_Amp     random    0.3, 0.6
; p1  p2   p3   p4        p5
          event     "i", 1, 0, k_Dur, k_pitch, k_Amp            ; trigger pluck
          event     "i", 2, 0, 1, k_kick_pitch, k_Amp           ; trigger kick
          endif
          endif

          if k_metro_quarter == 1 then
k_rand    random    0, 2
          if k_rand > 0.5 then                                  ; probability 75% for quarter
k_Cps[]   fillarray 7.00, 7.03, 7.05, 7.07, 7.10
k_random  random    0, 5
k_choose_note =         int(k_random)
k_freq    =         k_Cps[k_choose_note]
k_pitch   =         cpspch(k_freq)
k_Dur     random    1, 3
k_dur_snare random    .1, .25
k_pitch_snare expseg    261, 0.2, 65.41, .2, 32
k_Amp     random    0.3, 0.6
; p1 p2  p3  p4     p5
          event     "i", 1, 0, k_Dur, k_pitch, k_Amp            ; trigger pluck
          event     "i", 3, 0, k_dur_snare, k_pitch_snare, k_Amp ; trigger snare
          endif
          endif

          if k_metro_eight == 1 then
k_rand    random    0, 2
          if k_rand > 1 then                                    ; prob ~50%
k_Cps[]   fillarray 8.00, 8.03, 8.05, 8.07, 8.10
k_random  random    0, 5
k_choose_note =         int(k_random)
k_freq    =         k_Cps[k_choose_note]
k_pitch   =         cpspch(k_freq)
k_Dur     random    1, 3
k_Amp     random    0.3, 0.6
          event     "i", 1, 0, k_Dur, k_pitch, k_Amp            ; trigger pluck
          endif
          endif

          if k_metro_sixteenth == 1 then
k_rand    random    0, 2
          if k_rand > 1.5 then                                  ; prob ~25%
kCps[]    fillarray 8.00, 8.03, 8.05, 8.07, 8.10
k_random  random    0, 5
k_choose_note =         int(k_random)
k_freq    =         kCps[k_choose_note]
k_pitch   =         cpspch(k_freq)
k_Dur     random    1, 3
k_Amp     random    0.3, 0.6
          event     "i", 1, 0, k_Dur, k_pitch, k_Amp            ; trigger pluck
          event     "i", 4, 0, k_Dur, k_pitch, k_Amp
          endif
          endif
          endin

          instr     11
iBPM      =         110
k_metro_half metro     (iBPM * 0.5) / 60
k_metro_quarter metro     (iBPM * 1.0) / 60
k_metro_eight metro     (iBPM * 2.0) / 60
k_metro_sixteenth metro     (iBPM * 4.0) / 60

          if k_metro_half == 1 then                             ; on metro beat generate value
k_rand    random    0, 2
          if k_rand > 0.25 then                                 ; probability 87.5% for half note
k_Cps[]   fillarray 6.00, 6.02, 6.03, 6.07, 6.08, 6.10
k_random  random    0, 5
k_choose_note =         int(k_random)
k_freq    =         k_Cps[k_choose_note]
k_pitch   =         cpspch(k_freq)
k_kick_pitch expseg    130.81, 0.3, 65.41, 0.5, 32.70
k_Dur     random    1, 3
k_Amp     random    0.3, 0.6
; p1  p2   p3   p4        p5
          event     "i", 1, 0, k_Dur, k_pitch, k_Amp            ; trigger pluck
          event     "i", 2, 0, 1, k_kick_pitch, k_Amp           ; trigger kick
          endif
          endif

          if k_metro_quarter == 1 then
k_rand    random    0, 2
          if k_rand > 0.5 then                                  ; probability 75% for quarter
k_Cps[]   fillarray 7.00, 7.02, 7.03, 7.07, 7.08, 7.10
k_random  random    0, 5
k_choose_note =         int(k_random)
k_freq    =         k_Cps[k_choose_note]
k_pitch   =         cpspch(k_freq)
k_Dur     random    1, 3
k_dur_snare random    .1, .25
k_pitch_snare expseg    261, 0.2, 65.41, .2, 32
k_Amp     random    0.3, 0.6
; p1  p2  p3  p4     p5
          event     "i", 1, 0, k_Dur, k_pitch, k_Amp            ; trigger pluck
          event     "i", 3, 0, k_dur_snare, k_pitch_snare, k_Amp ; trigger snare
          endif
          endif

          if k_metro_eight == 1 then
k_rand    random    0, 2
          if k_rand > 1 then                                    ; prob ~50%
k_Cps[]   fillarray 8.00, 8.02, 8.03, 8.07, 8.08, 8.10
k_random  random    0, 5
k_choose_note =         int(k_random)
k_freq    =         k_Cps[k_choose_note]
k_pitch   =         cpspch(k_freq)
k_Dur     random    1, 3
k_Amp     random    0.3, 0.6
          event     "i", 1, 0, k_Dur, k_pitch, k_Amp            ; trigger pluck
          endif
          endif

          if k_metro_sixteenth == 1 then
k_rand    random    0, 2
          if k_rand > 1.5 then                                  ; prob ~25%
k_Cps[]   fillarray 8.00, 8.02, 8.03, 8.07, 8.08, 8.10
k_random  random    0, 5
k_choose_note =         int(k_random)
k_freq    =         k_Cps[k_choose_note]
k_pitch   =         cpspch(k_freq)
k_Dur     random    1, 3
k_Amp     random    0.3, 0.6
          event     "i", 1, 0, k_Dur, k_pitch, k_Amp            ; trigger pluck
          event     "i", 4, 0, k_Dur, k_pitch, k_Amp            ; trigger hat
          endif
          endif
          endin

          instr     1                                           ; Pluck
k_Env     linen     p5, 0.008, p3, 0.7
a_pluck   pluck     k_Env, p4, p4, 0, 1
a_LFO     oscil     1, 8
a_cutoff  =         1000+ (a_LFO * 500)
a_filtered butterlp  a_pluck, a_cutoff
          outs      (a_filtered * 0.8)*.89, (a_filtered * 0.8)*.89
          endin

          instr     2                                           ; kick
k_env_fm_kick linen     .3, 0.008, p3, 0.7
k_env_osc_kick linen     .6, 0.008, p3, 0.7
k_env_noise_kick linen     .003, 0.008, p3, 0.7
k_env_pluck_kick linen     .2, 0.008, p3, 0.7
k_env_thump_kick linen     .5, 0.008, p3, 0.7
a_kick_fm_gen foscil    k_env_fm_kick, p4, 1, .6, .3, 1
a_kick_osc_gen oscil     k_env_osc_kick, p4, 1
a_kick_noise_gen noise     k_env_noise_kick, -.8
a_kick_pluck_gen pluck     k_env_pluck_kick, p4, 65, 1, 3, .4
a_kick_thump_gen oscil     k_env_thump_kick, 32.7, 1
a_kick_gen =         a_kick_fm_gen + a_kick_osc_gen + a_kick_noise_gen + a_kick_pluck_gen + a_kick_thump_gen
          outs      (a_kick_gen * 0.3)*.89, (a_kick_gen * 0.3)*.89
          endin

          instr     3                                           ; snare
k_env_pluck_snare linen     .25, 0.008, p3, 0.2
k_env_osc_snare linen     .1, 0.001, p3, 0.3
k_env_fm_snare linen     .2, 0.001, p3, 0.2
k_env_noise_snare linen     .2, 0.001, p3, 0.3
a_snare_low_gen pluck     k_env_pluck_snare, 261.63, 130.81, 0, 3, 0.2
a_snare_mid_gen pluck     k_env_pluck_snare, 1000, 300, 0, 3, 0.2
a_snare_osc_gen oscil     k_env_osc_snare, p4, 2
a_snare_fm_gen foscil    k_env_fm_snare, 650, .3, .8, .3, 2
a_snare_noise_gen noise     k_env_noise_snare, .9
a_snare_gen =         a_snare_low_gen + a_snare_mid_gen + a_snare_osc_gen + a_snare_fm_gen + a_snare_noise_gen
          outs      (a_snare_gen * 0.4)*.89, (a_snare_gen * 0.4)*.89
          endin

          instr     4                                           ; hat
k_env_hat linen     .4, 0.008, p3, 0.7
k_env_osc_hat linen     .3, 0.001, p3, 0.3
a_hat_low_gen pluck     k_env_hat, 261.63, 130.81, 0, 3, 0.2
a_hat_mid_gen pluck     k_env_hat, 2093, 1046.5, 0, 3, 0.2
a_hat_gen =         a_hat_low_gen + a_hat_mid_gen
          outs      (a_hat_gen * 0.4)*.89, (a_hat_gen * 0.4)*.89
          endin

          instr     5                                           ; sampled instrument
k_amp_ney linseg    .8, 0.1, -1, .1, .8, .1, -1, .1, .8, 0.1, -1, .1, .8, .1, -1, .1, .8 ; tremolo
k_env_ney linen     k_amp_ney, .001, p3, .2
a_ney_sample_r soundin   "stoneflute.aif"
a_ney_sample_l =         a_ney_sample_r
          outs      (a_ney_sample_r * (0.3 * k_env_ney))*.89, (a_ney_sample_l * (0.3 * k_env_ney))*.89
          endin

          instr     6                                           ; sampled instrument glnoi (csound coll)
k_amp_glnoi linseg    .8, 0.05, -1, .05, .8, .05, -1, .05, .8, 0.05, -1, .05, .8, .05, -1, .05, .8 ; fast tremolo
k_env_glnoi linen     k_amp_glnoi, .001, p3, .4
a_glnoi_sample_r, a_glnoi_sample_l soundin   "backgroundNoise1.wav"
          outs      (a_glnoi_sample_r * (0.3 * k_env_glnoi))*.89, (a_glnoi_sample_l * (0.3 * k_env_glnoi))*.89
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1 1
f 2 0 4096 10 1 .75 .5 .4 .3 .2

i 10 0      17.455
i 11 17.455 17.455
i 10 34.909 5.091
e
</CsScore>
</CsoundSynthesizer>
