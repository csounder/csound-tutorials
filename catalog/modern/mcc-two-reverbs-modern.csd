<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-two-reverbs-modern.csd: Freeverb or Reverbsc
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Author: Iain McCurdy (2012)

instr 1
  scType:k init 1                    // Reverbsc
  freeType:k init 0                  // Freeverb
  type:k = (scType == 1 ? 0 : 1)
  fblvl:k init 0.8                   // Size, 0 to 1
  fco:k = 0.6                        // Damping, 0 to 1
  pitchm:k init 1                    // Pitch modulation, 0 to 20
  mix:k init 1                       // Mix, 0 to 1
  amp:k init 1                       // Level, 0 to 1

  if changed(type) == 1 || timeinstk() == 1 then
  Smsg:S = sprintfk("visible(%d)", 1 - type)
  chnset Smsg, "pitchmID"
  endif

  inL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  inR:a = inL
  denorm inL, inR                    // denormalize both channels of audio signal
  if type == 0 then
  fco = expcurve(fco, 4)             // create a mapping curve to give a non linear response
  fco = scale(fco, 20000, 20)        // rescale 0 - 1 to 20 to 20000
  kSwitch:k = changed(pitchm)        // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                  // IF kSwitch=1 THEN
  reinit UPDATE                      // begin a reinitialization pass from label 'update'
  endif                              // end of conditional branching
UPDATE:                              // a label
  rvbL:a, rvbR:a reverbsc inL, inR, fblvl, fco, sr, i(pitchm)
  rireturn                           // return to performance time passes
  else
  rvbL, rvbR freeverb inL, inR, fblvl, 1 - fco
  endif
  mixL:a = ntrpol:a(inL, rvbL, mix)  // create a dry/wet mix between the dry and the reverberated signal
  mixR:a = ntrpol:a(inR, rvbR, mix)  // create a dry/wet mix between the dry and the reverberated signal
  outs mixL * amp, mixR * amp
endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
