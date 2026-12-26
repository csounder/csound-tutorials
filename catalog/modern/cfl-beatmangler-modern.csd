<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-beatmangler-modern.csd: Beat Mangler
// Jacob Joaquin, Jean-Luc Cohen-Sinclair. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 8192, 7, 1, 4096, 0, 4096, 0)
Tab1@global:i = ftgen(1, 0, 8192, 7, 1, 8192, 1)

// ;  Beat Mangler
// ; by Jacob Joaquin & Jean-Luc Cohen-Sinclair
// ;  October 3, 2010
// ;  csoundblog.com
// ; Adapted for CsoundForLive by Colman O'Reilly
// ;  www.csoundforlive.com
gdur@global:k init 0                    // Duration
gstuttermin@global:k init 5             // Minimum stutters, 1 to 10
gstuttermax@global:k init 15            // Maximum stutters, 1 to 30
godds@global:k init 0.5                 // Stutter odds, 0 to 1
gwin@global:k init 1                    // Envelope, 1 to 11
gsteps@global:k init 32                 // Number of steps, 1 to 32

seed 0

gbit@global:i = 0
gchnls@global:i = 0
glength@global:i = 0
gisr@global:i = 0
gsize@global:i = 0

seed 0

turnon 1

gWin1@global:i = ftgen(3, 0, 4096, 20, 1, 1)
gWin2@global:i = ftgen(4, 0, 4096, 20, 2, 1)
gWin3@global:i = ftgen(5, 0, 4096, 20, 3, 1)
gWin4@global:i = ftgen(6, 0, 4096, 20, 4, 1)
gWin5@global:i = ftgen(7, 0, 4096, 20, 5, 1)
gWin6@global:i = ftgen(8, 0, 4096, 20, 6, 1)
gWin7@global:i = ftgen(9, 0, 4096, 20, 7, 1, 6)
gWin8@global:i = ftgen(10, 0, 4096, 20, 8, 1)
gWin9@global:i = ftgen(11, 0, 4096, 20, 9, 1)
instr 1999                              // the end
  event_i "e", 0, 33
endin

instr 1

  trig:k = metro(100)
  if (trig == 1) then

  change:k init 0                       // Change
  endif

  kSwitch:k = changed(change)
  if kSwitch == 1 then
  turnoff2 2, 0, 0
  skip:k = 1
  endif

  gWin1 = ftgen(3, 0, 4096, 20, 1, 1)   // Hamming
  gWin2 = ftgen(4, 0, 4096, 20, 2, 1)   // von Hann
  gWin3 = ftgen(5, 0, 4096, 20, 3, 1)   // Triangle (Bartlett)
  gWin4 = ftgen(6, 0, 4096, 20, 4, 1)   // Blackman (3-term)
  gWin5 = ftgen(7, 0, 4096, 20, 5, 1)   // Blackman-Harris (4-term)
  gWin6 = ftgen(8, 0, 4096, 20, 6, 1)   // Gauss
  gWin7 = ftgen(9, 0, 4096, 20, 7, 1, 6) // Kaiser
  gWin8 = ftgen(10, 0, 4096, 20, 8, 1)  // Rectangle
  gWin9 = ftgen(11, 0, 4096, 20, 9, 1)  // Sync

endin

instr 2

  gSfilename@global:S = "beats.wav"
  size:i = 1
  offset:i = 0
  gbit = filebit(gSfilename)
  gchnls = filenchnls(gSfilename)
  glength = filelen(gSfilename)

  gisr = filesr(gSfilename)
  gsize2@global:i = 2^ceil(logbtwo(glength * gisr))
  glength_s@global:i = glength * gisr

  temp2:i = ftgen(100, 0, gsize2, 1, gSfilename, 0, 4, 1)
  if gchnls == 1 then
  temp:i = ftgen(101, 0, gsize2, 1, gSfilename, 0, 4, 1)
  else
  temp = ftgen(101, 0, gsize2, 1, gSfilename, 0, 4, 2)
  endif

  trig:k = metro(1 / glength, 0.0000001)
  kSwitch:k = changed(gdur, gstuttermin, gstuttermax, godds, gwin, trig)
  if kSwitch=1 then
  reinit START
  endif

START:

  dur:i = glength
  amp:i = 0.9
  res:k = gsteps
  env_fn:i = i(gwin)
  step_odds:i = 0.25
  stutter_min:i = i(gstuttermin)
  stutter_max:i = i(gstuttermax)
  stutter_odds:i = i(godds)

  step:k init 0
  stutter:k init 1
  stutter2:k init 1
  step_counter:k init 0

  aphasor:a = phasor:a(1 / dur)
  astepper:a = (aphasor * res) % 1

  kstepper:k = downsamp(astepper)
  ktrigger:k = trigger(kstepper, 0.5, 1)

  if ktrigger == 1 then
  step_counter = step_counter + 1

  step = step_counter
  krandom:k = random:k(0, 1)
  if krandom < step_odds then
  step = random:k(0, res)
  step = floor(step)
  endif

  stutter = 1
  krandom = random:k(0, 1)
  if krandom < stutter_odds then
  random2:k = random:k(stutter_min, stutter_max)
  stutter = 1 / floor(random2)
  endif

  stutter2 = 1
  krandom = random:k(0, 1)
  if krandom < stutter_odds then
  random2 = random:k(stutter_min, stutter_max)
  stutter2 = 1 / floor(random2)
  endif
  endif

  play_head:a = (astepper % stutter + step) / res * glength_s
  play_head2:a = (astepper % stutter2 + step) / res * glength_s

  left:a = table3:a(play_head, 100, 0, 0, 1)
  right:a = table3:a(play_head2, 101, 0, 0, 1)

  a_amp:a = table3:a(astepper, env_fn, 1, 0, 1)
  a_amp = a_amp * amp
  rireturn
  outs left * a_amp, right * a_amp
endin

instr 3
  turnoff2 2, 0, 0
  gSfilename = "beats.wav"
endin
</CsInstruments>
<CsScore>
i 1999 0 33  // stops after 33 seconds

i 2 0 30
</CsScore>
</CsoundSynthesizer>
