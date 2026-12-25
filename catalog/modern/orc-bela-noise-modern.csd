<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// orc-bela-noise-modern.csd: Wandering Noise for the Bela
// Steven Yi. From The Csound Catalog: Orchestras That Waited for a Score. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ; FROM THE LIVE CODE LIBRARY (csound-live-code, Steven Yi): only what this piece uses

g_tempo@global:k init 120

g_clock_internal@global:k init 1

g_clock_tick@global:k init -1

g_now@global:k init 0

instr Clock                            // our clock
  // ; tick at 1/16th note
  speed:k init 1                       // Speed, 0.5 to 1.5
  freq:k = (4 * g_tempo * speed) / 60  // frequency of 16th note
  dur:k = 1 / freq                     // duration of 16th note in seconds
  step:k = (g_tempo * speed / 60) / kr // step size in quarter notes per buffer
  step16th:k = freq / kr               // step size in 16th notes per buffer
  g_now += step                        // advance beat clock
  g_clock_internal += step16th         // advance 16th note clock

  // checks if next buffer will be one where clock will
  // trigger.  If so, then schedule event for time 0
  // which will get processed next buffer.
  if (g_clock_internal + step16th >= 1.0) then
  g_clock_internal -= 1.0
  g_clock_tick += 1
  endif
endin

opcode xchnset(SchanName:S, ival:i):void
  Sinit:S = sprintf("%s_initialized", SchanName)
  chnset(1, Sinit)
  chnset(ival, SchanName)
endop

opcode xchan(SchanName:S, initVal:i):i

  Sinit:S = sprintf("%s_initialized", SchanName)
  if (chnget:i(Sinit) == 0) then
  chnset(1, Sinit)
  chnset(initVal, SchanName)
  endif
  xout chnget:i(SchanName)
endop

opcode xchan(SchanName:S, initVal:i):k

  Sinit:S = sprintf("%s_initialized", SchanName)
  if (chnget:i(SchanName) == 0) then
  chnset(1, Sinit)
  chnset(initVal, SchanName)
  endif
  xout chnget:k(SchanName)
endop

instr KillImpl
  Sinstr:S = p4
  if (nstrnum(Sinstr) > 0) then
  turnoff2(Sinstr, 0, 0)
  endif
  turnoff
endin

opcode kill(Sinstr:S):void
  schedule("KillImpl", 0, 0.01, Sinstr)
endop

opcode start(Sinstr:S):void

  if (nstrnum(Sinstr) > 0) then
  kill(Sinstr)
  schedule(Sinstr, ksmps / sr, -1)
  endif
endop

ga_sbus@global:a[] init 16, 2

// Mix two audio signals into stereo bus at given index
opcode sbus_mix(bus:i, al:a, ar:a):void
  ga_sbus[bus][0] = ga_sbus[bus][0] + al
  ga_sbus[bus][1] = ga_sbus[bus][1] + ar
endop

// Clear audio signals from bus channel
opcode sbus_clear(bus:i):void
  aclear:a init 0
  ga_sbus[bus][0] = aclear
  ga_sbus[bus][1] = aclear
endop

// Read audio signals from bus channel
opcode sbus_read(bus:i):(a, a)
  aclear:a init 0
  al:a = ga_sbus[bus][0]
  ar:a = ga_sbus[bus][1]
  xout al, ar
endop

g_reverb_mixer_on@global:i = 0

instr ReverbMixer
  wet:k init 1                         // Reverb, 0 to 2

  g_reverb_mixer_on = 1

  // ; dry and reverb send signals
  a1:a, a2:a sbus_read 0
  a3:a, a4:a sbus_read 1

  al:a, ar:a reverbsc a3, a4, xchan:k("Reverb.fb", 0.7), xchan:k("Reverb.cut", 12000)

  amp:k = xchan:k("Mix.amp", 1.0)

  a1 = tanh(a1 + al * wet) * amp
  a2 = tanh(a2 + ar * wet) * amp

  outs a1 * 0.86, a2 * 0.86

  sbus_clear(0)
  sbus_clear(1)
endin

opcode pan_verb_mix(sig:a, kpan:k, rvb:k):void
  // ; Panning and send to mixer
  al:a, ar:a pan2 sig, kpan

  if (g_reverb_mixer_on == 1) then
  sbus_mix(0, al, ar)
  sbus_mix(1, al * rvb, ar * rvb)
  else
  outs al * 0.86, ar * 0.86
  endif
endop

// Set a channel value at a given time. p4=ChannelName, p5=value
instr ChnSet
  Schan:S = p4
  val:i = p5
  chnset(val, Schan)
endin

instr FadeOutMix
  auto:k = ampdbfs:k(line:k(0, p3, -60))
  chnset(auto, "Mix.amp")
endin

xchnset("rvb.default", 0.1)
xchnset("drums.rvb.default", 0.1)

// ; the piece

instr S2

  // ; time-vary9ing pitch driven by jspline
  ipch:i = cps2pch(9.00, 12)
  kpch:k = ipch * (jspline:k(2, 1, 4) + 3)

  // ; sound generation
  // ; White Noise +
  sig:a = random:a(-1, 1)
  sig += vco2(0.5, kpch, 10)

  // ; PWM used for enveloping with variable frequency driven by jspline
  sig *= vco2(0.25, jspline:k(6, 0.5, 2) + 12, 2, 0.1) + 0.25

  // ; Bandpass Filter Bank
  a1:a = zdf_2pole(sig, kpch, 2, 2)
  a1 += zdf_2pole(sig, kpch * 1.5, 9, 2)
  a1 += zdf_2pole(sig, kpch * 2, 3, 2)
  a1 += zdf_2pole(sig, kpch * 4, 5, 2)

  // ; AM Experiment
  // a1 *= oscili:a(1, kpch * 1.2)

  // ; output to reverb with panning and reverb send amount
  pan_verb_mix(a1, 0.5, 0.3)
endin

start("S2")
</CsInstruments>
<CsScore>
i "ReverbMixer" 0  36
i "Clock"       0  36
i "FadeOutMix"  30 6
e 36
</CsScore>
</CsoundSynthesizer>
