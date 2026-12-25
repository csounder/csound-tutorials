<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-wind-flanging-modern.csd: Wind Instrument and Flanging
// Andrew Horner and Lydia Ayers. From The Csound Catalog: Cooking with Csound, by Horner and Ayers. Modern (Csound 7) style.
// From the book Cooking with Csound by Horner and Ayers (A-R Editions): https://www.areditions.com/horner-cooking-with-csound-das018.html

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, -9, 1, 1.000, 0)  // sine wave
Tab2@global:i = ftgen(2, 0, 16, -2, 40, 40, 80, 160, 320, 640, 1280, 2560, 5120, 10240, 10240)  // filter cutoff table
Tab3@global:i = ftgen(3, 0, 64, -2, 0, 11, 22, 29, 42, 57, 76, 93, 111, 131, 152, 171, 191, 211, 239, 258, 275, 297, 311)  // instr wt# table
Tab4@global:i = ftgen(4, 0, 5, -9, 1, 0.0, 0)  // zero-amp sine wave
Tab22@global:i = ftgen(22, 0, 16384, -17, 0, 0, 611, 1, 1050, 2)  // flute wavetables
Tab23@global:i = ftgen(23, 0, 64, -2, 24, 25, 4, 1.026, 26, 27, 4, 0.953, 28, 4, 4, 0.992)
Tab24@global:i = ftgen(24, 0, 4097, -9, 2, 0.260, 0, 3, 0.118, 0)
Tab25@global:i = ftgen(25, 0, 4097, -9, 4, 0.085, 0, 5, 0.017, 0, 6, 0.014, 0)
Tab26@global:i = ftgen(26, 0, 4097, -9, 2, 0.090, 0, 3, 0.078, 0)
Tab27@global:i = ftgen(27, 0, 4097, -9, 4, 0.010, 0, 5, 0.013, 0)
Tab28@global:i = ftgen(28, 0, 4097, -9, 2, 0.029, 0, 3, 0.011, 0)

// flanging.orc  (in the global subdirectory on the CD-ROM)

// instr 78 - general wind instrument going to flanging
// instr 178 - global flanging

gseed@global:i = 0.5
gwtsin@global:i = 1
gflange@global:a init 0
instr 78                                    // general wind instrument going to flanging
  // parameters
  // p4 overall amplitude scaling factor
  // p5 pitch in Hertz
  // p6 percent vibrato depth, recommended values in range [0, 1]
  // 0 = no vibrato, 1 = 1% vibrato depth
  // p7 attack time in seconds, recommended values in range [.03, .1]
  // p8 decay time in seconds, recommended values in range [.04, .2]
  // p9 overall brightness / filter cutoff factor
  // 1 -> least bright / lowest filter cutoff frequency (40 Hz)
  // 9 -> brightest / highest filter cutoff frequency (10,240Hz)
  // p10 wind instrument number (1 = piccolo, 2 = flute, etc.)
  // ___________________________________________________________; initial variables
  dur:i = p3                                // duration
  amp:i = p4                                // overall amplitude scaling factor
  ifreq:i = p5                              // pitch in Hertz
  ivibd:i = abs(p6 * ifreq / 100.0)         // vibrato depth relative to fund. freq
  att:i = p7                                // attack time
  dec:i = p8                                // decay time
  brite:i = tablei:i(p9, 2)                 // lowpass filter cutoff frequency
  tablno:i = table:i(p10, 3)                // select first wavetable number for this
  // instrument (in table 3)
  sus:i = dur - att - dec - 0.005           // sustain time
  vibr1:i = 2.5 + gseed
  gseed = frac(gseed * 105.947)
  vibr2:i = 4.5 + gseed
  gseed = frac(gseed * 105.947)
  phase:i = gseed                           // use same phase for all wavetables
  gseed = frac(gseed * 105.947)
  // ___________________________________________________________; range-specific variables
  range:i = table:i(ifreq, tablno)          // frequency range of current note
  tabl2:i = tablno + 1
  iwt1:i = 1                                // wavetable numbers
  iwt2:i = table:i((range * 4), tabl2)
  iwt3:i = table:i((range * 4) + 1, tabl2)
  iwt4:i = table:i((range * 4) + 2, tabl2)
  norm:i = table:i((range * 4) + 3, tabl2)  // normalization factor
  // ___________________________________________________________; vibrato block
  kvibd:k = linseg:k(0.1, 0.8 * dur, 1, 0.2 * dur, 0.7) // vibrato
  kvibd = kvibd * ivibd                     // vibrato depth
  vibrat:k = linseg:k(vibr1, dur, vibr2)    // time-varying vibrato rate
  vib:k = oscil:k(kvibd, vibrat, 1)
  kfreq:k = ifreq + vib
  // ___________________________________________________________; amplitude envelopes
  mp1:a = linseg:a(0, 0.001, 0, 0.5 * att, 0.5, 0.5 * att, 0.9, 0.5 * sus, 1, 0.5 * sus, 0.9, 0.5 * dec, 0.3, 0.5 * dec, 0, 1, 0)
  mp2:a = mp1 * mp1
  mp3:a = mp2 * mp1
  mp4:a = mp3 * mp1
  // ___________________________________________________________; wavetable lookup
  awt1:a = oscili:a(mp1, kfreq, iwt1, phase)
  awt2:a = oscili:a(mp2, kfreq, iwt2, phase)
  awt3:a = oscili:a(mp3, kfreq, iwt3, phase)
  awt4:a = oscili:a(mp4, kfreq, iwt4, phase)
  sig:a = (awt1 + awt2 + awt3 + awt4) * amp / norm
  filt:a = tone(sig, brite)                 // lowpass filter for brightness control
  sig = balance(filt, sig)
  gflange = gflange + sig                   // send signal to global flanger
  // out     asig                                      ; DO NOT OUTPUT asig
endin

instr 178                                   // global flanging (with feedback)
  // parameters
  // p4 flanging depth          "amount" of flanging: 0=minimum amount, 1=maximum
  // p5 minimum delay time      range: .001-.008" (must be greater than zero)
  // p6 maximum delay time      e.g. .003-.016" (must be greater than minimum delay time)
  // p7 flanging rate           rate of change between minimum and maximum delay times
  // set so that flanger sweeps up and down every few seconds
  // typical values range from .25 (4" sweeps) to .5 (2" sweeps)
  // p8 % of feedback           typical values vary from .1 to .5
  // 0=no feedback,
  // values close to 1.0 produce video game effects
  // p9 flange switch           flanging on-off switch
  // 0=no flanging (original signal only without flanging)
  // 1=flanging (both original and flanged signals)

  depth:i = p4
  depth = (depth < 0 ? 0 : depth)
  depth = (depth > 1 ? 1 : depth)
  mindt:i = p5
  maxdt:i = p6
  mindt = (p5 > p6 ? p6 : mindt)
  maxdt = (p5 > p6 ? p5 : maxdt)
  mindt = (mindt < 0.001 ? 0.001 : mindt)
  mindt = (mindt > 0.008 ? 0.008 : mindt)
  maxdt = (maxdt < mindt + 0.002 ? mindt + 0.002 : maxdt)
  rate:i = p7
  rate = (rate < 0.000001 ? 0.000001 : rate)
  feedback:i = p8
  feedback = (feedback < 0.01 ? 0.01 : feedback)
  feedback = (feedback > 0.99 ? 0.99 : feedback)
  iswitch:i = p9
  delaylim:i = maxdt + 0.01
  p3 = p3 + maxdt * log(0.001) / log(feedback) // extend duration to avoid early cutoff
  sig:a = gflange                           // set asig to original signal

  if iswitch < 1 goto flangend
  deltime:k = oscil:k(0.5, rate, gwtsin, gseed) // sweeping
  gseed = frac(gseed * 105.947)
  deltime = deltime + 0.5                   // normalize to [0, 1]
  deltime = deltime * (maxdt - mindt) + mindt
  dump:a delayr delaylim
  adelay:a = deltapi(deltime)
  // add any custom feedback modifications (e.g. lowpass filtering) to adelay here
  source:a = gflange + feedback * adelay
  delayw source
  flange:a = depth * adelay
  sig = sig + flange                        // add flanged signal

flangend:
  outall sig
  gflange = 0
endin
</CsInstruments>
<CsScore>
// flanging.sco (in the global subdirectory on the CD-ROM)

// P1   p2      p3   p4     p5        p6      p7      p8      p9   p10
//   start  dur amp  Hertz   vibr  attk  dec   br inst
i 78 1.000  5   .061 558.080 1.000 0.230 0.100 5  2  // with flanging
i 78 5.000  10  .061 279.040 1.000 0.230 0.100 5  2
i 78 7.000  5   .061 837.120 1.000 0.230 0.100 5  2
i 78 9.000  6   .061 697.600 1.000 0.230 0.100 5  2
i 78 13.000 3   .061 976.640 1.000 0.130 0.100 5  2

// [6-second break between notes - the duration of i178 (plus ringtime) ends before next note begins]

i 78 22.000 3 .153 976.640 1.000 0.130 0.100 5 2  // without flanging

// flanging (use only one line at a time)
// P1    p2     p3   p4     p5      p6      p7      p8        p9
//    start dur depth mindt maxdt rate  feedbck switch
i 178 1.0   15  0.25  0.004 0.008 0.333 0.99    1  // extreme flanged signal
// i178   1.0   15   0.25   0.004   0.008   0.333   0.4       1        ; alternate milder example
i 178 22.0 3 0.00 0.000 0.000 0.000 0.0 0  // original signal only
end
</CsScore>
</CsoundSynthesizer>
