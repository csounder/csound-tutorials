<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cqt-mono-synth-modern.csd: A Mono Synth That Plays Legato
// Jim Aikin. From The Csound Catalog: CsoundQt Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// A monophonic legato instrument, playable from a MIDI keyboard.
// By Jim Aikin, based on a method suggested by Victor Lazzarini.

alwayson "ToneGenerator"
gSaw@global:i = ftgen(0, 0, 8192, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)

gCheck@global:k init 0
gVel@global:k init 0
gPitch@global:k init 260
instr 1999             // the end
  event_i "e", 0, 12
endin

instr 1                // activated from MIDI channel 1, tracks the pitch
  gPitch = cpsmidinn(p4)
  gVel = p5 / 127
  gCheck = 1
endin

instr ToneGenerator

  kon:k = active:k(1)  // check whether any instances of instr 1 are active

  // velocity sensing -- only accept a new velocity input if
  // there's no note overlap (if kon == 1) -- scale the velocity
  // to a range of 0.2 - 1.0
  vel:k init 0
  if kon == 1 then
  vel = gVel * 0.76 + 0.2
  endif

  att:k init 1         // Attack, 1 to 80
  rel:k init 47.06     // Release, 1 to 50
  // amplitude control
  ampraw:k init 0
  if kon != 0 then
  ampraw = 0.5 * vel
  envramp:k = att      // 50 = fast attack
  else
  ampraw = 0
  envramp = rel        // 1 = slow release
  endif
  amp:k = tonek(ampraw, envramp)

  kpitchglide:k init 16.68 // Glide, 1 to 50
  ipitchglide:i = 4    // higher numbers cause faster glide
  kpitch:k = tonek(gPitch, kpitchglide)

  // oscillators
  detune:i = 0.3
  sig1:a = oscil:a(amp, kpitch + detune, gSaw)
  sig2:a = oscil:a(amp, kpitch, gSaw)
  sig3:a = oscil:a(amp, kpitch - detune, gSaw)
  sig:a = sig1 + sig2 + sig3

  // if no MIDI keys are pressed, reinit the filter envelope
  if gCheck == 1 && kon == 0 then
  reinit filtenv
  endif

  filtdec1:i = 1.5
  filtdec2:i = 3
filtenv:
  kfilt:k = expseg:k(500, 0.01, 8000, filtdec1, 2000, filtdec2, 500, 1, 500)
  rireturn

  // smooth the filter envelope so a reinit won't cause it to jump
  // also have the cutoff track the keyboard and velocity
  kfilt = tonek((kfilt * (0.6 + vel * 0.5)) + kpitch, envramp)

  afilt:a = lpf18(sig, kfilt, 0.3, 0.1)

  outs afilt, afilt
endin
</CsInstruments>
<CsScore>
i 1999 0 12  // stops after 12 seconds
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
