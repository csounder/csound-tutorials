<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-beat-mangler-modern.csd: Beat Mangler X
// Jacob Joaquin. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 7, 1, 8192, 0)
Tab2@global:i = ftgen(2, 0, 8192, 7, 1, 4096, 0, 4096, 0)
Tab3@global:i = ftgen(3, 0, 8192, 7, 1, 8192, 1)

// Table numbers for loop samples

// Initial global sample information
gbit@global:i = 0
gchnls@global:i = 0
glength@global:i = 0
gisr@global:i = 0
gsize@global:i = 0

// Random seed. A value of 0 will use the system clock.
seed 0

instr 1
  gS_sample@global:S = p4         // File name of loop
  size:i = p5                     // Size of sample to use. 1 = full sample, 0.5 = half
  offset:i = p6                   // Sample start offset. 0 = start, 0.5 = half way in

  // Get sample properties
  gbit = filebit(gS_sample)       // Bit rate
  gchnls = filenchnls(gS_sample)  // Number of channels
  glength = filelen(gS_sample)    // Length in seconds
  offset = glength * offset       // Offset of sample
  glength = glength * size        // Adjust length to user
  // specified size
  gisr = filesr(gS_sample)        // Sample rate
  gsize = 2^ceil(logbtwo(glength * gisr)) // Table size
  glength_s@global:i = glength * gisr // Length in samples

  temp:i = ftgen(100, 0, gsize, 1, gS_sample, 0, 4, 1)

  // Load sample into a table
  if gchnls == 1 then
  temp = ftgen(101, 0, gsize, 1, gS_sample, offset, 4, 1)
  else
  temp = ftgen(101, 0, gsize, 1, gS_sample, offset, 4, 2)
  endif

  turnoff
endin

instr 2
  dur:i = p3                      // Duration
  amp:i = p4                      // Amplitude
  res:i = p5                      // Resolution of mangler, number of steps
  env_fn:i = p6                   // Step envelope shape from function table
  step_odds:i = p7                // Odds the step will be chosen at random (0..1)
  stutter_min:i = p8              // Min number of stutters per stutter
  stutter_max:i = p9              // Max number of stutters per stutter
  stutter_odds:i = p10            // Odds that new step will stutter (0..1)

  // Initialize values
  step:k init 0
  stutter:k init 1
  stutter2:k init 1
  step_counter:k init 0

  // Master phasor
  aphasor:a = phasor:a(1 / dur)   // Master
  astepper:a = (aphasor * res) % 1 // Step phasor, synced to master

  // Trigger new steps.
  kstepper:k = downsamp(astepper)
  ktrigger:k = trigger(kstepper, 0.5, 1)

  // Set conditions of new step
  if ktrigger == 1 then
  // Keep track of current step
  step_counter = step_counter + 1

  // Random step
  step = step_counter
  krandom:k = random:k(0, 1)
  if krandom < step_odds then
  step = random:k(0, res)
  step = floor(step)
  endif

  // Stutter left
  stutter = 1
  krandom = random:k(0, 1)
  if krandom < stutter_odds then
  random2:k = random:k(stutter_min, stutter_max)
  stutter = 1 / floor(random2)
  endif

  // Stutter right
  stutter2 = 1
  krandom = random:k(0, 1)
  if krandom < stutter_odds then
  random2 = random:k(stutter_min, stutter_max)
  stutter2 = 1 / floor(random2)
  endif

  endif

  // Add stutter, bias and convert step phasor units to samples
  play_head:a = (astepper % stutter + step) / res * glength_s
  play_head2:a = (astepper % stutter2 + step) / res * glength_s

  // Play sample
  left:a = table3:a(play_head, 100)
  right:a = table3:a(play_head2, 101)

  // Amplitude envelope of step
  a_amp:a = table3:a(astepper, env_fn, 1)
  a_amp = a_amp * amp

  // Output
  outs left * a_amp, right * a_amp
endin
</CsInstruments>
<CsScore>
// Shapes for step envelope

// Tempo
t 0 180

// Load loop
// i 1 0 1 "dl_break1.aif" 0.5 0 ; Use measure 1 of loop
i 1 0 1 "dl_break1.aif" 0.5 0.5  // Use measure 2 of loop

// Play mangled loop
i 2 0 4 0.5  16 3 0     2 4  0
i 2 + . .    .  . 0.25  . .  0
i 2 + . .    .  . 0     . .  0.25
i 2 + . .    .  . 0.85  . .  0.125
i 2 + . 0.5  8  1 0.25  2 5  0.125
i 2 + . .    .  . .     . .  .
i 2 + . .    .  . 0.125 . .  0.5
i 2 + . 0.8  16 2 0.25  7 16 1
i 2 + . 0.5  16 3 0     2 4  0.125
i 2 + . .    .  . 0.25  . .  .
i 2 + . .    .  . 0     . .  .
i 2 + . 0.7  16 2 0     . .  0
i 2 + . 0.5  16 3 0     2 7  0.125
i 2 + . .    .  . 0.25  . .  .
i 2 + . .    .  . .     . .  .
i 2 + . .    .  . 0.125 . .  .
i 2 + . 0.5  16 1 0     2 9  1
i 2 + . .    .  . .     . .  .
i 2 + . .    .  . .     . .  .
i 2 + . 0.8  16 2 0     2 7  0
i 2 + . 0.5  16 1 0     2 9  1
i 2 + . .    .  . .     . .  .
i 2 + . .    .  . .     . .  .
i 2 + . .    .  . 0.25  4 13 .
i 2 + . 0.5  16 3 0     2 5  0
i 2 + . .    .  . 1     . .  .
i 2 + . .    .  . 0     . .  .
i 2 + . 0.7  16 2 1     7 12 0.75
i 2 + . 0.5  16 3 0     2 5  0.125
i 2 + . .    .  . 1     . .  0
i 2 + . .    .  . 0     . .  0.125
i 2 + . .    .  . 1     . .  0
i 2 + . 0.35 8  1 0     2 2  0
i 2 + . <    .  . <     . <  <
</CsScore>
</CsoundSynthesizer>
