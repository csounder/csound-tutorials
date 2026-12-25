<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-softsync-modern.csd: Two Partikkels in Soft Sync
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Esempio Cap.9.6_partikkel-softsync

grev1@global:a init 0
grev2@global:a init 0

gwave1@global:i = ftgen(0, 0, 8193, 9, 1, 1, 0, 1.02, 0.28, 0, 0.98, 0.14, 0, 4, 0.22, 0, 7, 0.39, 0) // bell
gwave2@global:i = ftgen(0, 0, 1024, 10, 1, 0, 0.5, 0, 0, 0, 0, 0.1, 0, 0.1, 0, 0.1, 0, 0.1, 0, 0.1, 0, 0.05, 0, 0.05, 0, 0.05, 0, 0.05, 0, 0, 0, 0, 0, 0.1, 0, 0.1, 0, 0, 0, 0.1, 0, 0.1, 0, 0, 0, 0, 0, 0.1, 0, 0.1)
gwave3@global:i = ftgen(0, 0, 65537, 10, 1)
gwave4@global:i = ftgen(0, 0, 65537, 10, 1, 0.9, 0.8, 0.7, 0.6, 0.5, 0.4, 0.3, 0.2, 0.1)

gCosine@global:i = ftgen(0, 0, 8193, 9, 1, 1, 90)
gSigmoRise@global:i = ftgen(0, 0, 8193, 19, 0.5, 1, 270, 1) // rising sigmoid
gSigmoFall@global:i = ftgen(0, 0, 8193, 19, 0.5, 1, 90, 1) // falling sigmoid

opcode partikkel_softsync(amp:i, grainrate:k, grainsize:k, kgrainFreq:k, osc2Dev:i, MaxSync:i, wave1:i, wave2:i, wave3:i, wave4:i, attack:i, decay:i, iCosine:i):(a, a)

  // read input parameters

  kgrainfreq:k = grainrate            // grains per second
  distribution:k = 0                  // periodic grain distribution
  disttab:i = -1                      // (default) flat distribution used
  // for grain distribution
  sync:a = a(0)                       // no sync input
  env2amt:k = 0                       // no secondary enveloping
  env2tab:i = -1                      // default secondary envelope (flat)
  env_attack:i = attack               // default attack envelope (flat)
  env_decay:i = decay                 // default decay envelope (flat)
  sustain_amount:k = 0.6              // time (in fraction of grain dur) at
  // sustain level for each grain
  a_d_ratio:k = 0.1                   // balance between attack and decay time
  duration:k = grainsize              // set grain duration in ms
  // kamp  = p4          ; amp
  gainmasks:i = -1                    // (default) no gain masking
  wavfreq:k = kgrainFreq              // fundamental frequency of source waveform
  sweepshape:k = 0                    // shape of frequency sweep (0=no sweep)
  wavfreqstarttab:i = -1              // default frequency sweep start
  // (value in table = 1, which give
  // no frequency modification)
  wavfreqendtab:i = -1                // default frequency sweep end
  // (value in table = 1, which give
  // no frequency modification)
  wavfm:a = a(0)                      // FM input
  fmamptab:i = -1                     // default FM scaling (=1)
  fmenv:k = -1                        // default FM envelope (flat)
  icosine:i = iCosine                 // cosine ftable
  TrainCps:k = kgrainfreq             // set trainlet cps equal to grain
  // rate for single-cycle trainlet in
  // each grain
  numpartials:k = 1                   // number of partials in trainlet
  chroma:k = 1                        // balance of partials in trainlet

  channelmasks:i = -1                 // (default) no channel masking,
  // all grains to output 1
  randommask:k = 0                    // no random grain masking
  waveform1:k = wave1                 // source waveforms
  waveform2:k = wave2
  waveform3:k = wave3
  waveform4:k = wave4
  waveamptab:i = -1                   // mix of 4 source waveforms and
  // trainlets (set to default)
  samplepos1:a = a(1)                 // phase offset for reading source waveform
  samplepos2:a = a(1)
  samplepos3:a = a(1)
  samplepos4:a = a(1)
  wavekey1:k = 1                      // original key for source waveform
  wavekey2:k = 1
  wavekey3:k = 1
  wavekey4:k = 1
  max_grains:i = 100                  // max grains per k period
  opcode_id:i = 1                     // id of opcode, linking partikkel
  // to partikkelsync

  a1:a = partikkel(kgrainfreq, distribution, disttab, sync, env2amt, env2tab, env_attack, env_decay, sustain_amount, a_d_ratio, duration, amp, gainmasks, wavfreq, sweepshape, wavfreqstarttab, wavfreqendtab, wavfm, fmamptab, fmenv, icosine, TrainCps, numpartials, chroma, channelmasks, randommask, waveform1, waveform2, waveform3, waveform4, waveamptab, samplepos1, samplepos2, samplepos3, samplepos4, wavekey1, wavekey2, wavekey3, wavekey4, max_grains, opcode_id)

  sync1:a = partikkelsync(opcode_id)  // clock pulse output of the
  // partikkel instance above
  syncGravity:k = line:k(0, p3, MaxSync) // strength of synchronization
  phase2:a init 0
  syncPolarity:a = limit:a((int(phase2 * 2) * 2) - 1, -1, 1)
  // use the phase of partikkelsync instance 2 to find sync
  // polarity for partikkel instance 2.
  // If the phase of instance 2 is less than 0.5, we want to
  // nudge it down when synchronizing,
  // and if the phase is > 0.5 we want to nudge it upwards.
  sync1 = sync1 * syncGravity * syncPolarity // prepare sync signal
  // with polarity and strength

  grainfreq2:k = grainrate * osc2Dev  // grains per second for second partikkel instance
  opcode_id2:i = 2

  a2:a = partikkel(grainfreq2, distribution, disttab, sync1, env2amt, env2tab, env_attack, env_decay, sustain_amount, a_d_ratio, duration, amp, gainmasks, wavfreq, sweepshape, wavfreqstarttab, wavfreqendtab, wavfm, fmamptab, fmenv, icosine, TrainCps, numpartials, chroma, channelmasks, randommask, waveform1, waveform2, waveform3, waveform4, waveamptab, samplepos1, samplepos2, samplepos3, samplepos4, wavekey1, wavekey2, wavekey3, wavekey4, max_grains, opcode_id2)

  sync2:a, phase2 partikkelsync opcode_id2
  // clock pulse and phase
  // output of the partikkel instance above,
  // we will only use the phase

  // outs a1,a2

  xout a1, a2                         // write output

endop

instr 1
  // numeri controller midi
  // 1 = rate
  // 2 = size
  // 3 = sincronizzazione due istanze partikkel
  // 4 = deviazione rate seconda istanza partikkel
  // 5 = cutoff filtro
  // 6 = resonance filtro
  // 7 = ilevel reverb
  amp:i = 0.6 * p5 / 127
  grainFreq:i = cpsmidinn(p4)
  grainrate:k init 0.1                // controller 1, .1 to 50
  grainsize:k init 25.05              // controller 2, .1 to 50
  osc2Dev:i = 2.55                    // controller 3, .1 to 5
  MaxSync:i = 2.55                    // controller 4, .1 to 5
  wave1:i = gwave1
  wave2:i = gwave2
  wave3:i = gwave3
  wave4:i = gwave4
  attack:i = gSigmoRise
  decay:i = gSigmoFall
  Cosine:i = gCosine

  a1:a, a2:a partikkel_softsync amp, grainrate, grainsize, grainFreq, osc2Dev, MaxSync, wave1, wave2, wave3, wave4, attack, decay, Cosine

  filtfreq:k init 10050               // controller 5, 100 to 20000
  filtreso:k init 0.5                 // controller 6, .1 to .9

  filtL:a = moogvcf2(a1, filtfreq, filtreso)
  filtR:a = moogvcf2(a2, filtfreq, filtreso)

  env:a = linsegr:a(0, 0.1, 1, 0.3, 0.5, 0.2, 0)

  outs filtL * env, filtR * env

  grev1 = filtL + grev1
  grev2 = filtR + grev2

endin

instr 2
  level:k init 0.72                   // controller 7, 0 to .9
  a1:a, a2:a reverbsc grev1, grev2, level, 12000, sr, 0.5, 1

  outs a1, a2

  grev1 = 0
  grev2 = 0
endin
</CsInstruments>
<CsScore>
i 2 0 14
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
