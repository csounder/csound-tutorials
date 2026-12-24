<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-truax-grains-modern.csd: Grains after Barry Truax
// Eugenio Giordani. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 2
nchnls = 2
0dbfs = 1

// function tables
Tab11@global:i = ftgen(11, 0, 512, -7, 10, 256, 20, 128, 20, 128, 16)
Tab12@global:i = ftgen(12, 0, 512, -7, 4, 256, 1, 256, 0)
Tab13@global:i = ftgen(13, 0, 512, -7, 10, 256, 20, 256, 5)
Tab14@global:i = ftgen(14, 0, 512, -7, 0, 128, 0, 256, 2, 128, 0)
Tab15@global:i = ftgen(15, 0, 512, -7, 2, 256, 4, 256, 2)
Tab16@global:i = ftgen(16, 0, 512, -7, 220, 512, 220)
Tab17@global:i = ftgen(17, 0, 512, -7, 0, 512, 110)
Tab18@global:i = ftgen(18, 0, 512, -7, 0, 512, 0)
Tab19@global:i = ftgen(19, 0, 512, -7, 0, 128, 1, 256, 0, 128, 0)
Tab20@global:i = ftgen(20, 0, 512, 7, 0, 128, 1, 256, 1, 128, 0)
Tab1@global:i = ftgen(1, 0, 1024, 10, 0.6, 0.8, 1, 0.5, 0.3, 0.5, 0.7)

// granular synthesis
// Ver 2.1
// Eugenio Giordani
// this csd implements the Granular Synthesis based on the model proposed by B. Truax.
// orchestra header
// NOTE: for a better audio quality ksmps = 1
// Global control variables initialization
gdur@global:k init 0                  // average grain duration
gdurr@global:k init 0                 // grain duration random variation
gdel@global:k init 0                  // average grain delay
gdelr@global:k init 0                 // grain delay random variation
gramp@global:k init 0                 // ramp ratio
gfreq@global:k init 0                 // audio signal average frequency
gfreqr@global:k init 0                // audio signal frequency random variation
gphase@global:k init 0                // audio signal phase
gphaser@global:k init 0               // audio signal phase random variation
gamp@global:k init 0                  // global amplitude
gran@global:k init 0                  // instant random frequency
grnd1@global:k init 0                 // instant grain random duration (VOICE #1)
grnd2@global:k init 0                 // (voice #2)
grnd3@global:k init 0                 // (voice #3)
grnd4@global:k init 0                 // (voice #4)
grnd1y@global:k init 0                // instant grain random delay (VOICE #1)
grnd2y@global:k init 0                // (voice #2)
grnd3y@global:k init 0                // (voice #3)
grnd4y@global:k init 0                // (voice #4)
grnd1p@global:k init 0                // instant grain random phase (VOICE #1)
grnd2p@global:k init 0                // (voice #2)
grnd3p@global:k init 0                // (voice #3)
grnd4p@global:k init 0                // (voice #4)
instr 1
  // grain generator (voice #1)
  fun:i = p4                          // audio function
  // Update of grain parameters (re-initialisation)
loop:
  dur:i = i(gdur)                     // the gk... values are sampled
  // by the corresponding generator in instr 11
  // and converted in type i var
  durr:i = i(grnd1)
  trpz:i = abs(0.001 * (dur + durr))  // calculates the duration of the trapezoid
  ramp:i = i(gramp) + 0.1             // plus magic number
  del:i = i(gdel)
  delr:i = i(grnd1y)
  dely:i = abs(0.001 * (del + delr))  // calculate the total delay
  freq:i = i(gfreq)
  freqr:i = i(gran)
  phase:i = i(gphase)
  phaser:i = i(grnd1p)
  amp:i = i(gamp)
  rise:i = trpz / ramp                // calculates the attack time of the trapezoid
  sus:i = trpz - (2 * rise)           // calculates the sustain duration of the trapezoid
  igrain:i = trpz + dely              // calculates the duration trapezoid+delay
  iph:i = abs(phase + phaser)         // calculates the final phase
  ifq:i = freq + freqr                // calculates the final frequency
  // Interrupt simulation section (interruption)
  // The timout opcode works as a interrupt generator. Timout is loaded
  // with the current duration of the grain and decremented automatically until zero
  timout 0, igrain, cont              // if the counter value is different from zero go to cont
  reinit loop                         // or go to the reinitialization
cont:
  k1:k = linseg:k(0, rise, amp, sus, amp, rise, 0, del, 0) // generates grain envelop
  ga1@global:a = oscili:a(k1, ifq, fun, iph) // generates voice 1
  ga2@global:a init 0
  ga3@global:a init 0
  ga4@global:a init 0
endin

instr 2
  // grain generator (voice #2)
  fun:i = p4                          // audio function
  // Update of grain parameters (re-initialisation)
loop:
  dur:i = i(gdur)                     // the gk... values are sampled
  // by the corresponding generator in instr 11
  // and converted in type i var
  durr:i = i(grnd2)
  trpz:i = abs(0.001 * (dur + durr))  // calculates the duration of the trapezoid
  ramp:i = i(gramp) + 0.1             // plus magic number
  del:i = i(gdel)
  delr:i = i(grnd2y)
  dely:i = abs(0.001 * (del + delr))  // calculate the total delay
  freq:i = i(gfreq)
  freqr:i = i(gran)
  phase:i = i(gphase)
  phaser:i = i(grnd2p)
  amp:i = i(gamp)
  rise:i = trpz / ramp                // calculates the attack time of the trapezoid
  sus:i = trpz - (2 * rise)           // calculates the sustain duration of the trapezoid
  igrain:i = trpz + dely              // calculates the duration trapezoid+delay
  iph:i = abs(phase + phaser)         // calculates the final phase
  ifq:i = freq + freqr                // calculates the final frequency
  // Interrupt simulation section (interruption)
  // The timout opcode works as a interrupt generator. Timout is loaded
  // with the current duration of the grain and decremented automatically until zero
  timout 0, igrain, cont              // if the counter value is different from zero go to cont
  reinit loop                         // or go to the reinitialization
cont:
  k1:k = linseg:k(0, rise, amp, sus, amp, rise, 0, del, 0) // generates grain envelop
  ga2 = oscili:a(k1, ifq, fun, iph)   // generates voice 2
endin

instr 3
  // grain generator (voice #3)
  fun:i = p4                          // audio function
  // Update of grain parameters (re-initialisation)
loop:
  dur:i = i(gdur)                     // the gk... values are sampled
  // by the corresponding generator in instr 11
  // and converted in type i var
  durr:i = i(grnd3)
  trpz:i = abs(0.001 * (dur + durr))  // calculates the duration of the trapezoid
  ramp:i = i(gramp) + 0.1             // plus magic number
  del:i = i(gdel)
  delr:i = i(grnd3y)
  dely:i = abs(0.001 * (del + delr))  // calculate the total delay
  freq:i = i(gfreq)
  freqr:i = i(gran)
  phase:i = i(gphase)
  phaser:i = i(grnd3p)
  amp:i = i(gamp)
  rise:i = trpz / ramp                // calculates the attack time of the trapezoid
  sus:i = trpz - (2 * rise)           // calculates the sustain duration of the trapezoid
  igrain:i = trpz + dely              // calculates the duration trapezoid+delay
  iph:i = abs(phase + phaser)         // calculates the final phase
  ifq:i = freq + freqr                // calculates the final frequency
  // Interrupt simulation section (interruption)
  // The timout opcode works as a interrupt generator. Timout is loaded
  // with the current duration of the grain and decremented automatically until zero
  timout 0, igrain, cont              // if the counter value is different from zero go to cont
  reinit loop                         // or go to the reinitialization
cont:
  k1:k = linseg:k(0, rise, amp, sus, amp, rise, 0, del, 0) // generates grain envelop
  ga3 = oscili:a(k1, ifq, fun, iph)   // generates voice 3
endin

instr 4
  // grain generator (voice #4)
  fun:i = p4                          // audio function
  // Update of grain parameters (re-initialisation)
loop:
  dur:i = i(gdur)                     // the gk... values are sampled
  // by the corresponding generator in instr 11
  // and converted in type i var
  durr:i = i(grnd4)
  trpz:i = abs(0.001 * (dur + durr))  // calculates the duration of the trapezoid
  ramp:i = i(gramp) + 0.1             // plus magic number
  del:i = i(gdel)
  delr:i = i(grnd4y)
  dely:i = abs(0.001 * (del + delr))  // calculate the total delay
  freq:i = i(gfreq)
  freqr:i = i(gran)
  phase:i = i(gphase)
  phaser:i = i(grnd4p)
  amp:i = i(gamp)
  rise:i = trpz / ramp                // calculates the attack time of the trapezoid
  sus:i = trpz - (2 * rise)           // calculates the sustain duration of the trapezoid
  igrain:i = trpz + dely              // calculates the duration trapezoid+delay
  iph:i = abs(phase + phaser)         // calculates the final phase
  ifq:i = freq + freqr                // calculates the final frequency
  // Interrupt simulation section (interruption)
  // The timout opcode works as a interrupt generator. Timout is loaded
  // with the current duration of the grain and decremented automatically until zero
  timout 0, igrain, cont              // if the counter value is different from zero go to cont
  reinit loop                         // or go to the reinitialization
cont:
  k1:k = linseg:k(0, rise, amp, sus, amp, rise, 0, del, 0) // generates grain envelop
  ga4 = oscili:a(k1, ifq, fun, iph)   // generates voice 4
endin

// grain controller
instr 11

  gdur = oscil1(0, 1, p3, p4)         // control generator for idur
  gdurr = oscil1(0, 1, p3, p5)        // idurr
  gdel = oscil1(0, 1, p3, p6)         // idel
  gdelr = oscil1(0, 1, p3, p7)        // idelr
  gramp = oscil1(0, 1, p3, p8)        // iramp
  gfreq = oscil1(0, 1, p3, p9)        // ifreq
  gfreqr = oscil1(0, 1, p3, p10)      // ifreqr
  gphase = oscil1(0, 1, p3, p11)      // iphase
  gphaser = oscil1(0, 1, p3, p12)     // iphaser
  gamp = oscil1(0, 1, p3, p13)        // iamp
  rnd1:k = rand:k(1, 0.1)             // random generator (VOICE #1)
  rnd2:k = rand:k(1, 0.9)             // (voice #2)
  rnd3:k = rand:k(1, 0.5)             // (voice #3)
  rnd4:k = rand:k(1, 0.3)             // (voice #4)
  // the instantaneous values of the random generators are rescaled to obtain the appropriate values of
  // frequency, duration, delay, and phase
  gran = rnd1 * gfreqr / 2            // rescale freq random variation (VOICE #1,2,3,4)
  grnd1 = rnd1 * gdurr / 2            // rescale duration random variation (VOICE #1)
  grnd2 = rnd2 * gdurr / 2            // (voice #2)
  grnd3 = rnd3 * gdurr / 2            // (voice #3)
  grnd4 = rnd4 * gdurr / 2            // (voice #4)
  grnd1y = rnd1 * (0.05 + gdelr / 2)  // rescale delay random variation (VOICE #1)
  grnd2y = rnd2 * (0.05 + gdelr / 2)  // (voice #2)
  grnd3y = rnd3 * (0.05 + gdelr / 2)  // (voice #3)
  grnd4y = rnd4 * (0.05 + gdelr / 2)  // (voice #4)
  grnd1p = rnd1 * gphaser / 2         // rescale phase random variation
  grnd2p = rnd2 * gphaser / 2
  grnd3p = rnd3 * gphaser / 2
  grnd4p = rnd4 * gphaser / 2
endin

// rescale, mix & out
instr 21
  iscale:i = p4                       // reads the scale factor from the score
  outs1 (ga1 / 2 + ga2 / 2) * iscale  // sends the voices 1 and 2 to output
  outs2 (ga3 / 2 + ga4 / 2) * iscale  // sends the voices 3 and 4 to output
endin
</CsInstruments>
<CsScore>
// gsc4.sco
// Control function for grain duration
// Control function for random duration variation
// Control function for grain delay
// Control function for random delay variation
// Control function for ramp ratio
// Control function for frequency
// f16  0 512 -7 1.345 512 3.345
// Control function for random frequency variation
// Control function for phase (or Pointer to audio file)
// Control function for random phase variation
// Control function for total amplitude
// Audio Functions
// f1  0   0 -1  "density.wav"   0   0   0
// p1 p2  p3  p4
// ifun
i 1 0 40 1
i 2 + 20 1
//               dur     durr    del   delr   ramp  freq  freqr  phase phaser  amp
i 11 0 40 11 12 13 14 15 16 17 18 19 20
// scale
i 21 0 40 .61
// f0 z
e
</CsScore>
</CsoundSynthesizer>
