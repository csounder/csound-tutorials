<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-convolution-two-modern.csd: In a Real Room
// Unknown author. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// NB: 'Small' reverbs often require a much higher
// percentage of wet signal to sound interesting. 'Large'
// reverbs seem require less. Experiment! The wet/dry mix is
// very important - a small change can make a large difference.

// The analysis file is not system independent!
// create "rv_mono.wav" and "rv_stereo.wav" with cvanal first!

instr 1

  mix:i = 0.25                                 // wet/dry mix. Vary as desired.
  vol:i = 1                                    // Overall volume level of reverb. May need to adjust
  // when wet/dry mix is changed, to avoid clipping.

  del:i = filelen(p4)                          // calculate length and number of channels of soundfile
  chnls:i = filenchnls(p4)

  if (chnls == 1) then

  dry:a = soundin("fox.wav")                   // input (dry) audio
  wet:a = convolve(dry, "rv_mono.cv")          // mono convolved (wet) audio
  wet = diff:a(wet)                            // brighten
  drydel:a = delay((1 - mix) * dry, del)       // Delay dry signal to align it with convolved signal
  // Apply level adjustment here too.
  outs (vol * (drydel + mix * wet)) * 0.81, (vol * (drydel + mix * wet)) * 0.81 // Mix wet & dry

  else

  dry = soundin("fox.wav")                     // input (dry) audio
  wet1:a, wet2:a convolve dry, "rv_stereo.cv"  // stereo convolved (wet) audio
  wet1 = diff:a(wet1)                          // brighten left
  wet2 = diff:a(wet2)                          // and brighten right
  drydel = delay((1 - mix) * dry, del)         // Delay dry signal to align it with convolved signal
  // Apply level adjustment here too.
  outs (vol * (drydel + mix * wet1)) * 0.81, (vol * (drydel + mix * wet2)) * 0.81 // Mix wet & dry signals

  endif

endin
</CsInstruments>
<CsScore>
i 1 0 4 "rv_mono.wav"
i 1 5 4 "rv_stereo.wav"

e
</CsScore>
</CsoundSynthesizer>
