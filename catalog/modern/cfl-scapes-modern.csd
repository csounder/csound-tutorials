<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-scapes-modern.csd: Scapes
// Unknown author. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gpbrng@global:k init 0                             // Pitchbend, 0 to 24
gcenttmp@global:k init 0                           // Cents, -99 to 99
gsemi@global:k init -7                             // Semitones, -7 to 7
gport@global:k init 0                              // Portamento
gscanshp@global:k init 0                           // Scan option, 0 to 1
gscanlvl@global:k init 0.75                        // Scan level, 0 to 1
goscilwv@global:k init 0                           // Oscillator waveform, 0 to 1
goscillvl@global:k init 0.75                       // Oscillator level, 0 to 1
gattack@global:k init 0.001                        // Envelope: Attack, 0.001 to 4
gdecay@global:k init 0.001                         // Envelope: Decay, 0.001 to 4
gsustain@global:k init 1                           // Envelope: Sustain, 0 to 1
grelease@global:k init 1.75                        // Envelope: Release, 0.001 to 4
gbpcf1@global:k init 0.5                           // Filter 1: Cutoff, 0.01 to 4
gbpcf2@global:k init 0.7                           // Filter 2: Cutoff, 0.01 to 4
gbpreso1@global:k init 0.01                        // Filter 1: Resonance, 0.01 to 2
gbpreso2@global:k init 0.01                        // Filter 2: Resonance, 0.01 to 2
gfiltpan1@global:k init 0.5                        // Filter 1: Pan, 0 to 1
gfiltpan2@global:k init 0.5                        // Filter 2: Pan, 0 to 1
gpreverb@global:k init 0.85                        // Pre reverb, 0.001 to 0.99
gpostverb@global:k init 0.85                       // Post reverb, 0.001 to 0.99
gmod1menu@global:k init 0                          // Modulation 1: Menu, 0 to 5
gmod1freq@global:k init 0                          // Modulation 1: Frequency, 0 to 127
gmod1atten@global:k init 0                         // Modulation 1: Attenuation, 0 to 1
gmod2menu@global:k init 0                          // Modulation 2: Menu, 0 to 5
gmod2freq@global:k init 0                          // Modulation 2: Frequency, 0 to 127
gmod2atten@global:k init 0                         // Modulation 2: Attenuation, 0 to 1

turnon 10
turnon 100
turnon 1000

gften100@global:i = ftgen(100, 0, 4096, 10, 1)
gtfen1000@global:i = ftgen(1000, 0, 4096, 10, 1, 0.5, 0.33, 0.25, 0.2, 0.167, 0.142, 0.125, 0.11, 0.1)

gften1@global:i = ftgen(1, 0, 128, 7, 0, 64, 1, 64, 0) // initial condition
gften2@global:i = ftgen(2, 0, 128, -7, 1, 128, 1)  // masses
// giften3 ftgen  3, 0, 16384, -23, "cylinder-128,8" ;spring matrix
// giften3 ftgen  33, 0, 128, -23, "cylinder-128,8"  ;spring matrix
gften4@global:i = ftgen(4, 0, 128, -7, 0, 128, 2)  // centering force
gften5@global:i = ftgen(5, 0, 128, -7, 1, 128, 1)  // damping
gften6@global:i = ftgen(6, 0, 128, -7, -0.0, 128, 0.0) // initial velocity
gften7@global:i = ftgen(7, 0, 128, -5, 0.001, 128, 128) // trajectory
gften77@global:i = ftgen(77, 0, 128, -5, 0.5, 64, 1, 64, 0.001) // trajectory
instr 1999                                         // the end
  event_i "e", 0, 10
endin

instr 10

  gscanstif@global:k = 7
  goscwvform@global:k = 100

  if (gscanshp == 0) then
  gscanstif = 7
  glimit@global:k = 1
  elseif (gscanshp == 1) then
  gscanstif = 77
  glimit = 2
  endif

  if (goscilwv == 0) then
  goscwvform = 100
  elseif (goscilwv == 1) then
  goscwvform = 1000
  endif

endin

instr 1000                                         // gk controls from max for the mod1 mod2 sections

  if (gmod1menu == 0) then
  gmod1scanlvl@global:k = gmod1atten
  gmod1osclvl@global:k = 0
  gmod1bpcf1@global:k = 0
  gmod1bpcf2@global:k = 0
  gmod1pan1@global:k = 0
  gmod1pan2@global:k = 0
  elseif (gmod1menu == 1) then
  gmod1scanlvl = 0
  gmod1osclvl = gmod1atten
  gmod1bpcf1 = 0
  gmod1bpcf2 = 0
  gmod1pan1 = 0
  gmod1pan2 = 0
  elseif (gmod1menu == 2) then
  gmod1scanlvl = 0
  gmod1osclvl = 0
  gmod1bpcf1 = gmod1atten
  gmod1bpcf2 = 0
  gmod1pan1 = 0
  gmod1pan2 = 0
  elseif (gmod1menu == 3) then
  gmod1scanlvl = 0
  gmod1osclvl = 0
  gmod1bpcf1 = 0
  gmod1bpcf2 = gmod1atten
  gmod1pan1 = 0
  gmod1pan2 = 0
  elseif (gmod1menu == 4) then
  gmod1scanlvl = 0
  gmod1osclvl = 0
  gmod1bpcf1 = 0
  gmod1bpcf2 = 0
  gmod1pan1 = gmod1atten
  gmod1pan2 = 0
  elseif (gmod1menu == 5) then
  gmod1scanlvl = 0
  gmod1osclvl = 0
  gmod1bpcf1 = 0
  gmod1bpcf2 = 0
  gmod1pan1 = 0
  gmod1pan2 = gmod1atten
  endif

  if (gmod2menu == 0) then
  gmod2scanlvl@global:k = gmod2atten
  gmod2osclvl@global:k = 0
  gmod2bpcf1@global:k = 0
  gmod2bpcf2@global:k = 0
  gmod2pan1@global:k = 0
  gmod2pan2@global:k = 0
  elseif (gmod2menu == 1) then
  gmod2scanlvl = 0
  gmod2osclvl = gmod2atten
  gmod2bpcf1 = 0
  gmod2bpcf2 = 0
  gmod2pan1 = 0
  gmod2pan2 = 0
  elseif (gmod2menu == 2) then
  gmod2scanlvl = 0
  gmod2osclvl = 0
  gmod2bpcf1 = gmod2atten
  gmod2bpcf2 = 0
  gmod2pan1 = 0
  gmod2pan2 = 0
  elseif (gmod2menu == 3) then
  gmod2scanlvl = 0
  gmod2osclvl = 0
  gmod2bpcf1 = 0
  gmod2bpcf2 = gmod2atten
  gmod2pan1 = 0
  gmod2pan2 = 0
  elseif (gmod2menu == 4) then
  gmod2scanlvl = 0
  gmod2osclvl = 0
  gmod2bpcf1 = 0
  gmod2bpcf2 = 0
  gmod2pan1 = gmod2atten
  gmod2pan2 = 0
  elseif (gmod2menu == 5) then
  gmod2scanlvl = 0
  gmod2osclvl = 0
  gmod2bpcf1 = 0
  gmod2bpcf2 = 0
  gmod2pan1 = 0
  gmod2pan2 = gmod2atten
  endif

endin

goscwvform init 1000
gscanstif init 7

instr 1                                            // scape

  mod1:k = lfo:k(1, gmod1freq)
  mod2:k = gaussi:k(1, 1, gmod2freq)
  mod2 = port(mod2, 0.1)

  // Master

  bend:k init 0
  centtmp:k = gcenttmp
  kcent:k = centtmp * 0.01
  semi:k = gsemi
  imidinn:i = p4
  kmidinn:k = port(imidinn, i(gport))
  frq1:k = cpsmidinn(imidinn + semi + kcent + bend)
  // kfrq1  port  kfrq1, i(gkport)
  iamp:i = 0.16 * p5 / 127

  // Generators

  osc:a = oscili:a(iamp * goscillvl * (1 + (gmod1osclvl * mod1)) * (1 + (gmod2osclvl * mod2)), frq1, i(goscwvform))

  kamp:k = iamp * gscanlvl * (1 + (gmod1scanlvl * mod1)) * (1 + (gmod2scanlvl * mod2))
  pch:k = frq1
  pos:i = 1
  mass:i = 2
  stiff:i = i(gscanstif)
  damp:i = 5
  vel:i = 6

  scan:a = scantable(kamp, pch, pos, mass, stiff, damp, vel)
  scan = dcblock(scan)
  scan = (scan / max(glimit, 0.001))

  adsr1:k = madsr:k(i(gattack), i(gdecay), i(gsustain), i(grelease))
  mix:a = (osc + scan) * adsr1

  // Filterings

  freq:k = 600 * gbpcf1 * (1 + gmod1bpcf1 * mod1) * (1 + gmod2bpcf1 * mod2)
  band:k = 400 * (1 - gbpreso1)
  filt:a = butterbp(mix, limit(freq, 1, sr * 0.45), max(band, 0.1))

  afL:a, afR:a pan2 filt, gfiltpan1 * (1 + gmod1pan1 * mod1) * (1 + gmod2pan1 * mod2)

  freq2:k = 2500 * gbpcf2 * (1 + gmod1bpcf2 * mod1) * (1 + gmod2bpcf2 * mod2)
  band2:k = 400 * (1 - gbpreso2)
  filt2:a = butterbp(mix, limit(freq2, 1, sr * 0.45), max(band2, 0.1))

  f2L:a, f2R:a pan2 filt2, gfiltpan2 * (1 + gmod1pan2 * mod1) * (1 + gmod2pan2 * mod2)

  kgain:k = 1

  aL:a = (afL + f2L) * kgain
  aR:a = (afR + f2R) * kgain

  // Reverberation / Control

  outL:a, outR:a reverbsc aL, aR, gpreverb, 10000  // Pre adsr Verb

  outL = butterhp(outL, 70)
  outR = butterhp(outR, 70)

  adsr2:k = madsr:k(i(gattack) * 0.6, i(gdecay) * 1.1, i(gsustain), i(grelease) * 1.5)

  outL = outL * adsr2
  outR = outR * adsr2

  left:a, right:a reverbsc outL, outR, gpostverb, 16000 // Post adsr Verb

  // aleft  balance  aleft, aL
  // aright balance aright, aR
  outs left * 3, right * 3

endin

instr 100                                          // Voice Stealer

  kinstr:k init 1
  kactive:k = active:k(kinstr)
  if kactive > 32 then
  turnoff2 kinstr, 1, 0
  endif
endin
</CsInstruments>
<CsScore>
i 1999 0 10  // stops after 10 seconds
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
