<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-metronome-modern.csd: A Metronome
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gstrt@global:i = ftgen(0, 0, 8, -2, 200, 200, 2500, 5000, 5000)
gend@global:i = ftgen(0, 0, 8, -2, 20, 1000, 20, 20, 1000)

gsine@global:i = ftgen(0, 0, 4096, 10, 1) // sine wave (used by the audio oscillator)
gsend@global:a init 0                // global variable used to send audio to the 'stereo' instrument

gbar@global:i = ftgen(0, 0, 64, -2, 1) // bar structure basically a '1' followed by 63 zeroes, '1' indicating the first neat of a bar and zero indicating any other beat

instr 1
  OnOff:k init 1                     // Start/stop
  dur:k init 0.012                   // Duration, 0.003 to 0.1
  subdiv:k init 3                    // Subdivision, 1 to 16
  tone1:k init 2.5                   // Tone 1, 0 to 4
  tone2:k init 1.56                  // Tone 2, 0 to 4
  level1:k init 0.4                  // Level 1, 0 to 1
  level2:k init 0.1                  // Level 2, 0 to 1
  strt:k = tablei:k(tone1, gstrt)
  end:k = tablei:k(tone1, gend)
  strt2:k = tablei:k(tone2, gstrt)
  end2:k = tablei:k(tone2, gend)

  // restart metronome if subdiv changes to ensure timing accuracy
  trig:k = changed(subdiv, OnOff)
  if trig == 1 then
  reinit RESTART
  endif
RESTART:

  beat:k init 0                      // initialise beat position (0 = first beat of the bar)

  if OnOff == 1 then
  gtempo@global:k init 90            // Author, iain mc curdy 2013, 10 to 1000
  kmetro:k = metro(gtempo / 60)      // bar metronome

  if kmetro=1 then                   // if a beat is occuring...
  type:k = table:k(beat, gbar)       // 1=bar 0=beat ; read if this is a first beat of a bar or not (1=first beat, 0=any other)
  if type=1 then                     // if first beat of a bar...
  event "i", 2, 0, dur, strt, end, level1, 1 // ... call metronome click as if 1st beat (p7 = 1 = flash indicator)
  else                               // otherwise (must be aby other beat of a bar)...
  event "i", 2, 0, dur, strt2, end2, level2, 0 // ...call metronome click as if any other beat of a bar (p7 = 0 = don't flash indicator)
  endif
  beat = wrap:k(beat + 1, 0, subdiv) // increment beat position but wrap around to zero if final beat of a bar has already been reacxhed
  endif
  endif
endin

instr 2                              // produce metronome sound (this instrument will be called repeatedly)
  width:i = 0                        // Width, 0 to 2
  cps:a = transeg:a(p4, p3, -7, p5)  // pitch of oscillator (a quickly decaying exponential curve) start='tone 1', end='tone 2'
  env:a = transeg:a(1, p3, -7, 0)    // amplitude of oscillator (a quickly decaying exponential curve)
  sig:a = oscili:a(p6, cps, gsine)   // audio oscillator
  mod:a = oscili:a(3, 200, gsine)    // modulation signal
  sig = sig * mod                    // ring modulate original audio signal
  sig = butbp(sig * 10, 100, 100)    // bandpass filter the sound to attenuate lows and highs
  sig = sig * env                    // apply envelope
  outs sig * 2.7, sig * 2.7          // send audio to outputs
  gsend = gsend + sig * width        // send a bit of the audio to the stereo-ifying instrument
  event_i "i", 5 - p7, 0, 0.08       // flash indicator (call instrument 4 for 0.1 duration)
endin

instr 3                              // 'stereo'ify the sound
  aL:a = delay(gsend, rnd(0.01))     // slightly delay audio by a random amount to create left channel audio
  aR:a = delay(gsend, rnd(0.01))     // slightly delay audio by a random amount to create right channel audio
  aL = butlp(aL, cpsoct(rnd(10)))    // filter left channel (random cutoff frequency)
  aR = butlp(aR, cpsoct(rnd(10)))    // filter right channel (random cutoff frequency)
  outs aL * 2.7, aR * 2.7            // send audio to outputs
  gsend = 0                          // clear global send variable
endin

instr 4                              // flash red indicator
  grelease@global:k = release()      // krelease=0 while note is active, =1 when note ends (final k-cycle)
  chnset 1 - grelease, "indicator"   // turn indicator on or off
endin

instr 5                              // flash green indicator
  grelease = release()               // krelease=0 while note is active, =1 when note ends (final k-cycle)
  chnset 1 - grelease, "indicator2"  // turn indicator on or off
endin

instr 1000                           // launches plant popups

  launch:k init 0

  pressed:k = chnget:k("bigButton")
  if changed(pressed) == 1 then
  Smsg:S = sprintfk("show(%d), pos(1, 19)", launch)
  chnset Smsg, "bigPlant"
  endif

  launch = 1

endin
</CsInstruments>
<CsScore>
i 1    0 36
i 3    0 36
i 1000 0 36
</CsScore>
</CsoundSynthesizer>
