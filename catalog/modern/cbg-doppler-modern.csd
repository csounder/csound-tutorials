<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-doppler-modern.csd: Doppler Effect with an LFO
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr set by host

// amplitude scaling curve
gampcurve@global:i = ftgen(0, 0, 131072, 5, 0.01, 131072 * 0.5, 1, 131072 * 0.5, 0.01)

instr 1
  ginput@global:k init 4                       // input
  gRoomSize@global:k init 40                   // RoomSize, 0.1 to 100
  gspeed@global:k init 0.08                    // speed, 0 to 10
  gdepth@global:k init 0.5                     // depth, 0 to 0.5
  gfiltercutoff@global:k init 6                // filtercutoff, 1 to 20

  gampscale@global:k init 0.98                 // ampscale, 0 to 1
  gPanDep@global:k init 0.4                    // PanDep, 0 to 0.5
  mix:k init 1                                 // mix, 0 to 1
  gOutAmp@global:k init 0.5                    // OutAmp, 0 to 1
  gmicrophone@global:k init 0.5                // microphone, 0 to 1
  gshape@global:k init 1                       // shape

  // input
  aL:a = diskin2:a("fox.wav", 1, 0, 1)         // the live input
  aR:a = aL
  if ginput=1 then
  sig:a = aL
  elseif ginput=2 then
  sig = aR
  elseif ginput=3 then
  sig = (aL + aR) * 0.677
  else
  // INPUT TONE=============================================(for testing)
  sig = vco2(0.5, 300)                         // generate tone
  sig = tone(sig, 1200)                        // low pass filter to soften the tone
  endif

  // LFO(modulates source position)
  trig:k = changed(gshape)                     // if i-rate variable slider is changed generate a '1'
  if trig=1 then                               // if trigger is '1'...
  reinit RESTART_LFO                           // begin a reinitialisation pass from label 'update'
  endif                                        // end of this conditional branch
RESTART_LFO:                                   // label called 'update'
  if i(gshape)=3 then                          // if 'random' shape is selected...
  gsource@global:k = rspline:k(0.5 - gdepth, 0.5 + gdepth, gspeed, gspeed * 2)
  elseif i(gshape)=4 then                      // if 'manual' shape is selected...
  gsource = 0.5                                // source, 0 to 1
  else
  gsource = lfo:k(gdepth, gspeed, i(gshape) - 1) // LFO
  gsource = gsource + 0.5                      // offset into the positive domain
  endif
  rireturn
  chnset gsource, "source"

  porttime:k = linseg:k(0, 0.001, 0.1)         // ramping up portamento time variable

  // doppler
  speedofsound:i = 340.29                      // speed of sound defined
  if gshape == 4 then
  source:k = portk(gsource, porttime)          // smooth source position movement
  else
  source = gsource
  endif
  microphone:k = portk(gmicrophone, porttime)  // smooth microphopne position movement
  trig = changed(gfiltercutoff)                // if i-rate variable slider is changed generate a '1'
  if trig=1 then                               // if trigger is '1'...
  reinit UPDATE                                // begin a reinitialisation pass from label 'update'
  endif                                        // end of this conditional branch
UPDATE:                                        // label called 'update'
  disp:k = limit:k(source - (microphone - 0.5), 0, 1) // calculate displacement (distance) between source and microphone and limit value to lie between zero and 1
  amp:k = table:k(disp, gampcurve, 1)          // read amplitude scaling value from table
  amp = ntrpol:k(1, amp, gampscale)            // calculate amount of amplitude scaling desired by the user from the on screen slider
  aout:a = doppler(sig * amp, source * gRoomSize, microphone * gRoomSize, speedofsound, i(gfiltercutoff)) // apply doppler effect
  rireturn                                     // return from reinitialisation pass
  kpan:k = (gsource < gmicrophone ? 0.5 + gPanDep : 0.5 - gPanDep) // calculate pan value according to source and mic position
  kpan = portk(kpan, porttime)                 // apply portamento smoothing to pan position value
  aL = ntrpol:a(sig, aout * sqrt(kpan) * gOutAmp, mix) // dry/wet mix left channel
  aR = ntrpol:a(sig, aout * sqrt(1 - kpan) * gOutAmp, mix) // dry/wet mix right channel
  outs aL * 3.9, aR * 3.9                      // send audio to outputs and apply panning
endin
</CsInstruments>
<CsScore>
i 1 0 36  // DUMMY SCORE EVENT - PERMITS REAL-TIME PERFORMANCE FOR 1 HOUR
</CsScore>
</CsoundSynthesizer>
