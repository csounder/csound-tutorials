<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-acoustic-drum-model-modern.csd: Drum with Head, Shell and Room
// Joshua Moore. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Initialize the global variables.

gtriangle@global:i = ftgen(0, 0, 1024, 7, 0, 256, 1, 512, -1, 256, 0)

instr 1
  setksmps 1
  // MAIN CONTROLS - Edit these values directly (all 0-1 range)
  head_material:i = 0.3                    // Sl 1, 0 to 1
  beater_material:i = 0.3                  // Sl 2, 0 to 1
  shell_depth:i = 0.5                      // Sl 3, 0 to 1
  shell_wood:i = 0.4                       // Sl 4, 0 to 1
  head_tension:i = 0.6                     // Sl 5, 0 to 1
  hit_force1:i = 0.007                     // Sl 6, 0 to 1
  hit_force:i = hit_force1 * 100
  room_size:i = 0.4                        // Sl 7, 0 to 1
  modulation_rate:i = 0.2                  // Sl 8, 0 to 1
  dur:i = 0.5                              // Note duration in seconds

  // MIX CONTROLS - Volume levels for each component
  beater_volume:i = 2                      // 0=off, 1=full - Beater attack/click volume
  shell_volume:i = 0.7                     // 0=off, 1=full - Shell cavity resonance volume
  room_volume:i = 0.2                      // 0=off, 1=full - Room reverb volume

  // MIDI control
  velocity:i = p5 / 127
  midi_note:i = p4                         // MIDI note number
  ipitch:i = (midi_note - 36) / 48         // Map MIDI notes 36-84 to 0-1 pitch range

  // kick drum frequency setup
  fund_freq:i = 35 + (ipitch * 50)         // 35-85Hz range controlled by cpsmidinn(p4)

  // hit envelope
  hit_env:k = expseg:k(1, 0.002, 0.8, 0.008, 0.4, 0.02, 0.15, 0.08, 0.05, 0.15, 0.01, dur - 0.285, 0.001)

  // TRIANGLE WAVE MODULATION SOURCE (a-rate)
  imod_freq:i = 0.5 + modulation_rate * 4.5 // 0.5Hz to 5Hz modulation rate
  amod_triangle:a = oscili:a(0.1, imod_freq, gtriangle) // Triangle wave modulation

  // 2-operator FM synthesis as impulse generator
  mod_freq_base:i = fund_freq * (2 + beater_material * 6)
  kmod_freq:k = mod_freq_base * (1 + hit_env * 0.5)

  // ihit_force controls FM modulation depth (how much modulator modulates carrier)
  mod_index_max:i = hit_force * 15         // Hit force = FM modulation amount
  mod_index:k = mod_index_max * hit_env * hit_env

  icar_freq:i = fund_freq
  kcar_freq:k = icar_freq * (1 + hit_env * 0.1)

  // FEEDBACK SYSTEM (also affected by hit force)
  feedback_amount:i = 0.1 + hit_force * 0.4 // Hit force affects feedback too
  mod_fb_env:a = expseg:a(1, 0.001, 0.8, 0.005, 0.3, 0.01, 0.1, 0.02, 0.05, dur - 0.038, 0.001)
  feedback:k = feedback_amount * mod_fb_env

  // FM synthesis with feedback
  mod_osc:a = oscili:a(mod_index, kmod_freq, -1)
  mod_delayed:a = delay(mod_osc, 1 / sr)
  mod_with_fb:a = mod_osc + mod_delayed * feedback

  carrier:a = oscili:a(hit_env, kcar_freq + mod_with_fb, -1)
  harm_gen:a = carrier * mod_with_fb * 0.1

  // BEATER ATTACK ENHANCEMENT (now volume controlled)
  beater_click_freq:i = 2500 + beater_material * 1500
  click_env:k = expseg:k(1, 0.001, 0.6, 0.003, 0.2, 0.006, 0.05, 0.02, 0.001, dur - 0.03, 0.001)
  click_osc:a = oscili:a(click_env * beater_material * beater_volume, beater_click_freq, -1)

  // Combine FM synthesis output - PRIMARY EXCITATION
  fm_impulse:a = carrier + harm_gen + click_osc * 0.3

  // separate acoustic spaces approach
  // Based on research: Each space (membrane, shell, room) needs its own reverb system
  // All sounds mixed to simulate listening from the FRONT of the kick drum

  // SPACE 1: MEMBRANE RESONANCE (8-comb reverb system)
  // Material characteristics
  head_damping:i = (head_material < 0.25) ? 0.8 : (head_material < 0.5) ? 0.3 : (head_material < 0.75) ? 0.15 : 0.9

  // Initialize membrane reverb filter variables
  memb_filt1:a init 0
  memb_filt2:a init 0
  memb_filt3:a init 0
  memb_filt4:a init 0
  memb_filt5:a init 0
  memb_filt6:a init 0
  memb_filt7:a init 0
  memb_filt8:a init 0

  // Membrane-specific delay times (based on membrane modes)
  imemb_del1:i = 1 / fund_freq             // Fundamental
  imemb_del2:i = 1 / (fund_freq * 2.295)   // First overtone
  imemb_del3:i = 1 / (fund_freq * 3.598)   // Second overtone
  imemb_del4:i = 1 / (fund_freq * 4.888)   // Third overtone
  imemb_del5:i = imemb_del1 * 0.8          // Coupling mode 1
  imemb_del6:i = imemb_del2 * 0.9          // Coupling mode 2
  imemb_del7:i = imemb_del3 * 0.7          // Coupling mode 3
  imemb_del8:i = imemb_del4 * 0.85         // Coupling mode 4

  // Membrane reverb parameters
  memb_feedback:k = (0.4 + head_tension * 0.4) * (1 - head_damping * 0.4)
  memb_lpfreq:k = 1200 + head_material * 2000

  // Convert triangle wave to k-rate for membrane modulation
  kmod_triangle:k = downsamp(amod_triangle)

  // Membrane space random modulation
  memb1:k = randi:k(0.0008, 2.1, 0.1)
  memb1 = memb1 + kmod_triangle * 0.0006
  memb2:k = randi:k(0.0009, 2.7, 0.3)
  memb2 = memb2 + kmod_triangle * 0.0004
  memb3:k = randi:k(0.0011, 3.2, 0.5)
  memb3 = memb3 + kmod_triangle * 0.0007
  memb4:k = randi:k(0.0007, 1.8, 0.7)
  memb4 = memb4 + kmod_triangle * 0.0005
  memb5:k = randi:k(0.0006, 2.9, 0.2)
  memb5 = memb5 + kmod_triangle * 0.0008
  memb6:k = randi:k(0.0012, 1.5, 0.6)
  memb6 = memb6 + kmod_triangle * 0.0003
  memb7:k = randi:k(0.0010, 3.5, 0.4)
  memb7 = memb7 + kmod_triangle * 0.0006
  memb8:k = randi:k(0.0005, 2.3, 0.8)
  memb8 = memb8 + kmod_triangle * 0.0009

  // Membrane scattering junction
  memb_pj:a = 0.25 * (memb_filt1 + memb_filt2 + memb_filt3 + memb_filt4 + memb_filt5 + memb_filt6 + memb_filt7 + memb_filt8)

  // Membrane reverb delay lines
  dum1:a delayr 1
  amemb_del1:a = deltap3(imemb_del1 + memb1)
  delayw fm_impulse * 0.8 + memb_pj - memb_filt1

  dum2:a delayr 1
  amemb_del2:a = deltap3(imemb_del2 + memb2)
  delayw fm_impulse * 0.6 + memb_pj - memb_filt2

  dum3:a delayr 1
  amemb_del3:a = deltap3(imemb_del3 + memb3)
  delayw fm_impulse * 0.4 + memb_pj - memb_filt3

  dum4:a delayr 1
  amemb_del4:a = deltap3(imemb_del4 + memb4)
  delayw fm_impulse * 0.3 + memb_pj - memb_filt4

  dum5:a delayr 1
  amemb_del5:a = deltap3(imemb_del5 + memb5)
  delayw fm_impulse * 0.25 + memb_pj - memb_filt5

  dum6:a delayr 1
  amemb_del6:a = deltap3(imemb_del6 + memb6)
  delayw fm_impulse * 0.2 + memb_pj - memb_filt6

  dum7:a delayr 1
  amemb_del7:a = deltap3(imemb_del7 + memb7)
  delayw fm_impulse * 0.15 + memb_pj - memb_filt7

  dum8:a delayr 1
  amemb_del8:a = deltap3(imemb_del8 + memb8)
  delayw fm_impulse * 0.1 + memb_pj - memb_filt8

  // Membrane lowpass filters
  memb_filt1 = tone(amemb_del1 * memb_feedback, memb_lpfreq)
  memb_filt2 = tone(amemb_del2 * memb_feedback, memb_lpfreq)
  memb_filt3 = tone(amemb_del3 * memb_feedback, memb_lpfreq)
  memb_filt4 = tone(amemb_del4 * memb_feedback, memb_lpfreq)
  memb_filt5 = tone(amemb_del5 * memb_feedback, memb_lpfreq)
  memb_filt6 = tone(amemb_del6 * memb_feedback, memb_lpfreq)
  memb_filt7 = tone(amemb_del7 * memb_feedback, memb_lpfreq)
  memb_filt8 = tone(amemb_del8 * memb_feedback, memb_lpfreq)

  // Membrane space output (mix odd/even for stereo)
  membrane_L:a = 0.4 * (memb_filt1 + memb_filt3 + memb_filt5 + memb_filt7)
  membrane_R:a = 0.4 * (memb_filt2 + memb_filt4 + memb_filt6 + memb_filt8)

  // SPACE 2: SHELL CAVITY RESONANCE (8-comb reverb system)
  // Shell material characteristics
  shell_damping_factor:i = (shell_wood < 0.25) ? 0.02 : (shell_wood < 0.5) ? 0.025 : (shell_wood < 0.75) ? 0.035 : 0.028
  shell_depth_m:i = (12 + shell_depth * 8) * 0.0254

  // Initialize shell reverb filter variables
  shell_filt1:a init 0
  shell_filt2:a init 0
  shell_filt3:a init 0
  shell_filt4:a init 0
  shell_filt5:a init 0
  shell_filt6:a init 0
  shell_filt7:a init 0
  shell_filt8:a init 0

  // Shell-specific delay times (based on air cavity modes)
  air_fund:i = 343 / (2 * shell_depth_m)
  ishell_del1:i = 1 / air_fund             // Air cavity fundamental
  ishell_del2:i = 1 / (air_fund * 2)       // Air cavity 2nd harmonic
  ishell_del3:i = 1 / (air_fund * 3)       // Air cavity 3rd harmonic
  ishell_del4:i = 1 / (air_fund * 4)       // Air cavity 4th harmonic
  ishell_del5:i = ishell_del1 * 1.3        // Shell coupling mode 1
  ishell_del6:i = ishell_del2 * 1.4        // Shell coupling mode 2
  ishell_del7:i = ishell_del3 * 1.2        // Shell coupling mode 3
  ishell_del8:i = ishell_del4 * 1.5        // Shell coupling mode 4

  // Shell reverb parameters (ishell_depth controls decay time in seconds)
  shell_decay_time:i = 0.2 + shell_depth * 1.8 // 0.2 to 2.0 seconds decay
  shell_feedback:k = exp(-2.2 / (shell_decay_time * sr / ksmps)) // RT60 calculation
  shell_lpfreq:k = 800 + shell_wood * 1500

  // Shell space random modulation
  shell1:k = randi:k(0.0006, 1.9, 0.15)
  shell1 = shell1 + kmod_triangle * 0.0004
  shell2:k = randi:k(0.0008, 2.4, 0.35)
  shell2 = shell2 + kmod_triangle * 0.0007
  shell3:k = randi:k(0.0007, 3.1, 0.55)
  shell3 = shell3 + kmod_triangle * 0.0005
  shell4:k = randi:k(0.0009, 1.7, 0.75)
  shell4 = shell4 + kmod_triangle * 0.0008
  shell5:k = randi:k(0.0005, 2.8, 0.25)
  shell5 = shell5 + kmod_triangle * 0.0003
  shell6:k = randi:k(0.0011, 1.3, 0.65)
  shell6 = shell6 + kmod_triangle * 0.0006
  shell7:k = randi:k(0.0008, 3.6, 0.45)
  shell7 = shell7 + kmod_triangle * 0.0009
  shell8:k = randi:k(0.0004, 2.2, 0.85)
  shell8 = shell8 + kmod_triangle * 0.0007

  // Shell input (fed by membrane output)
  shell_input:a = (membrane_L + membrane_R) * 0.6

  // Shell scattering junction
  shell_pj:a = 0.25 * (shell_filt1 + shell_filt2 + shell_filt3 + shell_filt4 + shell_filt5 + shell_filt6 + shell_filt7 + shell_filt8)

  // Shell reverb delay lines
  dum9:a delayr 1
  ashell_del1:a = deltap3(ishell_del1 + shell1)
  delayw shell_input + shell_pj - shell_filt1

  dum10:a delayr 1
  ashell_del2:a = deltap3(ishell_del2 + shell2)
  delayw shell_input + shell_pj - shell_filt2

  dum11:a delayr 1
  ashell_del3:a = deltap3(ishell_del3 + shell3)
  delayw shell_input + shell_pj - shell_filt3

  dum12:a delayr 1
  ashell_del4:a = deltap3(ishell_del4 + shell4)
  delayw shell_input + shell_pj - shell_filt4

  dum13:a delayr 1
  ashell_del5:a = deltap3(ishell_del5 + shell5)
  delayw shell_input + shell_pj - shell_filt5

  dum14:a delayr 1
  ashell_del6:a = deltap3(ishell_del6 + shell6)
  delayw shell_input + shell_pj - shell_filt6

  dum15:a delayr 1
  ashell_del7:a = deltap3(ishell_del7 + shell7)
  delayw shell_input + shell_pj - shell_filt7

  dum16:a delayr 1
  ashell_del8:a = deltap3(ishell_del8 + shell8)
  delayw shell_input + shell_pj - shell_filt8

  // Shell lowpass filters
  shell_filt1 = tone(ashell_del1 * shell_feedback, shell_lpfreq)
  shell_filt2 = tone(ashell_del2 * shell_feedback, shell_lpfreq)
  shell_filt3 = tone(ashell_del3 * shell_feedback, shell_lpfreq)
  shell_filt4 = tone(ashell_del4 * shell_feedback, shell_lpfreq)
  shell_filt5 = tone(ashell_del5 * shell_feedback, shell_lpfreq)
  shell_filt6 = tone(ashell_del6 * shell_feedback, shell_lpfreq)
  shell_filt7 = tone(ashell_del7 * shell_feedback, shell_lpfreq)
  shell_filt8 = tone(ashell_del8 * shell_feedback, shell_lpfreq)

  // Shell space output (now volume controlled)
  shell_L:a = 0.35 * (shell_filt1 + shell_filt3 + shell_filt5 + shell_filt7) * shell_volume
  shell_R:a = 0.35 * (shell_filt2 + shell_filt4 + shell_filt6 + shell_filt8) * shell_volume

  // SPACE 3: ROOM ACOUSTICS (8-comb reverb system)
  // Initialize room reverb filter variables
  room_filt1:a init 0
  room_filt2:a init 0
  room_filt3:a init 0
  room_filt4:a init 0
  room_filt5:a init 0
  room_filt6:a init 0
  room_filt7:a init 0
  room_filt8:a init 0

  // Room-specific delay times (based on room dimensions)
  room_factor:i = 1 + room_size * 4
  iroom_del1:i = 0.019 * room_factor       // Room length mode
  iroom_del2:i = 0.025 * room_factor       // Room width mode
  iroom_del3:i = 0.013 * room_factor       // Room height mode
  iroom_del4:i = 0.031 * room_factor       // Room diagonal mode
  iroom_del5:i = 0.022 * room_factor       // Room coupling mode 1
  iroom_del6:i = 0.028 * room_factor       // Room coupling mode 2
  iroom_del7:i = 0.016 * room_factor       // Room coupling mode 3
  iroom_del8:i = 0.034 * room_factor       // Room coupling mode 4

  // Room reverb parameters (iroom_size controls decay time in seconds)
  room_decay_time:i = 0.5 + room_size * 4.5 // 0.5 to 5.0 seconds decay
  room_feedback:k = exp(-2.2 / (room_decay_time * sr / ksmps)) // RT60 calculation
  room_lpfreq:k = 1500 + room_size * 2000

  // Room space random modulation
  room1:k = randi:k(0.0003, 0.8, 0.1)
  room1 = room1 + kmod_triangle * 0.0002
  room2:k = randi:k(0.0004, 1.2, 0.3)
  room2 = room2 + kmod_triangle * 0.0003
  room3:k = randi:k(0.0005, 0.9, 0.5)
  room3 = room3 + kmod_triangle * 0.0004
  room4:k = randi:k(0.0002, 1.5, 0.7)
  room4 = room4 + kmod_triangle * 0.0001
  room5:k = randi:k(0.0006, 0.7, 0.2)
  room5 = room5 + kmod_triangle * 0.0005
  room6:k = randi:k(0.0003, 1.1, 0.6)
  room6 = room6 + kmod_triangle * 0.0002
  room7:k = randi:k(0.0004, 1.3, 0.4)
  room7 = room7 + kmod_triangle * 0.0003
  room8:k = randi:k(0.0005, 0.6, 0.8)
  room8 = room8 + kmod_triangle * 0.0004

  // Room input (combined membrane and shell output)
  room_input:a = (membrane_L + membrane_R + shell_L + shell_R) * 0.25

  // Room scattering junction
  room_pj:a = 0.25 * (room_filt1 + room_filt2 + room_filt3 + room_filt4 + room_filt5 + room_filt6 + room_filt7 + room_filt8)

  // Room reverb delay lines
  dum17:a delayr 1
  aroom_del1:a = deltap3(iroom_del1 + room1)
  delayw room_input + room_pj - room_filt1

  dum18:a delayr 1
  aroom_del2:a = deltap3(iroom_del2 + room2)
  delayw room_input + room_pj - room_filt2

  dum19:a delayr 1
  aroom_del3:a = deltap3(iroom_del3 + room3)
  delayw room_input + room_pj - room_filt3

  dum20:a delayr 1
  aroom_del4:a = deltap3(iroom_del4 + room4)
  delayw room_input + room_pj - room_filt4

  dum21:a delayr 1
  aroom_del5:a = deltap3(iroom_del5 + room5)
  delayw room_input + room_pj - room_filt5

  dum22:a delayr 1
  aroom_del6:a = deltap3(iroom_del6 + room6)
  delayw room_input + room_pj - room_filt6

  dum23:a delayr 1
  aroom_del7:a = deltap3(iroom_del7 + room7)
  delayw room_input + room_pj - room_filt7

  dum24:a delayr 1
  aroom_del8:a = deltap3(iroom_del8 + room8)
  delayw room_input + room_pj - room_filt8

  // Room lowpass filters
  room_filt1 = tone(aroom_del1 * room_feedback, room_lpfreq)
  room_filt2 = tone(aroom_del2 * room_feedback, room_lpfreq)
  room_filt3 = tone(aroom_del3 * room_feedback, room_lpfreq)
  room_filt4 = tone(aroom_del4 * room_feedback, room_lpfreq)
  room_filt5 = tone(aroom_del5 * room_feedback, room_lpfreq)
  room_filt6 = tone(aroom_del6 * room_feedback, room_lpfreq)
  room_filt7 = tone(aroom_del7 * room_feedback, room_lpfreq)
  room_filt8 = tone(aroom_del8 * room_feedback, room_lpfreq)

  // Room space output (now volume controlled)
  room_L:a = 0.25 * (room_filt1 + room_filt3 + room_filt5 + room_filt7) * room_volume
  room_R:a = 0.25 * (room_filt2 + room_filt4 + room_filt6 + room_filt8) * room_volume

  // FRONT-OF-KICK MIXING - All sounds positioned as heard from kick drum front
  // Individual component volumes now controlled separately
  // Membrane: Direct sound from front of drum (always present as fundamental)
  // Shell: Sound emanating from shell + port hole (volume controlled)
  // Room: Ambient space around entire drum (volume controlled)

  dry_level:k = 0.7 - (room_volume * 0.3)  // Room volume affects dry/wet balance
  wet_level:k = 0.2 + (room_volume * 0.4)

  final_L:a = (membrane_L * 1.0 + shell_L) * dry_level + room_L * wet_level
  final_R:a = (membrane_R * 1.0 + shell_R) * dry_level + room_R * wet_level

  // final frequency shaping
  final_L = butterhp(final_L, 25)
  final_R = butterhp(final_R, 25)

  // Gentle boost in fundamental range
  low_boost_L:a = final_L + butterlp(final_L, 80) * 0.2
  low_boost_R:a = final_R + butterlp(final_R, 80) * 0.2

  // FINAL OUTPUT with hit envelope and velocity control
  out_L:a = low_boost_L * hit_env * velocity
  out_R:a = low_boost_R * hit_env * velocity

  outs out_L * 14, out_R * 14
endin
</CsInstruments>
<CsScore>
// p4 = MIDI key (the size of the drum), p5 = velocity
i 1 0    .6 36 120
i 1 0.5  .6 48 90
i 1 0.75 .6 48 70
i 1 1    .6 60 100
i 1 1.5  .6 36 110
i 1 1.75 .6 36 80
i 1 2    .6 72 100
i 1 2.25 .6 60 90
i 1 2.5  .6 48 100
i 1 3    .6 36 127
i 1 3.25 .6 72 90
i 1 3.5  .6 60 90
i 1 3.75 .6 48 100
i 1 4    .6 36 127
e 6
</CsScore>
</CsoundSynthesizer>
