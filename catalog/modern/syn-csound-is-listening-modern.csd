<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-csound-is-listening-modern.csd: Csound Is Listening
// Iain McCurdy. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

zakinit 3, 3                              // initialise ZAK variable storage space

// initialise reverb send variables
gsendL@global:a init 0
gsendR@global:a init 0

// define a udo for an oscillator voice
opcode vcomodule(icount:i, num:i):void    // define opcode format
  // define names for input arguments
  var:k = jspline:k(15, 0.1, 0.2)         // random jittering of pitch
  kpw:k = rspline:k(0.05, 0.5, 0.4, 0.8)  // RANDOM MOVEMENT OF PULSE WIDTH FOR vco2
  morphtime:i = random:i(5.5, 6.5)        // time to morph from gliding pitches to static pitches will differ slightly from voice to voice
  xfade:k = linseg:k(0, 7, 0, morphtime, 0.999, 2, 0.999) // function defining morph from gliding to static voices is created
  ioct:i = wrap:i(icount, 0, 8)           // basic octave for each voice is derived from voice count number (wrapped between 0 and 8 to prevent ridiculously high tones)
  initoct:i = random:i(0, 2)              // defines the spread of voices during the gliding voices section
  cps:k = ntrpol:k(200 * semitone(var) * octave(initoct), cpsoct(3 + ioct + octpch(0.025)), xfade) // pitch (in CPS) of each voice - morphing between a randomly gliding stage and a static stage
  koct:k = octcps(cps)                    // pitch converted to oct format
  kdb:k = (5 - koct) * 4                  // decibel value derived from oct value - this will be used for 'amplitude scaling' to prevent emphasis of higher pitched tones

  a1:a = vco2(ampdb(kdb) * 0.12, cps, 4, kpw, 0) // the oscillator is created
  PanDep:k = linseg:k(0, 5, 0, 6, 0.5)    // random panning depth will move from zero (monophonic) to full stereo at the end of the note
  kpan:k = rspline:k(0.5 + PanDep, 0.5 - PanDep, 0.3, 0.5) // random panning function
  aL:a, aR:a pan2 a1, kpan                // mono oscillator is randomly panned in a smooth gliding manner
  zawm aL, 0                              // left channel mixed into ZAK variable
  zawm aR, 1                              // right channel mixed into ZAK variable

  icount = icount + 1                     // increment voice count counter
  if icount <= num then                   // if total voice limit has not yet been reached...
  vcomodule icount, num                   // ...call the udo again (with the incremented counter)
  endif                                   // end of this conditional branch
endop

instr 1                                   // synth voices generating instrument
  num:k init 20                           // number of voices
  icount:i = 0                            // initialise voice counter

  vcomodule icount, i(num)                // CALL vcomodule UDO (SUBSEQUENT CALLS WILL BE MADE WITHIN THE UDO ITSELF)

  outL:a = zar(0)                         // read ZAK channel (mix of all voices left channel)
  outR:a = zar(1)                         // read ZAK channel (mix of all voices right channel)
  outL = dcblock(outL)                    // remove DC offset from audio (left channel)
  outR = dcblock(outR)                    // remove DC offset from audio (right channel)
  env:k = linseg:k(-90, (1), -50, (6), -20, (6), 0, (p3 - 16), 0, (3), -90) // amplitude envelope that will be applied to the mix of all voices
  outL = outL * ampdb(env)                // apply envelope (left channel)
  outR = outR * ampdb(env)                // apply envelope (right channel)
  outs outL, outR                         // send audio to outputs
  zacl 0, 3                               // clear ZAK audio variables
  gsendL = gsendL + (outL * 0.5)          // mix some audio into the reverb send variable (left channel)
  gsendR = gsendR + (outR * 0.5)          // mix some audio into the reverb send variable (right channel)
endin

instr 2                                   // reverb instrument
  RvbL:a, RvbR:a reverbsc gsendL, gsendR, 0.82, 10000
  outs RvbL, RvbR
  clear gsendL, gsendR
endin
</CsInstruments>
<CsScore>
i 1 0 26
i 2 0 30
</CsScore>
</CsoundSynthesizer>
