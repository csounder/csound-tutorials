<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-monoclassic-modern.csd: Mono Classic
// Unknown author. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gmod1freq_@global:k init 5        // Modulator: Modulation 1 frequency, 0 to 400
gmod1freq@global:k init 5
gmod1wf@global:k init 0           // Modulator: Modulation 1 waveform, 0 to 1
gmod1menu1@global:k init 0        // Modulator: Modulation 1 menu 1, 0 to 3
gmod1menu1atten_@global:k init 0  // Modulator: Modulation 1 menu 1 attenuation, 0 to 1
gmod1menu1atten@global:k init 0
gmod1menu2@global:k init 0        // Modulator: Modulation 1 menu 2, 0 to 2
gmod1menu2atten_@global:k init 0  // Modulator: Modulation 1 menu 2 attenuation, 0 to 1
gmod1menu2atten@global:k init 0
gmod1menu3@global:k init 0        // Modulator: Modulation 1 menu 3, 0 to 4
gmod1menu3atten_@global:k init 0  // Modulator: Modulation 1 menu 3 attenuation, 0 to 1
gmod1menu3atten@global:k init 0
gmod2freq_@global:k init 0.4      // Modulator: Modulation 2 frequency, 0 to 400
gmod2freq@global:k init 0.4
gmod2wf@global:k init 0           // Modulator: Modulation 2 waveform, 0 to 1
gmod2menu1@global:k init 0        // Modulator: Modulation 2 menu 1, 0 to 2
gmod2menu1atten_@global:k init 0  // Modulator: Modulation 2 menu 1 attenuation, 0 to 1
gmod2menu1atten@global:k init 0
gmod2menu2@global:k init 0        // Modulator: Modulation 2 menu 2, 0 to 2
gmod2menu2atten_@global:k init 0  // Modulator: Modulation 2 menu 2 attenuation, 0 to 1
gmod2menu2atten@global:k init 0
gmod2menu3@global:k init 0        // Modulator: Modulation 2 menu 3, 0 to 4
gmod2menu3atten_@global:k init 0  // Modulator: Modulation 2 menu 3 attenuation, 0 to 1
gmod2menu3atten@global:k init 0
gpbrng@global:k init 0            // Pitchbend, 0 to 24
gcenttmp@global:k init 0          // Cents, -99 to 99
gsemi@global:k init 0             // Semitones, -7 to 7
gwvsl1@global:k init 0            // Oscillator 1: Waveform, 0 to 1
gcrs1@global:k init 1             // Oscillator 1: Coarse, 1 to 4
gpwm_@global:k init 0.5           // Oscillator 1: PWM, 0.05 to 0.95
gpwm@global:k init 0.5
gwvsl2@global:k init 0            // Oscillator 2: Waveform, 0 to 2
gcrs2@global:k init 1             // Oscillator 2: Coarse, 1 to 4
gfine_@global:k init 0            // Oscillator 2: Fine, -0.99 to 0.99
gfine@global:k init 0
gosc1lvl_@global:k init 0.75      // Oscillator 1: Level, 0 to 1
gosc1lvl@global:k init 0.75
gosc2lv1_@global:k init 0.75      // Oscillator 2: Level, 0 to 1
gosc2lv1@global:k init 0.75
gnoiselvl_@global:k init 0        // Noise level, 0 to 1
gnoiselvl@global:k init 0
gatt@global:k init 0.005          // Amplitude: Attack, 0.001 to 5
gdec@global:k init 0.001          // Amplitude: Decay, 0.001 to 5
gsus@global:k init 1              // Amplitude: Sustain, 0.001 to 1
grel@global:k init 0.2            // Amplitude: Release, 0.001 to 5
gfatt@global:k init 0.05          // Filter: Attack, 0.001 to 5
gfdec@global:k init 0.3           // Filter: Decay, 0.001 to 5
gfsus@global:k init 0.5           // Filter: Sustain, 0.001 to 1
gfrel@global:k init 0.2           // Filter: Release, 0.001 to 5
gbp1cf_@global:k init 500         // Filter: Filter 1 cutoff, 25 to 200
gbp1cf@global:k init 500
gbp2cf_@global:k init 1500        // Filter: Filter 2 cutoff, 400 to 1200
gbp2cf@global:k init 1500
gbp1res_@global:k init 4          // Filter: Filter 1 resonance, 1 to 50
gbp1res@global:k init 4
gbp2res_@global:k init 4          // Filter: Filter 2 resonance, 1 to 20
gbp2res@global:k init 4
gmcf_@global:k init 1             // Master filter cutoff, 0.001 to 15
gmcf@global:k init 1

turnon 10
turnon 100
turnon 1000

gsine@global:i = ftgen(1, 0, 4096, 10, 1)
instr 1999                        // the end
  event_i "e", 0, 8
endin

instr 1000                        // Modulation gks

  // mod 1 ******************************************************************************* CONTROL

  gmod1freq = port(gmod1freq_, 0.01)

  if (gmod1wf == 0) then
  gmod1sine@global:k = 1          // chooses sine waveform mod 1
  gmod1noise@global:k = 0
  elseif (gmod1wf == 1) then
  gmod1sine = 0
  gmod1noise = 1                  // chooses noise generator mod 1
  endif

  // 1menu 1  FREQUENCY MOD CONTROL
  gmod1menu1atten = port(gmod1menu1atten_, 0.01)

  if (gmod1menu1 == 0) then
  gmod2mod1@global:k = gmod1menu1atten // modulates freq of mod2
  gosc1mod1@global:k = 0
  gosc2mod1@global:k = 0
  gosc1pwmmod1@global:k = 0
  elseif (gmod1menu1 == 1) then
  gosc1mod1 = gmod1menu1atten     // modulates freq of osc1
  gmod2mod1 = 0
  gosc2mod1 = 0
  gosc1pwmmod1 = 0
  elseif (gmod1menu1 == 2) then
  gosc2mod1 = gmod1menu1atten     // modulates freq of osc2
  gmod2mod1 = 0
  gosc1mod1 = 0
  gosc1pwmmod1 = 0
  elseif (gmod1menu1 == 3) then
  gosc1pwmmod1 = gmod1menu1atten  // modulates pwm of osc1
  gmod2mod1 = 0
  gosc1mod1 = 0
  gosc2mod1 = 0
  endif

  // 1menu 2  AMPLITUDE MOD CONTROL
  gmod1menu2atten = port(gmod1menu2atten_, 0.01)

  if (gmod1menu2 == 0) then
  gosc1ampmod1@global:k = gmod1menu2atten // modulates amp of osc1
  gosc2ampmod1@global:k = 0
  gnoiseampmod1@global:k = 0
  elseif (gmod1menu2 == 1) then
  gosc2ampmod1 = gmod1menu2atten  // modulates amp of osc2
  gnoiseampmod1 = 0
  gosc1ampmod1 = 0
  elseif (gmod1menu2 == 2) then
  gnoiseampmod1 = gmod1menu2atten // modulates amp of noise
  gosc1ampmod1 = 0
  gosc2ampmod1 = 0
  endif

  // 1menu 3 FILTER MOD  CONTROL
  gmod1menu3atten = port(gmod1menu3atten_, 0.01)

  if (gmod1menu3 == 0) then
  gbpcf1mod1@global:k = gmod1menu3atten // modulates cf of bp1
  gbpcf2mod1@global:k = 0
  gbpreso1mod1@global:k = 0
  gbpreso2mod1@global:k = 0
  gmcfmod1@global:k = 0
  elseif (gmod1menu3 == 1) then
  gbpcf2mod1 = gmod1menu3atten    // modulates cf of bp2
  gbpcf1mod1 = 0
  gbpreso1mod1 = 0
  gbpreso2mod1 = 0
  gmcfmod1 = 0
  elseif (gmod1menu3 == 2) then
  gbpreso1mod1 = gmod1menu3atten  // modulates reso of bp1
  gbpcf1mod1 = 0
  gbpcf2mod1 = 0
  gbpreso2mod1 = 0
  gmcfmod1 = 0
  elseif (gmod1menu3 == 3) then
  gbpreso2mod1 = gmod1menu3atten  // modulates reso of bp2
  gbpcf1mod1 = 0
  gbpcf2mod1 = 0
  gbpreso1mod1 = 0
  gmcfmod1 = 0
  elseif (gmod1menu3 == 4) then
  gmcfmod1 = gmod1menu3atten      // modulates master cf
  gbpcf1mod1 = 0
  gbpcf2mod1 = 0
  gbpreso1mod1 = 0
  gbpreso2mod1 = 0
  endif

  // mod 2 ******************************************************************************** CONTROL

  gmod2freq = port(gmod2freq_, 0.01)

  if (gmod2wf == 0) then
  gmod2wfsel@global:k = 1         // Chooses triangle
  elseif (gmod2wf == 1) then
  gmod2wfsel = 2                  // chooses square
  endif

  // 2menu 1   FREQUENCY MOD CONTROL
  gmod2menu1atten = port(gmod2menu1atten_, 0.01)

  if (gmod2menu1 == 0) then
  gosc1mod2@global:k = gmod2menu1atten // modulates freq of osc1
  gosc2mod2@global:k = 0
  gosc1pwmmod2@global:k = 0
  elseif (gmod2menu1 == 1) then
  gosc2mod2 = gmod2menu1atten     // modulates freq of osc2
  gosc1mod2 = 0
  gosc1pwmmod2 = 0
  elseif (gmod2menu1 == 2) then
  gosc1pwmmod2 = gmod2menu1atten  // modulates pwm of osc1
  gosc1mod2 = 0
  gosc2mod2 = 0
  endif

  // 2menu 2   AMPLITUDE MOD CONTROL
  gmod2menu2atten = port(gmod2menu2atten_, 0.01)

  if (gmod2menu2 == 0) then
  gosc1ampmod2@global:k = gmod2menu2atten // modulates amp of osc1
  gosc2ampmod2@global:k = 0
  gnoiseampmod2@global:k = 0
  elseif (gmod2menu2 == 1) then
  gosc2ampmod2 = gmod2menu2atten  // modulates amp of osc2
  gnoiseampmod2 = 0
  gosc1ampmod2 = 0
  elseif (gmod2menu2 == 2) then
  gnoiseampmod2 = gmod2menu2atten // modulates amp of noise
  gosc1ampmod2 = 0
  gosc2ampmod2 = 0
  endif

  // 2menu 3   FILTER MOD
  gmod2menu3atten = port(gmod2menu3atten_, 0.01)

  if (gmod2menu3 == 0) then
  gbpcf1mod2@global:k = gmod2menu3atten // modulates cf of bp1
  gbpcf2mod2@global:k = 0
  gbpreso1mod2@global:k = 0
  gbpreso2mod2@global:k = 0
  gmcfmod2@global:k = 0
  elseif (gmod2menu3 == 1) then
  gbpcf2mod2 = gmod2menu3atten    // modulates cf of bp2
  gbpcf1mod2 = 0
  gbpreso1mod2 = 0
  gbpreso2mod2 = 0
  gmcfmod2 = 0
  elseif (gmod2menu3 == 2) then
  gbpreso1mod2 = gmod2menu3atten  // modulates reso of bp1
  gbpcf1mod2 = 0
  gbpcf2mod2 = 0
  gbpreso2mod2 = 0
  gmcfmod2 = 0
  elseif (gmod2menu3 == 3) then
  gbpreso2mod2 = gmod2menu3atten  // modulates reso of bp2
  gbpcf1mod2 = 0
  gbpcf2mod2 = 0
  gbpreso1mod2 = 0
  gmcfmod2 = 0
  elseif (gmod2menu3 == 4) then
  gmcfmod2 = gmod2menu3atten      // modulates master cf
  gbpcf1mod2 = 0
  gbpcf2mod2 = 0
  gbpreso1mod2 = 0
  gbpreso2mod2 = 0
  endif

endin

instr 100

  // master      CONTROL

  // osc 1 params  CONTROL
  if (gwvsl1 == 0) then
  gosc1wfsel@global:k = 12        // chooses triangle
  elseif (gwvsl1 == 1) then
  gosc1wfsel = 2                  // chooses pwm
  endif
  gpwm = port(gpwm_, 0.01)

  // osc 2 params  CONTROL
  if (gwvsl2 == 0) then
  gosc2wfsel@global:k = 12        // chooses triangle
  elseif (gwvsl2 == 1) then
  gosc2wfsel = 2                  // chooses pwm
  elseif (gwvsl2 == 2) then
  gosc2wfsel = 0                  // Chooses saw
  endif
  gfine = port(gfine_, 0.01)

  // mixer   CONTROL
  gosc1lvl = port(gosc1lvl_, 0.01)
  gosc2lv1 = port(gosc2lv1_, 0.01)
  gnoiselvl = port(gnoiselvl_, 0.01)

  // env 1 params  CONTROL

  // env 2 params  CONTROL

  // filter params  CONTROL
  gbp1cf = port(gbp1cf_, 0.01)
  gbp2cf = port(gbp2cf_, 0.01)
  gbp1res = port(gbp1res_, 0.01)
  gbp2res = port(gbp2res_, 0.01)
  gmcf = port(gmcf_, 0.01)

endin

instr 1                           // Mh Bass

  // Master CONTROLLED

  bend:k init 0
  centtmp:k = gcenttmp
  kcent:k = centtmp * 0.01
  semi:k = gsemi
  fine:k = gfine
  midinn:i = p4
  frq1:k = cpsmidinn(midinn + semi + kcent + bend)
  frq2:k = cpsmidinn(midinn + semi + kcent + bend + fine)
  iamp:i = 10000 * p5 / 127

  // mod 1 (sine / gaussian noise)  CONTROLLED
  flfo:k = gmod1freq
  lfo1:k = lfo:k(1, flfo)
  gaus:k = gaussi:k(1000, 0.01, flfo)
  mod1:k = ((lfo1 * gmod1sine) + (gaus * gmod1noise))

  // mod 2 (triangle / square)  CONTROLLED
  flfo2:k = gmod2freq * (1 + (gmod2mod1 * mod1))
  lfo2:k = lfo:k(1, flfo2, i(gmod2wfsel))
  mod2:k = lfo2

  // amplitude envelope  CONTROLLED
  att:i = i(gatt)
  dec:i = i(gdec)
  slev:i = i(gsus)
  rel:i = i(grel)
  env:k = madsr:k(att, dec, slev, rel)

  // filter envelope   CONTROLLED
  att2:i = i(gfatt)
  dec2:i = i(gfdec)
  slev2:i = i(gfsus)
  rel2:i = i(gfrel)
  env2:k = madsr:k(att2, dec2, slev2, rel2)

  // oscillator 1 (square/triangle)
  kamp:k = iamp * env * (1 + (gosc1ampmod1 * mod1)) * (1 + (gosc1ampmod2 * mod2))
  cps:k = (frq1 * gcrs1) * (1 + (gosc1mod1 * mod1)) * (1 + (gosc1mod2 * mod2))
  imode:i = i(gosc1wfsel)
  kpw:k = gpwm * (1 + (gosc1pwmmod1 * mod1)) * (1 + (gosc1pwmmod2 * mod2))
  kphs:k = 0
  nyx:i = 0.45                    // .5 full bandwidth(from samplerate)
  avco:a = vco2(kamp, cps, imode, kpw, kphs, nyx)
  avco = dam(avco, 4000, 0.8, 0.2, 0.05, 0.1)

  // oscillator 2 (Saw/Square/Triangle)
  amp2:k = iamp * env * (1 + (gosc2ampmod1 * mod1)) * (1 + (gosc2ampmod2 * mod2))
  cps2:k = ((2 * frq2 * gcrs2)) * (1 + (gosc2mod1 * mod1)) * (1 + (gosc2mod2 * mod2))
  mode2:i = i(gosc2wfsel)
  pw2:k = 0.46
  phs2:k = 0
  nyx2:i = 0.38                   // .5 full bandwidth(from samplerate)
  avco2:a = vco2(amp2, cps2, mode2, pw2, phs2, nyx2)
  avco2 = dam(avco2, 4000, 0.8, 0.2, 0.05, 0.1)

  // noise generator
  amp3:k = (iamp / 10) * env * (1 + (gnoiseampmod1 * mod1)) * (1 + (gnoiseampmod2 * mod2))
  anoise:a = fractalnoise(amp3, 2)

  // mixer
  osc:a = ((avco * gosc1lvl) + (avco2 * gosc2lv1) + (anoise * gnoiselvl)) / 3

  // filter (double bandpass)

  mcf:k = gmcf * (1 + (gmcfmod1 * mod1)) * (1 + (gmcfmod2 * mod2))

  kfilt:k = mcf * gbp1cf * env2 * (1 + (gbpcf1mod1 * mod1)) * (1 + (gbpcf1mod2 * mod2))
  res:k = gbp1res * (1 + (gbpreso1mod1 * mod1)) * (1 + (gbpreso1mod2 * mod2))
  modef:i = 2
  afilt:a = bqrez(osc, limit(kfilt, 1, sr * 0.45), max(0.001, res), modef) // mode 0 lowpass, 1 highpass, 2 bandpass, 3 bandreject, 4 allpass
  aout:a = balance(afilt, osc)

  kfilt2:k = mcf * gbp2cf * env2 * (1 + (gbpcf2mod1 * mod1)) * (1 + (gbpcf2mod2 * mod2))
  res2:k = gbp2res * (1 + (gbpreso2mod1 * mod1)) * (1 + (gbpreso2mod2 * mod2))
  modef2:i = 2
  afilt2:a = bqrez(osc, limit(kfilt2, 1, sr * 0.45), max(0.001, res2), modef2) // mode 0 lowpass, 1 highpass, 2 bandpass, 3 bandreject, 4 allpass
  out2:a = balance(afilt2, osc)

  // output
  aout = (aout + out2)            // master level

  aout = limit:a(aout, 0, 30000)
  outs (aout / 32768) * 1.5, (aout / 32768) * 1.5
endin

instr 10                          // Voice Stealer

  kinstr:k init 1
  kactive:k = active:k(kinstr)
  // polling retained, no console writes
  if kactive > 1 then
  turnoff2 kinstr, 1, 0
  endif
endin
</CsInstruments>
<CsScore>
i 1999 0 8  // stops after 8 seconds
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
