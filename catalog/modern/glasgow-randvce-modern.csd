<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// glasgow-randvce-modern.csd: Eighty Random Syllables
// Stuart Brown. From The Csound Catalog: University of Glasgow, students of Eduardo Miranda. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 4096, 10, 1)

// centre for music technology - glasgow university
// software synthesis and composition systems
// tutor: dr miranda
// student name: stuart brown
// instrument: randvce.orc
// human voice instrument for use with the
// random score generator "randvce.c"

// a csound instrument which uses subractive synthesis to produce a
// simplified physical model of the human vocal tract. it consists
// of a voicing source, a noise source, parallel and serial
// filters and an overall amplitude envelope.
// the instrument is capable of producing the vowel sounds /a/, /e/, /o/, /u/,
// capital /i/, and the "words" /wa/,/we/, and /ow/, through a combination
// of the above vowels. any of these 8 sounds can be selected using an
// 8 position "switch" (p19) in the score file
// formant frequencies, bandwidths, and amplitudes are set it in the
// orchestra file for the individual vowels as these are all constant values.
// the fundamental frequency, vibrato rate, amplitude of aspiration,
// amplitude envelope parameters, and switches for vowel sound selection,
// male/female voice and amplitude modulation of noise sources can be set
// via the p variables in the score file.

grvbsig@global:a init 0

// instrument 1

instr 1
  // parameters for vowel  /a/

  // serial filters
  f1a:i = 622.25                  // 1st FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
  bw1a:i = 80                     // 1st FORMANT'S BANDWIDTH (Hz)
  f2a:i = 1028                    // 2nd FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
  bw2a:i = 90                     // 2nd FORMANT'S BANDWIDTH (Hz)
  f3a:i = 2650                    // 3rd FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
  bw3a:i = 120                    // 3rd FORMANT'S BANDWIDTH (Hz)
  f4a:i = 2900                    // 4th FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
  bw4a:i = 130                    // 4th FORMANT'S BANDWIDTH (Hz)
  f5a:i = 3250                    // 5th FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
  bw5a:i = 140                    // 5th FORMANT'S BANDWIDTH (Hz)

  // parallel filters
  a2a:i = ampdb(64)               // 2nd FORMANT'S AMPLITUDE IN dB
  a3a:i = ampdb(63)               // 3rd FORMANT'S AMPLITUDE IN dB
  a4a:i = ampdb(62)               // 4th FORMANT'S AMPLITUDE IN dB
  a5a:i = ampdb(48)               // 5th FORMANT'S AMPLITUDE IN dB
  aba:i = ampdb(10)               // bypass amplitude in db

  // parameters for vowel  /e/

  // serial filters
  f1e:i = 400                     // 1st FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
  bw1e:i = 70                     // 1st FORMANT'S BANDWIDTH (Hz)
  f2e:i = 1700                    // 2nd FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
  bw2e:i = 80                     // 2nd FORMANT'S BANDWIDTH (Hz)
  f3e:i = 2600                    // 3rd FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
  bw3e:i = 100                    // 3rd FORMANT'S BANDWIDTH (Hz)
  f4e:i = 3200                    // 4th FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
  bw4e:i = 120                    // 4th FORMANT'S BANDWIDTH (Hz)
  f5e:i = 3580                    // 5th FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
  bw5e:i = 120                    // 5th FORMANT'S BANDWIDTH (Hz)

  // parallel filters
  a2e:i = ampdb(56)               // 2nd FORMANT'S AMPLITUDE IN dB
  a3e:i = ampdb(58)               // 3rd FORMANT'S AMPLITUDE IN dB
  a4e:i = ampdb(54)               // 4th FORMANT'S AMPLITUDE IN dB
  a5e:i = ampdb(50)               // 5th FORMANT'S AMPLITUDE IN dB
  abe:i = ampdb(10)               // bypass amplitude in db

  // parameters for vowel  /o/

  // serial filters
  f1o:i = 400                     // 1st FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
  bw1o:i = 40                     // 1st FORMANT'S BANDWIDTH (Hz)
  f2o:i = 800                     // 2nd FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
  bw2o:i = 80                     // 2nd FORMANT'S BANDWIDTH (Hz)
  f3o:i = 2600                    // 3rd FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
  bw3o:i = 100                    // 3rd FORMANT'S BANDWIDTH (Hz)
  f4o:i = 2800                    // 4th FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
  bw4o:i = 120                    // 4th FORMANT'S BANDWIDTH (Hz)
  f5o:i = 3000                    // 5th FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
  bw5o:i = 120                    // 5th FORMANT'S BANDWIDTH (Hz)

  // parallel filters
  a2o:i = ampdb(60)               // 2nd FORMANT'S AMPLITUDE IN dB
  a3o:i = ampdb(58)               // 3rd FORMANT'S AMPLITUDE IN dB
  a4o:i = ampdb(58)               // 4th FORMANT'S AMPLITUDE IN dB
  a5o:i = ampdb(44)               // 5th FORMANT'S AMPLITUDE IN dB
  abo:i = ampdb(10)               // bypass amplitude in db

  // parameters for vowel  /u/

  // serial filters
  f1u:i = 350                     // 1st FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
  bw1u:i = 40                     // 1st FORMANT'S BANDWIDTH (Hz)
  f2u:i = 600                     // 2nd FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
  bw2u:i = 60                     // 2nd FORMANT'S BANDWIDTH (Hz)
  f3u:i = 2700                    // 3rd FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
  bw3u:i = 100                    // 3rd FORMANT'S BANDWIDTH (Hz)
  f4u:i = 2900                    // 4th FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
  bw4u:i = 120                    // 4th FORMANT'S BANDWIDTH (Hz)
  f5u:i = 3300                    // 5th FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
  bw5u:i = 120                    // 5th FORMANT'S BANDWIDTH (Hz)

  // parallel filters
  a2u:i = ampdb(50)               // 2nd FORMANT'S AMPLITUDE IN dB
  a3u:i = ampdb(53)               // 3rd FORMANT'S AMPLITUDE IN dB
  a4u:i = ampdb(56)               // 4th FORMANT'S AMPLITUDE IN dB
  a5u:i = ampdb(44)               // 5th FORMANT'S AMPLITUDE IN dB
  abu:i = ampdb(10)               // bypass amplitude in db

  // the following code sets the vowel or combination of vowels to be used
  // depending on the value of p19 in the score file

  if p19 == 0 goto vowela         // sets the vowel to /a/
  if p19 == 1 goto vowele         // sets the vowel to /e/
  if p19 == 2 goto vowelo         // sets the vowel to /o/
  if p19 == 3 goto vowelu         // sets the vowel to /u/
  if p19 == 4 goto vowelatoe      // sets a vowel change from /a/ to /e/ = /i/
  if p19 == 5 goto vowelotoa      // sets a vowel change from /o/ to /a/ = "wa"
  if p19 == 6 goto vowelatoo      // sets a vowel change from /a/ to /o/ = "ow"
  if p19 == 7 goto vowelutoe      // sets a vowel change from /u/ to /e/ = "we"

  // if p19 = 0 set parameter values for vowel /a/

vowela:

  // serial filters
  kf1:k = f1a
  bw1:k = bw1a
  kf2:k = f2a
  bw2:k = bw2a
  kf3:k = f3a
  bw3:k = bw3a
  kf4:k = f4a
  bw4:k = bw4a
  kf5:k = f5a
  bw5:k = bw5a

  // parallel filters
  ka2:k = a2a
  ka3:k = a3a
  ka4:k = a4a
  ka5:k = a5a
  kab:k = aba

  goto generalpar                 // then go to initialisation of non vowel specific parameters

  // if p19 = 1 set parameter values for vowel /e/

vowele:

  // serial filters
  kf1 = f1e
  bw1 = bw1e
  kf2 = f2e
  bw2 = bw2e
  kf3 = f3e
  bw3 = bw3e
  kf4 = f4e
  bw4 = bw4e
  kf5 = f5e
  bw5 = bw5e

  // parallel filters
  ka2 = a2e
  ka3 = a3e
  ka4 = a4e
  ka5 = a5e
  kab = abe

  goto generalpar                 // then go to initialisation of non vowel specific parameters

  // if p19 = 2 set parameter values for vowel /o/

vowelo:

  // serial filters
  kf1 = f1o
  bw1 = bw1o
  kf2 = f2o
  bw2 = bw2o
  kf3 = f3o
  bw3 = bw3o
  kf4 = f4o
  bw4 = bw4o
  kf5 = f5o
  bw5 = bw5o

  // parallel filters
  ka2 = a2o
  ka3 = a3o
  ka4 = a4o
  ka5 = a5o
  kab = abo

  goto generalpar                 // then go to initialisation of non vowel specific parameters

  // if p19 = 3 set parameter values for vowel /u/

vowelu:

  // serial filters
  kf1 = f1u
  bw1 = bw1u
  kf2 = f2u
  bw2 = bw2u
  kf3 = f3u
  bw3 = bw3u
  kf4 = f4u
  bw4 = bw4u
  kf5 = f5u
  bw5 = bw5u

  // parallel filters
  ka2 = a2u
  ka3 = a3u
  ka4 = a4u
  ka5 = a5u
  kab = abu

  goto generalpar                 // then go to initialisation of non vowel specific parameters

  // if p19 = 4 set up envelopes to give
  // a change in vowel from /a/ to /e/ = capital letter /i/

vowelatoe:

  // serial filters
  envf1ae:k = linseg:k(f1a, p3, f1e)
  kf1 = envf1ae
  envbw1ae:k = linseg:k(bw1a, p3, bw1e)
  bw1 = envbw1ae
  envf2ae:k = linseg:k(f2a, p3, f2e)
  kf2 = envf2ae
  envbw2ae:k = linseg:k(bw2a, p3, bw2e)
  bw2 = envbw2ae
  envf3ae:k = linseg:k(f3a, p3, f3e)
  kf3 = envf3ae
  envbw3ae:k = linseg:k(bw3a, p3, bw3e)
  bw3 = envbw3ae
  envf4ae:k = linseg:k(f4a, p3, f4e)
  kf4 = envf4ae
  envbw4ae:k = linseg:k(bw4a, p3, bw4e)
  bw4 = envbw4ae
  envf5ae:k = linseg:k(f5a, p3, f5e)
  kf5 = envf5ae
  envbw5ae:k = linseg:k(bw5a, p3, bw5e)
  bw5 = envbw5ae

  // parallel filters
  enva2ae:k = linseg:k(a2a, p3, a2e)
  ka2 = enva2ae
  enva3ae:k = linseg:k(a3a, p3, a3e)
  ka3 = enva3ae
  enva4ae:k = linseg:k(a4a, p3, a4e)
  ka4 = enva4ae
  enva5ae:k = linseg:k(a5a, p3, a5e)
  ka5 = enva5ae
  envabae:k = linseg:k(aba, p3, abe)
  kab = envabae

  goto generalpar                 // then go to initialisation of non vowel specific parameters

  // if p19 = 5 set up envelopes to give
  // a change in vowel from /o/ to /a/  =  "wa"

vowelotoa:

  // serial filters
  envf1oa:k = linseg:k(f1o, p3 * 0.3, f1a, p3 * 0.7, f1a)
  kf1 = envf1oa
  envbw1oa:k = linseg:k(bw1o, p3 * 0.3, bw1a, p3 * 0.7, bw1a)
  bw1 = envbw1oa
  envf2oa:k = linseg:k(f2o, p3 * 0.3, f2a, p3 * 0.7, f2a)
  kf2 = envf2oa
  envbw2oa:k = linseg:k(bw2o, p3 * 0.3, bw2a, p3 * 0.7, bw2a)
  bw2 = envbw2oa
  envf3oa:k = linseg:k(f3o, p3 * 0.3, f3a, p3 * 0.7, f3a)
  kf3 = envf3oa
  envbw3oa:k = linseg:k(bw3o, p3 * 0.3, bw3a, p3 * 0.7, bw3a)
  bw3 = envbw3oa
  envf4oa:k = linseg:k(f4o, p3 * 0.3, f4a, p3 * 0.7, f4a)
  kf4 = envf4oa
  envbw4oa:k = linseg:k(bw4o, p3 * 0.3, bw4a, p3 * 0.7, bw4a)
  bw4 = envbw4oa
  envf5oa:k = linseg:k(f5o, p3 * 0.3, f5a, p3 * 0.7, f5a)
  kf5 = envf5oa
  envbw5oa:k = linseg:k(bw5o, p3 * 0.3, bw5a, p3 * 0.7, bw5a)
  bw5 = envbw5oa

  // parallel filters
  enva2oa:k = linseg:k(a2o, p3 * 0.3, a2a, p3 * 0.7, a2a)
  ka2 = enva2oa
  enva3oa:k = linseg:k(a3o, p3 * 0.3, a3a, p3 * 0.7, a3a)
  ka3 = enva3oa
  enva4oa:k = linseg:k(a4o, p3 * 0.3, a4a, p3 * 0.7, a4a)
  ka4 = enva4oa
  enva5oa:k = linseg:k(a5o, p3 * 0.3, a5a, p3 * 0.7, a5a)
  ka5 = enva5oa
  envaboa:k = linseg:k(abo, p3 * 0.3, aba, p3 * 0.7, aba)
  kab = envaboa

  goto generalpar                 // then go to initialisation of non vowel specific parameters

  // if p19 = 6 set up envelopes to give
  // a change in vowel from /a/ to /o/   = "ow"

vowelatoo:

  // serial filters

  envf1ao:k = linseg:k(f1a, p3, f1o)
  kf1 = envf1ao
  envbw1ao:k = linseg:k(bw1a, p3, bw1o)
  bw1 = envbw1ao
  envf2ao:k = linseg:k(f2a, p3, f2o)
  kf2 = envf2ao
  envbw2ao:k = linseg:k(bw2a, p3, bw2o)
  bw2 = envbw2ao
  envf3ao:k = linseg:k(f3a, p3, f3o)
  kf3 = envf3ao
  envbw3ao:k = linseg:k(bw3a, p3, bw3o)
  bw3 = envbw3ao
  envf4ao:k = linseg:k(f4a, p3, f4o)
  kf4 = envf4ao
  envbw4ao:k = linseg:k(bw4a, p3, bw4o)
  bw4 = envbw4ao
  envf5ao:k = linseg:k(f5a, p3, f5o)
  kf5 = envf5ao
  envbw5ao:k = linseg:k(bw5a, p3, bw5o)
  bw5 = envbw5ao

  // parallel filters
  enva2ao:k = linseg:k(a2a, p3, a2o)
  ka2 = enva2ao
  enva3ao:k = linseg:k(a3a, p3, a3o)
  ka3 = enva3ao
  enva4ao:k = linseg:k(a4a, p3, a4o)
  ka4 = enva4ao
  enva5ao:k = linseg:k(a5a, p3, a5o)
  ka5 = enva5ao
  envabao:k = linseg:k(aba, p3, abo)
  kab = envabao

  goto generalpar                 // then go to initialisation of non vowel specific parameters

  // if p19 = 7 set up envelopes to give
  // a change in vowel from /u/ to /e/    = "we"
vowelutoe:

  // serial filters

  envf1ue:k = linseg:k(f1u, p3 * 0.3, f1e, p3 * 0.7, f1e)
  kf1 = envf1ue
  envbw1ue:k = linseg:k(bw1u, p3 * 0.3, bw1e, p3 * 0.7, bw1e)
  bw1 = envbw1ue
  envf2ue:k = linseg:k(f2u, p3 * 0.3, f2e, p3 * 0.7, f2e)
  kf2 = envf2ue
  envbw2ue:k = linseg:k(bw2u, p3 * 0.3, bw2e, p3 * 0.7, bw2e)
  bw2 = envbw2ue
  envf3ue:k = linseg:k(f3u, p3 * 0.3, f3e, p3 * 0.7, f3e)
  kf3 = envf3ue
  envbw3ue:k = linseg:k(bw3u, p3 * 0.3, bw3e, p3 * 0.7, bw3e)
  bw3 = envbw3ue
  envf4ue:k = linseg:k(f4u, p3 * 0.3, f4e, p3 * 0.7, f4e)
  kf4 = envf4ue
  envbw4ue:k = linseg:k(bw4u, p3 * 0.3, bw4e, p3 * 0.7, bw4e)
  bw4 = envbw4ue
  envf5ue:k = linseg:k(f5u, p3 * 0.3, f5e, p3 * 0.7, f5e)
  kf5 = envf5ue
  envbw5ue:k = linseg:k(bw5u, p3 * 0.3, bw5e, p3 * 0.3, bw5e)
  bw5 = envbw5ue

  // parallel filters
  enva2ue:k = linseg:k(a2u, p3 * 0.3, a2e, p3 * 0.7, a2e)
  ka2 = enva2ue
  enva3ue:k = linseg:k(a3u, p3 * 0.3, a3e, p3 * 0.7, a3e)
  ka3 = enva3ue
  enva4ue:k = linseg:k(a4u, p3 * 0.3, a4e, p3 * 0.7, a4e)
  ka4 = enva4ue
  enva5ue:k = linseg:k(a5u, p3 * 0.3, a5e, p3 * 0.7, a5e)
  ka5 = enva5ue
  envabue:k = linseg:k(abu, p3 * 0.3, abe, p3 * 0.7, abe)
  kab = envabue

  goto generalpar                 // then go to initialisation of non vowel specific parameters

  // general parameters (set by p variables or independent of vowel selection)
generalpar:

  // voicing source
  kf0:k = p4                      // fundamental frequency (Hz)
  bgp:k = 2 * kf1                 // LPF'S CUTOFF FREQUENCY (Hz) - PARALLEL FILTERS (= 2*kf1)
  bgs:k = 2 * bgp                 // LPF'S CUTOFF FREQUENCY (Hz) - SERIAL FILTERS (= 2*kbgp)
  kav:k = ampdb(78)               // amplitude of normal voicing source (db)
  kqs:k = ampdb(72)               // amplitude of quasi-sinusoidal voicing source (db)
  kvr:k = p5                      // vibrato rate (Hz)

  // noise source
  kah:k = ampdb(p6)               // amplitude of aspiration signal (db)

  // envelope parameters
  dur:i = p3                      // total note duration
  atck:i = p7                     // attack begin value
  ia:i = p8                       // attack duration as percentage of total duration
  decay:i = p9                    // decay begin value
  id:i = p10                      // decay duration as percentage of total duration
  sust:i = p11                    // sustain begin value
  is:i = p12                      // sustain duration as percentage of total duration
  rels:i = p13                    // release begin value
  ir:i = p14                      // release duration as percentage of total duration
  end:i = p15                     // release end value

  // main instrument

  // jitter
  rnd1:k = randi:k(0.02, 0.05)    // three random
  rnd2:k = randi:k(0.02, 0.111)   // generators
  rnd3:k = randi:k(0.02, 1.219)   // summed and then used
  ksum:k = rnd1 + rnd2 + rnd3     // to vary the fundamental frequency
  fnd:k = (kf0 + (kf0 * ksum))    // randomly between plus and minus 6%

  // vibrato
  kaw:k = rand:k(0.03)            // vibrato width set to vary between
  kaw = abs(kaw) + 0.03           // 3% and 6% of the fundamental frequency
  vib:k = oscil:k((fnd * kaw), kvr, 1) // VIBRATO RATE = kvr
  fund:k = vib + fnd              // vibrato added to fundamental frequency

  // voicing source
  knh:k = int(11025 / kf0)
  pulsev:a = buzz(kav, fund, knh, 1) // pulse generator - normal voicing
  pulseqv:a = buzz(kqs, fund, knh, 1) // pulse generator - quasi-sinusoidal voicing
  lpfgv:a = reson(pulsev, 0, bgp * 1.414, 1) // low pass filters
  lpfgqv:a = reson(pulseqv, 0, bgp * 1.414, 1) // for smoothing
  lpfqs:a = reson(lpfgqv, 0, bgs * 1.414, 1)
  anv:a = balance(lpfgv, pulsev)  // normal
  qsv:a = balance(lpfqs, pulseqv) // and quasi-sinusoidal
  voicing:a = anv + qsv           // voicing combined

  // noise source
  arnd:a = rand:a(1)              // random generator
  if p17 == 0 goto nomodfric
  modf:a = oscil:a(0.5, fund, 2)  // AM fricative noise
  fric:a = (0.5 * arnd) + modf
  goto doaspir
nomodfric:                        // non-AM fricative noise
  fric = arnd
doaspir:
  kah = kah / 2                   // AM aspiration noise
  if p18 == 0 goto nomodaspir
  modh:a = oscil:a(kah, fund, 2)
  spir:a = (kah * arnd) + modh
  goto transfunc
nomodaspir:                       // non-AM aspiration noise
  spir = kah * arnd * 2
transfunc:

  // serial filters
  brfzc:a = voicing + spir
  bpf1c:a = reson(brfzc, kf1, bw1, 1) // 1st FORMANT
  bpf2c:a = reson(bpf1c, kf2, bw2, 1) // 2nd FORMANT
  bpf3c:a = reson(bpf2c, kf3, bw3, 1) // 3rd FORMANT
  bpf4c:a = reson(bpf3c, kf4, bw4, 1) // 4th FORMANT
  if p16 == 1 goto male
  bpf5c:a = bpf4c
  goto balancing
male:
  bpf5c = reson(bpf4c, kf5, bw5, 1) // 5th FORMANT
balancing:
  cascout:a = balance(bpf5c, voicing + spir) // output of serial filters

  // parallel filters
  bpf2p:a = reson(fric * ka2, kf2, bw2, 1) // 2nd FORMANT
  bpf3p:a = reson(fric * ka3, kf3, bw3, 1) // 3rd FORMANT
  bpf4p:a = reson(fric * ka4, kf4, bw4, 1) // 4th FORMANT
  bpf5p:a = reson(fric * ka5, kf5, bw5, 1) // 5th FORMANT
  bypass:a = fric * kab           // bypass
  parout:a = bpf2p + bpf3p + bpf4p + bpf5p + bypass // output of parallel filters

  // envelope
  env:k = linseg:k(atck, ia * dur, decay, id * dur, sust, is * dur, rels, ir * dur, end)
  aout:a = (cascout + parout) * env
  outall aout / 112993

endin
</CsInstruments>
<CsScore>
// Centre for music technology - glasgow university
// Software synthesis and composition systems
// TUTOR: DR MIRANDA
// STUDENT NAME: STUART BROWN
// SCORE FOR: RANDVCE.ORC
t 0 500
i 1 0.000000  0.973037 144.028183 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 6
i 1 0.978037  0.077426 116.649307 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 1
i 1 1.060463  0.728261 108.022987 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 3
i 1 1.793724  0.223026 128.280228 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 2
i 1 2.021750  0.348691 148.337433 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 1
i 1 2.375441  0.582449 171.419876 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 5
i 1 2.962889  0.292997 147.116653 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 2
i 1 3.260887  0.449122 156.967987 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 5
i 1 3.715009  0.256736 165.661926 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 3
i 1 3.976745  0.546091 195.563110 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 0
i 1 4.527836  0.741010 142.928650 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 4
i 1 5.273847  0.141872 108.536804 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 4
i 1 5.420719  0.454601 98.344688  5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 0
i 1 5.880321  0.516752 186.956604 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 1
i 1 6.402072  0.325337 132.223480 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 6
i 1 6.732409  0.139117 101.749680 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 6
i 1 6.876525  0.470090 113.480972 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 2
i 1 7.351615  0.550211 138.416214 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 0
i 1 7.906826  0.551035 151.878433 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 5
i 1 8.462861  0.287512 93.102493  5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 4
i 1 8.755373  0.149735 95.811829  5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 1
i 1 8.910109  0.684283 112.980270 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 5
i 1 9.599392  0.118178 93.987747  5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 5
i 1 9.722569  0.554243 168.787247 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 1
i 1 10.281813 0.624490 192.525665 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 0
i 1 10.911303 0.392723 93.169441  5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 5
i 1 11.309025 0.403807 126.242722 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 6
i 1 11.717833 0.508389 171.228928 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 3
i 1 12.231221 0.730381 181.485992 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 0
i 1 12.966602 0.349262 114.489151 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 1
i 1 13.320865 0.278446 159.874588 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 6
i 1 13.604311 0.287936 191.797607 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 5
i 1 13.897246 0.984957 182.939011 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 3
i 1 14.887203 0.011664 151.103561 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 5
i 1 14.903868 0.472009 178.081085 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 0
i 1 15.380877 0.188577 157.084564 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 5
i 1 15.574454 0.888705 101.157188 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 3
i 1 16.468159 0.148498 184.845322 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 3
i 1 16.621656 0.791511 98.588577  5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 5
i 1 17.418167 0.226595 98.664650  5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 1
i 1 17.649761 0.784588 198.411102 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 3
i 1 18.439350 0.639202 162.981903 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 3
i 1 19.083553 0.029365 121.461746 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 1
i 1 19.117918 0.826096 198.248047 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 3
i 1 19.949013 0.177943 189.804993 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 2
i 1 20.131956 0.113555 143.626511 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 0
i 1 20.250511 0.879853 129.063309 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 4
i 1 21.135365 0.212667 129.550797 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 5
i 1 21.353031 0.682011 136.580139 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 4
i 1 22.040043 0.047767 158.382065 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 2
i 1 22.092810 0.180916 144.773453 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 3
i 1 22.278725 0.969398 136.516220 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 3
i 1 23.253122 0.635297 144.331223 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 6
i 1 23.893419 0.954701 124.980209 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 5
i 1 24.853121 0.033998 140.570419 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 2
i 1 24.892118 0.557850 154.647644 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 2
i 1 25.454967 0.141532 100.900330 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 1
i 1 25.601500 0.882193 166.220322 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 5
i 1 26.488693 0.225926 168.429977 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 2
i 1 26.719620 0.462230 156.057098 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 0
i 1 27.186850 0.429099 151.288086 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 0
i 1 27.620949 0.646888 183.993973 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 3
i 1 28.272837 0.775368 115.566872 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 4
i 1 29.053205 0.058443 101.604210 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 4
i 1 29.116648 0.790134 96.627579  5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 6
i 1 29.911781 0.863527 178.868591 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 5
i 1 30.780308 0.730441 131.378143 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 0
i 1 31.515749 0.236164 113.653862 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 1
i 1 31.756912 0.540129 102.670586 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 1
i 1 32.302040 0.871126 199.597244 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 0
i 1 33.178165 0.607121 92.779861  5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 4
i 1 33.790287 0.314121 99.203827  5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 3
i 1 34.109409 0.760943 130.441254 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 6
i 1 34.875351 0.287730 146.356506 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 3
i 1 35.168083 0.373218 178.929993 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 5
i 1 35.546299 0.369161 103.371719 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 1
i 1 35.920460 0.712974 174.988770 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 0
i 1 36.638435 0.736590 198.863144 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 6
i 1 37.380024 0.174610 170.405823 5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 3
i 1 37.559635 0.413289 93.267883  5.2 78 0 0.2 0.75 0.05 0.6 0.60 0.5 0.15 0 1 1 1 2
e
</CsScore>
</CsoundSynthesizer>
