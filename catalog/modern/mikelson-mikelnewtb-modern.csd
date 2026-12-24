<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-mikelnewtb-modern.csd: Teebee Filter
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, -7, 1, 500, 1, 500, 2, 24, 2)
Tab3@global:i = ftgen(3, 0, 1024, -7, 1, 1024, 1)

// Analog sounding filters
// coded by Hans Mikelson May 2000
zakinit 50, 50                // Initialize zak

// Envelope (Knob twisting simulation)
instr 1

  dur:i = p3                  // Duration
  amp:i = p4                  // Amplitude
  lps:i = p5                  // Loops
  ofst:i = p6                 // Offset
  tabl:i = p7                 // Table
  ioutch:i = p8               // Output channel

  kout:k = oscili:k(amp, lps / dur, tabl) // Create the envelope
  zkw kout + ofst, ioutch     // Send out to the zak channel

endin

// Teebee Filter
instr 15

  dur:i = p3                  // Duration
  iamp:i = p4                 // Amplitude
  fqc:i = cpspch(p5)          // Pitch
  panl:i = sqrt(p6)           // Pan left
  panr:i = sqrt(1 - p6)       // Pan right
  iq:i = p7                   // Q
  infq:i = p8                 // Input Fco
  ipbnd:i = p9                // Pitch Bend

  sqr:a init 0
  pos:a init 0                // Mass spring starts at zero
  vel:a init 0                // Not moving either

  kpbnd:k = oscil:k(1, 1 / dur, ipbnd)

  dclk:k = linseg:k(0, 0.02, 1, dur - 0.04, 1, 0.02, 0)
  kamp:k = linseg:k(0, 0.1 * dur, 1, 0.8 * dur, 0.8, 0.1 * dur, 0)
  fco:k = linseg:k(4800, 0.2, 2800, 0.2, 2800)

  pls1:a = buzz(1, fqc * kpbnd, sr / 2 / fqc / kpbnd, 1) // Band-limited
  // impulse train
  pls2:a = vdelay(pls1, 500 / fqc / kpbnd, 1000)

  flt1:a = moogvcf(pls1, fco, 0.85)
  flt2:a = moogvcf(pls2, fco, 0.1)

  sqr = sqr * 0.9 + flt1 - flt2

  iks:i = 5000                // Spring/Mass constant
  dmp:i = 0.98                // Damping factor
  ih:i = 0.001                // Diff eq step size

  ax3:a = iks * pos

  acc:a = -ax3 * ax3 * ax3 + (pls1 - pls2) * 10 // Update acceleration
  vel = dmp * vel + acc * ih  // Update velocity
  pos = pos + vel * ih        // Update X location

  outl:a = (sqr + pos * 2000) * dclk * kamp * iamp / (fqc^0.3) * 7
  outr:a = outl
  outs outl * panl, outr * panr

endin
</CsInstruments>
<CsScore>
// SCORE

t0 70

//   Sta Dur Amp  Pitch Pan Q  FcoCtl PBend
i 15 0   .1  .916 7.03  .5  .8 1      3
i 15 +   .2  .916 6.03  .   .  .      2
i 15 .   .1  .    7.03  .   .  .      3
i 15 .   .2  .    6.03  .   .  .      2
i 15 .   .2  .    6.03  .   .  .      .
i 15 .   .2  .    6.03  .   .  .      .
i 15 .   .2  .    6.03  .   .  .      .
i 15 .   .1  .    6.03  .   .  .      3
i 15 .   .1  .    6.03  .   .  .      .
i 15 .   .1  .    7.03  .   .  .      .
i 15 .   .1  .    6.03  .   .  .      .
i 15 .   .1  .    7.03  .   .  .      .
i 15 .   .2  .    6.03  .   .  .      2
i 15 .   .1  .    7.03  .   .  .      3
i 15 .   .2  .    6.03  .   .  .      2
i 15 .   .2  .    6.03  .   .  .      .
i 15 .   .2  .    6.03  .   .  .      .
i 15 .   .2  .    6.03  .   .  .      .
</CsScore>
</CsoundSynthesizer>
