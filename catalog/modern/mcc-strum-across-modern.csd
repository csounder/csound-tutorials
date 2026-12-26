<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-strum-across-modern.csd: Strum Across the Strings
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsine@global:i = ftgen(0, 0, 4096, 10, 1)  // sine wave
gRvbSendL@global:a, gRvbSendR@global:a init 0 // initialise reverb stereo send global audio signal
gactive@global:k init 0                    // Number of active notes

instr 1
  kx:k = rspline:k(0.1, 0.9, 0.1, 0.3)
  ky:k = lfo:k(0.55, 0.35, 1)              // the mouse of the original moved up and down here
  ky = ky + 0.5
  notes:k init 5                           // Notes, 1 to 50
  goffset@global:k init 48                 // Offset, 24 to 72
  gspacing@global:k init 1                 // Spacing, 0.25 to 6
  gshift@global:k init 12                  // Shift, -24 to 24
  gPolyLimit@global:k init 3               // Polyphony, 1 to 24
  glev@global:k init 0.3                   // Level, 0 to 1
  IncludeEdges:k init 0                    // Include edges
  trig1:k = 0                              // ktrig1 and ktrig2 can be added to ktrig to include triggerings at the boundaries
  trig2:k = 0
  Oldy:k init 0

  VertDir:k init 0                         // set initial (arbitrary) state for vertical direction (0=bottom to top, 1=top to bottom)
  // upper and lower barriers
  if VertDir == 0 then                     // if vertical direction is bottom to top...
  trig1 = trigger(ky, Oldy, 1)             // if current y position is less than previous y position - i.e. top edge barrier has been bounced against - generate a trigger
  if trig1 == 1 then                       // if bounce against top edge has been detected...
  VertDir = 1                              // Change direction
  endif
  elseif VertDir == 1 then                 // if vertical direction is top to bottom...
  trig2 = trigger(ky, Oldy, 0)             // if current y position is greater than previous y position - i.e. bottom edge barrier has been bounced against - generate a trigger
  if trig2 == 1 then                       // if bounce against bottom edge has been detected...
  VertDir = 0                              // Change direction 2
  endif
  endif
  Oldy = ky                                // previous y position equals current y position (for the next k pass)

  ky = ky * (notes + 1)

  trig:k = changed(int(ky))
  if IncludeEdges == 1 then
  trig = trig + trig1 + trig2
  endif
  schedkwhen trig, 0, 0, 2, 0, 2, round(ky), kx, VertDir
endin

// scale for reflection dependent upon MIDI note number (less damping for higher notes)
gScal1@global:i = ftgen(0, 0, 128, -27, 0, 0.9, 24, 0.9, 36, 0.85, 48, 0.75, 60, 0.65, 72, 0.35, 84, 0.001, 96, 0.001, 127) // longer sustaining notes / less damping
gScal2@global:i = ftgen(0, 0, 128, -27, 0, 0.983, 24, 0.983, 36, 0.971, 48, 0.939, 60, 0.855, 72, 0.747, 84, 0.364, 96, 0.001, 127) // shorter sustaining notes / more damping

instr 2                                    // longer harmonic pluck sound

  // polyphony control
  gactive init i(gactive) + 1              // increment note counter
  if gactive > i(gPolyLimit) then          // if polyphony is exceeded (through the addition of new note)
  turnoff                                  // remove this note
  endif
  rel:k = release()                        // if note held = 0, if note released = 1
  trig:k = trigger(rel, 0.5, 0)            // when release flag crosses 0.5 upwards, i.e. note has been released...
  if trig == 1 then
  gactive = gactive - 1                    // ...decrement active notes counter
  endif

  RelEnv:a = linsegr:a(1, 0.2, 0)

  num:i = limit:i(i(goffset) + (p4 * i(gspacing)) + (p6 * i(gshift)), 0, 127)

  Env:a = linsegr:a(0, 0.005, 1, p3 - 0.105, 1, 0.1, 0) // amplitude envelope
  Plk:i = p5                               // point at which to pluck the string
  Dtn:i = random:i(-0.05, 0.05)            // random detune
  refl:i = table:i(num, gScal1)            // read reflection value from giScal table according to note number
  Sig:a = wgpluck2(0.58, glev, cpsmidinn(num + Dtn), Plk, refl) // generate Karplus-Strong plucked string audio
  kcf:k = expon:k(cpsoct(rnd(6) + 6), p3, 50) // filter cutoff frequency envelope
  Sig = clfilt(Sig, kcf, 0, 2)             // butterworth lowpass filter
  aL:a, aR:a pan2 Sig * Env * RelEnv, p5   // random panning
  outs aL, aR                              // send audio to outputs
  gRvbSendL = gRvbSendL + aL * 0.1
  gRvbSendR = gRvbSendR + aR * 0.1
endin

instr 201                                  // reverb instrument
  aL:a, aR:a reverbsc gRvbSendL, gRvbSendR, 0.85, 7000
  outs aL, aR
  clear gRvbSendL, gRvbSendR
endin
</CsInstruments>
<CsScore>
i 1   0 40  // sense collisions with barriers
i 201 0 40  // reverb instrument
</CsScore>
</CsoundSynthesizer>
