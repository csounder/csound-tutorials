<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mta-break-cutter-modern.csd: Breakbeat Cutter
// Iain McCurdy. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// the knobs
gkSubdiv@global:k init 8                        // Cutter: Sub-div, 1 to 512
gkBarlen@global:k init 2                        // Cutter: Bar length, 1 to 16
gkPhrase@global:k init 8                        // Cutter: Phrase, 1 to 512
gkRepeats@global:k init 2                       // Cutter: Repeats, 1 to 32
gkStutspd@global:k init 4                       // Cutter: Stut speed, 1 to 32
gkStutchnc@global:k init 0.5                    // Cutter: Stut chance, 0 to 1
gClockSource@global:k init 0                    // Cutter: Internal
gBPM@global:k init 110                          // Cutter: Clock source, 10 to 500
gkFltdiv@global:k init 1                        // Filter: Division, 1 to 16
gDryWet@global:k init 0.6                       // Output: Dry/wet, 0 to 1
gFltMix@global:k init 0.6                       // Filter: Mix, 0 to 1
gkBw@global:k init 1                            // Filter: Bandwidth, 0.1 to 10
gkCfmin@global:k init 50                        // Filter: Cfmin, 50 to 10000
gkCfmax@global:k init 10000                     // Filter: Cfmax, 50 to 10000
gkI_h@global:k init 0                           // Filter: Int./s&h, 0 to 1
gkLayers@global:k init 1                        // Output: Layers, 1 to 20
gkGain@global:k init 0.75                       // Output: Level, 0 to 1
gOnoff@global:k init 0.5                        // On, 0 to 1
gWguideChnc@global:k init 0.2                   // Wave guide: Chance, 0 to 1
gWguidemin@global:k init 50                     // Wave guide: Wguidemin, 22 to 100
gWguidemax@global:k init 70                     // Wave guide: Wguidemax, 22 to 100
gSqModChnc@global:k init 0.2                    // Square modulation: Chance, 0 to 1
gSqmodmin@global:k init 6                       // Square modulation: Sqmodmin, 1 to 14
gSqmodmax@global:k init 12                      // Square modulation: Sqmodmax, 1 to 14
gFshiftChnc@global:k init 0.2                   // Frequency shift: Chance, 0 to 1
gFshiftmin@global:k init -1000                  // Frequency shift: Fshiftmin, -4000 to 4000
gFshiftmax@global:k init 1000                   // Frequency shift: Fshiftmax, -4000 to 4000
// sr set by host
seed 0

gsine@global:i = ftgen(0, 0, 131072, 10, 1)

opcode BBCutIteration(aL:a, aR:a, BPS:i, subdiv:i, barlen:i, phrase:i, repeats:i, stutspd:i, stutchnc:i, icount:i, layers:i):(a, a)
  bbcutL:a = bbcutm(aL, BPS, subdiv, barlen, phrase, repeats, stutspd, stutchnc)
  bbcutR:a = bbcutm(aR, BPS, subdiv, barlen, phrase, repeats, stutspd, stutchnc)
  mixL:a = a(0)
  mixR:a = a(0)
  if icount < layers then
  mixL, mixR BBCutIteration aL, aR, BPS, subdiv, barlen, phrase, repeats, stutspd, stutchnc, icount + 1, layers
  endif
  xout bbcutL + mixL, bbcutR + mixL
endop

opcode FreqShifter(ain:a, fshift:k, ifn:i):a
  // read in input arguments
  areal:a, aimag:a hilbert ain                  // hilbert opcode outputs two phase shifted signals, each 90 out of phase with each other
  asin:a = oscili:a(1, fshift, ifn, 0)
  acos:a = oscili:a(1, fshift, ifn, 0.25)
  // ring modulate each signal using the quadrature oscillators as modulators
  mod1:a = areal * acos
  mod2:a = aimag * asin
  // upshifting output
  aFS:a = (mod1 - mod2)
  xout aFS                                      // send audio back to caller instrument
endop

instr 1                                         // read widgets
  gksubdiv@global:k = gkSubdiv                  // read in widgets
  gkbarlen@global:k = gkBarlen
  gkphrase@global:k = gkPhrase
  gkrepeats@global:k = gkRepeats
  gkstutspd@global:k = gkStutspd
  gkstutchnc@global:k = gkStutchnc

  gClockSource = gClockSource
  if gClockSource == 0 then
  gBPM = gBPM
  else
  gBPM = chnget:k("HOST_BPM")
  gBPM = limit:k(gBPM, 10, 500)
  endif

  gkfltdiv@global:k = gkFltdiv
  gDryWet = gDryWet
  gFltMix = gFltMix
  gkbw@global:k = gkBw
  gkcfmin@global:k = gkCfmin
  gkcfmax@global:k = gkCfmax
  gki_h@global:k = gkI_h
  gklayers@global:k = gkLayers
  gkgain@global:k = gkGain
  onoff:k = gOnoff
endin

instr 2
  kmetro:k = metro(4)
  kSwitch:k init 0
  if kmetro == 1 then
  kSwitch = changed(gBPM, gkrepeats, gkphrase, gkstutspd, gkstutchnc, gkbarlen, gksubdiv, gkfltdiv, gklayers) // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  endif
  if kSwitch == 1 then                          // if i-rate variable change trigger is '1'...
  reinit UPDATE                                 // begin a reinitialisation pass from label 'update'
  endif
UPDATE:

  // input
  aL:a = diskin2:a("drumloop.aif", 1, 0, 1)     // the live input
  aR:a = aL

  // ;;;  use a loop sound file for testing
  // ibeats =    8                ; number of beats in the drum loop
  // ispd    =    (ilen/ibeats) * (i(gkBPM)/60)    ; speed ratio for this sample to sync with master clock
  // aR    =    aL                ; right channel same as left

  BPS:i = i(gBPM) / 60
  kmetro = metro(BPS)                           // metronome used for triggering random parameter changes

  // call UDO
  // output        opcode            input |   bpm      | subdivision | bar_length | phrase_length | num.of_repeats | stutter_speed | stutter_chance
  bbcutL:a, bbcutR:a BBCutIteration aL, aR, i(gBPM) / 60, i(gksubdiv), i(gkbarlen), i(gkphrase), i(gkrepeats), i(gkstutspd), i(gkstutchnc), 1, i(gklayers)

  // filter
  freq:i = BPS * i(gkfltdiv)                    // frequency with which new filter cutoff values are generated

  cf1h:k = randomh:k(gkcfmin, gkcfmax, freq)    // sample and hold random frequency values
  cf1i:k = lineto(cf1h, 1 / freq)               // interpolate values
  cf1:k = ntrpol:k(cf1i, cf1h, gki_h)           // crossfade between interpolating and sample and hold type random values
  bbFltL:a = resonz(bbcutL, cf1, cf1 * gkbw, 2) // band-pass filter
  bbMixL:a = ntrpol:a(bbcutL, bbFltL, gFltMix)  // crossfade between unfiltered and filter audio signal
  cf2h:k = randomh:k(gkcfmin, gkcfmax, freq)    // right channel
  cf2i:k = lineto(cf2h, 1 / freq)
  cf2:k = ntrpol:k(cf2i, cf2h, gki_h)
  bbFltR:a = resonz(bbcutR, cf2, cf2 * gkbw, 2)
  bbMixR:a = ntrpol:a(bbcutR, bbFltR, gFltMix)

  // WGUIDE1
  chance:k = gWguideChnc
  dice:k = trandom(kmetro, 0, 1)
  if dice < chance then
  wguidemin:k = gWguidemin
  wguidemax:k = gWguidemax
  num:k = randomh:k(wguidemin, wguidemax, BPS)
  frq:a = interp(cpsmidinn(int(num)))
  kfb:k = randomi:k(0.8, 0.99, BPS / 4)
  kcf:k = randomi:k(800, 4000, BPS)
  bbMixL = wguide1(bbMixL * 0.7, frq, kcf, kfb)
  bbMixR = wguide1(bbMixR * 0.7, frq, kcf, kfb)
  endif

  // square mod
  chance = gSqModChnc                           // read in widgets
  sqmodmin:k = gSqmodmin
  sqmodmax:k = gSqmodmax
  DiceRoll:k = trandom(kmetro, 0, 1)            // new 'roll of the dice' upon each new time period
  if DiceRoll < chance then                     // if 'roll of the dice' is within chance boundary...
  ratei:k = randomi:k(sqmodmin, sqmodmax, BPS)  // interpolating random function for modulating waveform frequency
  rateh:k = randomh:k(sqmodmin, sqmodmax, BPS)  // sample and hold random function for modulating waveform frequency
  cross:k = randomi:k(0, 1, BPS)                // crossfader for morphing between interpolating and S&H functions
  rate:k = ntrpol:k(ratei, rateh, cross)        // create crossfaded rate function
  mod:a = lfo:a(1, cpsoct(rate), 2)             // modulating waveform (square waveform)
  kcf = limit:k(cpsoct(rate) * 4, 20, sr / 3)   // cutoff freq for filtering some of the high freq. content of the square wave
  mod = clfilt(mod, kcf, 0, 2)                  // low-pass filter square wave
  bbMixL = bbMixL * mod                         // ring modulate audio
  bbMixR = bbMixR * mod
  endif

  // fshift
  chance = gFshiftChnc                          // read in widgets
  dice = trandom(kmetro, 0, 1)                  // new 'roll of the dice' upon each new time period
  if dice < chance then                         // if 'roll of the dice' is within chance boundary...
  fshiftmin:k = gFshiftmin                      // read in widgets
  fshiftmax:k = gFshiftmax
  fsfrqi:k = randomi:k(fshiftmin, fshiftmax, BPS * 2) // interpolating random function for modulating waveform frequency
  fsfrqh:k = randomh:k(fshiftmin, fshiftmax, BPS * 2) // sample and hold random function for modulating waveform frequency
  cross = randomi:k(0, 1, BPS * 2)              // crossfader for morphing between interpolating and S&H functions
  fsfrq:k = ntrpol:k(fsfrqi, fsfrqh, cross)     // create crossfaded rate function modulating waveform (square waveform)
  bbMixL = FreqShifter(bbMixL, fsfrq, gsine)
  bbMixR = FreqShifter(bbMixR, fsfrq, gsine)
  endif

  rireturn                                      // return from reinitialisation pass to performance time passes

  mixL:a = sum:a(aL * (1 - gDryWet), bbMixL * gDryWet) // sum and mix dry signal and bbcut signal (left channel)
  mixR:a = sum:a(aR * (1 - gDryWet), bbMixR * gDryWet) // sum and mix dry signal and bbcut signal (right channel)

  outs (mixL * gkgain) * 0.3, (mixR * gkgain) * 0.3 // send audio to outputs
endin
</CsInstruments>
<CsScore>
i 1 0 14
i 2 0 14
e
</CsScore>
</CsoundSynthesizer>
