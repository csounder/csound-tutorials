<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cqt-circle-map-modern.csd: The Circle Map as an Oscillator
// Michael Gogins. From The Csound Catalog: CsoundQt Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// C I R C L E   M A P   D E M O N S T R A T I O N
// Copyright 2012 by Michael Gogins.
// This software is licesed under the terms of the Library GNU Public License verson 3.
// With patience, quite an amazing zoo of sounds can be coaxed from this instrument.
// There are fiddly places where the spinners not the sliders must be used.
// There are gaps in the coupling parameter space where nothing happens. Be patient!
// This is tricky to get to work because it must run at ksmps=1, but the user interface will
// then tend to interrupt the audio stream. Try rendering in a separate thread and
// with a large hardware buffer size.
// Also, note that that font is Courier New 8 point with "tab size" 28.

alwayson "CircleMap"

// Circle map (See Essl, daFX 2006)
instr 1999                            // the end
  setksmps 1
  event_i "e", 0, 30
endin

instr CircleMap
  setksmps 1
  sine:i = ftgenonce(0, 0, 65536, 10, 1)
  twopi:i = 6.283185307179586476925286766559
  phase0:a init 0
  in_frequency:k init 16084.7         // frequency, 0 to 20000
  in_coupling:k init 0.9556           // coupling, 0 to 4
  phase_increment:k = in_frequency / sr
  phase:a = (phase0 + phase_increment - (in_coupling / twopi) * sin(twopi * phase0)) % 1.0
  phase0 = phase
  signal:a = table:a(phase, sine, 1)
  // Resonant filter.
  in_filter_frequency:k init 6904.76  // filter_frequency, 0 to 12000
  in_filter_q:k init 0.846561         // filter_q, 0 to 1
  signal = moogladder(signal, in_filter_frequency, in_filter_q, 1.00)
  // Reverberation.
  in_reverb_feedback:k init 0.814815  // reverb_feedback, 0 to 1
  leftsignal:a, rightsignal:a reverbsc signal, signal, in_reverb_feedback, 14000
  in_reverb_wet:k init 0.783069       // reverb_wet, 0 to 1
  reverb_dry:k = (1.0 - in_reverb_wet)
  leftwet:a = in_reverb_wet * leftsignal
  rightwet:a = in_reverb_wet * rightsignal
  leftdry:a = reverb_dry * signal
  rightdry:a = reverb_dry * signal
  // Anti-clicking.
  nticlick:a = linsegr:a(0.0, 0.1, 1.0, 1000, 1.0, 0.1, 0.0)
  in_master_level:k init 1.85185      // master_level, 0 to 4
  outleft:a = (leftwet + leftdry) * nticlick * in_master_level
  outright:a = (rightwet + rightdry) * nticlick * in_master_level
  right:k = downsamp(outleft)
  left:k = downsamp(outright)
  // Display actual frequency and amplitude.
  out_frequency:k, out_amplitude:k ptrack outleft, 1024
  outs outleft, outright
  chnset out_frequency, "kout_frequency"
  chnset out_amplitude, "kout_amplitude"
  chnset phase_increment, "kphase_increment"
endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
