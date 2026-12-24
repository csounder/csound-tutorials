<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cqt-assign-controllers-modern.csd: Assign Any Controller
// Joachim Heintz. From The Csound Catalog: CsoundQt Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 256, 7, 0, 128, 1, 0, -1, 128, 0)

gOut@global:a init 0.0

instr 100                        // MIDI controller receive instrument
  // Get information for MIDI Channel and Controller Numbers from the Widget Panel
  MidiChn_slider:k init 1        // midichn_slider, -1e+12 to 1e+12
  CtrlNo_filt_freq:k init 1      // ctrl filt_freq, -1e+12 to 1e+12
  CtrlNo_DelTime:k init 2        // ctrl _time_delay, -1e+12 to 1e+12
  CtrlNo_Feedback:k init 3       // ctrl _feedb_delay, -1e+12 to 1e+12
  CtrlNo_d_w_delay:k init 4      // ctrl _d_w_delay, -1e+12 to 1e+12
  CtrlNo_d_w_reverb:k init 6     // ctrl _d_w_reverb, -1e+12 to 1e+12
  // Receive Values from the MIDI Sliders as global k-Variables
midivalues:                      // begin of a possible reinit section
  gFilterCC1@global:k init 2505  // controller i(kCtrlNo_filt_freq), 10 to 5000
  gDelTime@global:k init 0.525   // controller i(kCtrlNo_DelTime), 0.05 to 1
  gFeedback@global:k init 0.525  // controller i(kCtrlNo_Feedback), 0.05 to 1
  gDryWetDelay@global:k init 0.5 // controller i(kCtrlNo_d_w_delay), 0 to 1
  gDryWetReverb@global:k init 0.5 // controller i(kCtrlNo_d_w_reverb), 0 to 1
  rireturn                       // end of a possible reinit section

  // Reinit the label "midivalues" only, when a MIDI Channel or any of the CC Number assignments  have changed
  kchanged:k = changed(MidiChn_slider, CtrlNo_filt_freq, CtrlNo_DelTime, CtrlNo_Feedback, CtrlNo_d_w_delay, CtrlNo_d_w_reverb)
  if kchanged == 1 then
  reinit midivalues
  endif
  // Send the MIDI-Values to the Widget Panel

endin

instr 101                        // Sawthooth Oscillator triggered with notes on MIDI CH: 1
  cps:i = cpsmidinn(p4)
  amp:i = p5 / 127
  Ffreq:k = port(gFilterCC1, 0.05)
  Src:a = oscili:a(amp, cps, 1)
  Filtered:a = moogvcf(Src, Ffreq, 0.1)
  Env:a = madsr:a(0.01, 0.1, 0.9, 0.01)
  gOut = gOut + Filtered * Env
endin

instr 102                        // Global Feedback Delay and Reverb
  // DELAY Section
  kDelTime:k = port(gDelTime, 0.05)
  aDelTime:a = a(kDelTime)
  aDelay:a delayr 1
  Wet:a = deltapi(aDelTime)
  delayw gOut + (Wet * gFeedback)
  gOut = (1 - gDryWetDelay) * gOut + (gDryWetDelay * Wet)

  // REVERB Section
  roomsize:k init 0.4
  hfdamp:k init 0.8
  WetL:a, WetR:a freeverb gOut, gOut, roomsize, hfdamp
  OutL:a = (1 - gDryWetReverb) * gOut + (gDryWetReverb * WetL)
  OutR:a = (1 - gDryWetReverb) * gOut + (gDryWetReverb * WetR)
  outs OutL, OutR
  gOut = 0.0
endin
</CsInstruments>
<CsScore>
i 100 0 14  // the MIDI CCs will be received for one hour
i 102 0 14  // feedback-delay and reverb run for one hour

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 101 0   0.66 48 100
i 101 0.6 0.66 55 80
i 101 1.2 0.66 60 90
i 101 1.8 0.66 63 85
i 101 2.4 0.66 67 95
i 101 3   0.66 72 110
i 101 3.6 0.66 70 90
i 101 4.2 1.32 67 80
i 101 5.4 3    48 85
i 101 5.4 3    60 85
i 101 5.4 3    63 85
i 101 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
