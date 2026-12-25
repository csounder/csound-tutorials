<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-gogins-mandelbrot-modern.csd: Mandelbrot Orbit
// Michael Gogins. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr = 48000
// ksmps = 128

alwayson "ReverbSC"
alwayson "MasterOutput"

connect "Plucked", "outleft", "ReverbSC", "inleft"
connect "Plucked", "outright", "ReverbSC", "inright"
connect "ReverbSC", "outleft", "MasterOutput", "inleft"
connect "ReverbSC", "outright", "MasterOutput", "inright"

g_Plucked_midi_dynamic_range@global:k = chnexport:k("gk_Plucked_midi_dynamic_range", 3)
g_Plucked_midi_dynamic_range init 30
g_Plucked_space_left_to_right@global:k = chnexport:k("gk_Plucked_space_left_to_right", 3)
g_Plucked_space_left_to_right init 0.5
g_Plucked_level@global:k = chnexport:k("gk_Plucked_level", 3)
g_Plucked_level init 0

g_Plucked_sine@global:i = ftgen(0, 0, 65537, 10, 1)

instr Plucked
  // Author: Michael Gogins
  i_instrument:i = p1
  i_time:i = p2
  // Make indefinite notes last no longer than the physical decay.
  i_physical_decay:i = 20
  if p3 == -1 then
  i_duration:i = i_physical_decay
  else
  i_duration = p3
  endif
  i_midi_key:i = p4
  i_midi_dynamic_range:i = i(g_Plucked_midi_dynamic_range)
  i_midi_velocity:i = p5                                  // * i_midi_dynamic_range / 127 + (63.5 - i_midi_dynamic_range / 2)
  i_midi_velocity = ((1 - (127 / (126 * sqrt(ampdb(i_midi_dynamic_range))) - 1 / 126)) / 127 * i_midi_velocity + 127 / (126 * sqrt(ampdb(i_midi_dynamic_range))) - 1 / 126)^2 // ampmidid
  k_space_front_to_back:k = p6
  if p7 == 0 then
  k_space_left_to_right:k = g_Plucked_space_left_to_right
  else
  k_space_left_to_right = p7
  endif
  k_space_bottom_to_top:k = p8
  i_phase:i = p9
  i_detune_cents:i = 1.5
  i_detune:i = i_detune_cents / 100
  i_frequency1:i = cpsmidinn(i_midi_key - i_detune)
  i_frequency2:i = cpsmidinn(i_midi_key)
  i_frequency3:i = cpsmidinn(i_midi_key + i_detune)
  // Adjust the following value until "overall amps" at the end of performance is about -6 dB.
  i_overall_amps:i = 26 - 70
  i_normalization:i = ampdb(-(i_overall_amps)) / 2
  i_amplitude:i = ampdb(i_midi_velocity) * i_normalization
  k_gain:k = ampdb(g_Plucked_level)
  signal1:a = wgpluck2(0.1, 1.0, i_frequency1, 0.25, 0.222)
  signal2:a = wgpluck2(0.1, 1.0, i_frequency2, 0.20, 0.223)
  signal3:a = wgpluck2(0.1, 1.0, i_frequency3, 0.23, 0.225)
  a_signal:a = (signal1 + signal2 + signal3)
  // As with most instruments that are based upon an impulse delivered to a
  // resonator, there are two envelopes, one for the physical decay with a
  // fixed release ending at zero, and one with a release segment to remove
  // clicks from the attack and release.
  // As with most software instruments that are modeled on an impulse exciting a
  // resonator, there should be two envelopes. The "physical" envelope must have a
  // fixed decay ending at zero.
  i_declick_minimum:i = 0.001
  i_attack:i = 0.001 / i_frequency2 + i_declick_minimum
  i_exponent:i = 7
  a_physical_envelope:a = transeg:a(0, i_attack, i_exponent, 1, i_physical_decay, -i_exponent, 0)
  // The de-clicking envelope must have attack and release segments that damp
  // artifacts in the signal. The duration of these segments depends on
  // the behavior of the instrument, and may vary as a function of frequency.
  i_declick_attack:i = i_attack
  i_declick_release:i = i_declick_minimum * 2
  // The end of the note must be extended _past_ the end of the release segment.
  xtratim 1
  a_declicking_envelope:a = cossegr:a(0, i_declick_attack, 1, i_duration, 1, i_declick_release, 0)
  // The envelope of the instrument is the product of the physical envelope times
  // the declicking envelope.
  a_envelope:a = a_physical_envelope * a_declicking_envelope
  // That envelope is then low-pass filtered to remove most discontinuities.
  a_filtered_envelope:a = tonex(a_envelope, 40, 4)
  a_signal = a_signal * i_amplitude * a_filtered_envelope * k_gain * 0.001

  a_out_left:a, a_out_right:a pan2 a_signal, k_space_left_to_right
  outleta "outleft", a_out_left
  outleta "outright", a_out_right

  // prints "%-24s i %9.4f t %9.4f d %9.4f k %9.4f v %9.4f p %9.4f #%3d\n", nstrstr(p1), p1, p2, p3, p4, p5, p7, active(p1)
endin

g_ReverbSC_feedback@global:k = chnexport:k("gk_ReverbSC_feedback", 3)
g_ReverbSC_wet@global:k = chnexport:k("gk_ReverbSC_wet", 3)
g_ReverbSC_delay_modulation@global:i = chnexport:i("gi_ReverbSC_delay_modulation", 3)
g_ReverbSC_frequency_cutoff@global:k = chnexport:k("gk_ReverbSC_frequency_cutoff", 3)

g_ReverbSC_feedback init 0.78
g_ReverbSC_wet init 0.5
g_ReverbSC_delay_modulation = 0.0075
g_ReverbSC_frequency_cutoff init 15000

instr ReverbSC
  g_ReverbSC_dry@global:k = 1.0 - g_ReverbSC_wet
  leftin:a init 0
  rightin:a init 0
  leftout:a init 0
  rightout:a init 0
  leftin = inleta("inleft")
  rightin = inleta("inright")
  leftout, rightout reverbsc leftin, rightin, g_ReverbSC_feedback, g_ReverbSC_frequency_cutoff, sr, g_ReverbSC_delay_modulation
  leftoutmix:a = leftin * g_ReverbSC_dry + leftout * g_ReverbSC_wet
  rightoutmix:a = rightin * g_ReverbSC_dry + rightout * g_ReverbSC_wet
  outleta "outleft", leftoutmix
  outleta "outright", rightoutmix
  // prints "%-24s i %9.4f t %9.4f d %9.4f k %9.4f v %9.4f p %9.4f #%3d\n", nstrstr(p1), p1, p2, p3, p4, p5, p7, active(p1)
endin

g_MasterOutput_level@global:k = chnexport:k("gk_MasterOutput_level", 3) // 0
gS_MasterOutput_filename@global:S = chnexport:S("gS_MasterOutput_filename", 3) // ""

g_MasterOutput_level init 0
gS_MasterOutput_filename init ""

instr MasterOutput
  left:a = inleta("inleft")
  right:a = inleta("inright")
  k_gain:k = ampdb(g_MasterOutput_level)
  // printks2 "Master gain: %f\n", k_gain
  amp:i = 1
  left = butterlp(left, 18000)
  right = butterlp(right, 18000)
  outs left * k_gain, right * k_gain
  // We want something that will play on my phone.
  i_amplitude_adjustment:i = ampdbfs(-3) / 32767
  i_filename_length:i = strlen(gS_MasterOutput_filename)
  if i_filename_length > 0 then
  // prints sprintf("Output filename: %s\n", gS_MasterOutput_filename)
  fout gS_MasterOutput_filename, 18, left * i_amplitude_adjustment, right * i_amplitude_adjustment
  endif
  // prints "%-24s i %9.4f t %9.4f d %9.4f k %9.4f v %9.4f p %9.4f #%3d\n", nstrstr(p1), p1, p2, p3, p4, p5, p7, active(p1)
endin

// Generates notes based on an orbit of a point in the Mandelbrot set.
// Points on the _boundary_ of the set orbit on a strange attractor.
// Points _near_ the boundary are attracted to a fixed point, or to
// infinity.

// Implements z <= z^2 + c.
opcode mandelbrot_orbit(k_z_r:k, k_z_i:k, k_c_r:k, k_c_i:k):(k, k)
  // a     b
  // c     d
  // z1z2 = (ac - bd) + i(ad + bc)
  k_z1_r:k = k_z_r * k_z_r - k_z_i * k_z_i
  k_z1_i:k = k_z_r * k_z_i + k_z_i * k_z_r
  k_z1_r = k_z1_r + k_c_r
  k_z1_i = k_z1_i + k_c_i
  xout k_z1_r, k_z1_i
endop

// p4 is the real (or x) coordinate of the point, and
// p5 is the imaginary (or y) coordinate of the point.

instr MandelbrotOrbit
  k_c_r:k init p4
  k_c_i:k init p5
  k_z_r:k init 0
  k_z_i:k init 0
  k_z1_r:k init 0
  k_z1_c:k init 0
  i_interval:i = 4
  k_iteration:k init 0
  k_trigger:k = metro(i_interval)
  if k_trigger == k(1) then
  k_iteration += 1
  k_z1_r, k_z1_i:k mandelbrot_orbit k_z_r, k_z_i, k_c_r, k_c_i
  k_z_r = k_z1_r
  k_z_i = k_z1_i
  // println "iteration: %4d kk_z_r: %9.4f kk_z_i: %9.4f", k_iteration, kk_z_r, kk_z_i
  k_instrument:k = 1
  k_time:k = 0
  k_duration:k = 1.5 / i_interval
  k_key_1:k = floor(60 + k_z_r * 30)
  k_key_2:k = floor(60 + k_z_i * 30)
  schedulek k_instrument, k_time, k_duration, k_key_1, 70, 0, 0.25
  schedulek k_instrument, k_time, k_duration, k_key_2, 70, 0, 0.75
  endif
endin
</CsInstruments>
<CsScore>
i "MandelbrotOrbit" 1  15 -.55 .44
i "MandelbrotOrbit" 20 15 .3   .4
i "MandelbrotOrbit" 40 15 .3   .1
</CsScore>
</CsoundSynthesizer>
