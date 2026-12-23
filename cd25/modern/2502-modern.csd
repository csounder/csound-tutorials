<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2502-modern.csd: Terrain Lead
// Hans Mikelson. From The Csound Book, CD-ROM chapter 25. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i    = ftgen(1, 0, 8192, 10, 1)  // SINE
LeadPan@global:i = ftgen(83, 0, 1024, -7, 0, 256, 1, 256, .5, 256, .8, 256, 0)  // PAN OF THE LEAD
Fade1@global:i   = ftgen(70, 0, 1024, -7, .5, 128, 1, 128, 1, 768, 1)  // FADERS

zakinit 50, 50                           // channels that connect the instruments

instr 3                                  // a slow sine wave for modulation
  dur:i = p3                             // duration
  amp:i = p4                             // amplitude
  fqc:i = p5                             // frequency
  phase:i = p6                           // phase offset
  ioutch:i = p7                          // output channel
  rad1:k = oscili:k(amp, fqc, 1, phase)  // sine wave oscillator
  kout:k = rad1 + 2 * amp                // make it positive
  zkw kout, ioutch                       // send it out on the k-channel
endin

instr 12                                 // terrain lead 1
  dur:i = p3                             // duration
  amp:i = p4                             // amplitude
  ifqc:i = cpspch(p5)                    // convert pitch to frequency
  modch:i = p6                           // control channel input
  petal:i = p7                           // number of petals on the rose curve
  ioutch:i = p8                          // output audio channel
  mod1:k = zkr(modch)                    // read control channel
  dclick:k = linseg:k(0, 0.002, amp, dur - 0.004, amp, 0.002, 0) // de-click envelope
  pfade:k = linseg:k(0, 0.2, 0, 0.2, 0.01, dur - 0.4, 0.005) // vibrato fade
  plfo:k = oscil:k(pfade, 6, 1)          // vibrato
  kfqc:k = (1 + plfo) * ifqc             // modulate the pitch
  rose:a = oscil:a(mod1, petal * kfqc, 1) // rose curve
  ax:a = oscil:a(rose, kfqc, 1)          // convert from polar to
  ay:a = oscil:a(rose, kfqc, 1, 0.25)    // rectangular coordinates
  az:a = ax - ax * ax * ax / 12 - ay * ay / 4 + 0.5 // compute the surface
  dcblk:a = butterhp(az, 20)             // remove the DC component
  zaw dcblk * dclick, ioutch             // output to a ZAK audio channel
endin

instr 95                                 // mixer
  dur:i = p3                             // duration
  iamp:i = p4                            // amplitude
  fadtab:i = p5                          // fader table
  iinch:i = p6                           // input channel
  pantab:i = p7                          // panner table
  in1:a = zar(iinch)                     // read audio input channel
  kamp:k = oscili:k(iamp, 1 / dur, fadtab) // fader
  kpan:k = oscili:k(1, 1 / dur, pantab)  // panner
  panl:k = sqrt(kpan)                    // pan left
  panr:k = sqrt(1 - kpan)                // pan right
  outch 1, in1 * kamp * panl, 2, in1 * kamp * panr // output stereo with fader and panner
endin

instr 99                                 // clear the ZAK channels
  zacl 0, 50                             // clear audio channels 0 to 50
  zkcl 0, 50                             // clear control channels 0 to 50
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  amp  freq  phase  out
i 3    0     32   1    0.5   0      3
//ins  strt   dur   amp     pch   mod  petals  out
i 12   0      2     0.2747  7.00  3    2.99    20
i 12   2      2     0.2747  7.02  3    2.99    20
i 12   4      2     0.2747  7.03  3    2.99    20
i 12   6      1.75  0.2747  7.02  3    2.99    20
i 12   7.75   0.25  0.2747  6.10  3    2.99    20
i 12   8      2     0.2747  7.00  3    2.99    20
i 12   10     2     0.2747  7.02  3    2.99    20
i 12   12     2     0.2747  7.03  3    2.99    20
i 12   14     1.75  0.2747  7.07  3    2.99    20
i 12   15.75  0.25  0.2747  7.10  3    2.99    20
//ins  strt  dur  amp  fade  in  pan
i 95   0     32   1    70    20  83
//ins  strt  dur
i 99   0     32
</CsScore>
</CsoundSynthesizer>
