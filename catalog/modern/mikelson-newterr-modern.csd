<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-newterr-modern.csd: Terrain Lead
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65537, 10, 1)
Tab20@global:i = ftgen(20, 0, 1025, 5, .01, 512, 1, 513, .01)
Tab21@global:i = ftgen(21, 0, 1025, 7, .01, 512, 1, 513, .01)
Tab22@global:i = ftgen(22, 0, 1025, 10, .8, .5, .1, .2)
Tab11@global:i = ftgen(11, 0, 1025, -5, .5, 256, 1, 256, 4, 256, 2, 257, 2)
Tab12@global:i = ftgen(12, 0, 1025, -5, 1, 256, 1, 256, 2, 256, 2, 257, .25)
Tab13@global:i = ftgen(13, 0, 1025, -5, .75, 256, 1, 256, 1, 256, .5, 257, 1)
Tab14@global:i = ftgen(14, 0, 1025, -5, 2, 256, .5, 256, 1, 256, 1, 257, 2)
Tab15@global:i = ftgen(15, 0, 1025, -5, 1, 256, 2, 256, 2, 256, 2, 257, 2)

// orc
// Coded by Hans Mikelson October 1999

zakinit 50, 50                                         // May need this later

// Terrain Lead 1
instr 1

  dur:i = p3                                           // Duration
  amp:i = p4                                           // Amplitude
  fqc:i = cpspch(p5)                                   // Pitch to frequency
  panl:i = sqrt(p6)                                    // Pan left
  panr:i = sqrt(1 - p6)                                // Pan right
  plsf:i = p7                                          // Frequency modifier
  wahrt:i = p8                                         // Wah rate
  wahtb:i = p9                                         // Wah table
  ipbnd:i = p10                                        // Pitch Bend Table

  kpbnd:k = oscili:k(1, 1 / dur, ipbnd)                // Pitch bend
  wrt:k = linseg:k(1, dur * 0.3, 1.5, dur * 0.7, 0.2)  // Pulse width rate
  dclk:k = linseg:k(0, dur * 0.3, 1, dur * 0.4, 1, dur * 0.3, 0) // Declick

  asin:a = oscili:a(1, plsf, 1)                        // Sine wave pulse frequency
  ar:a = asin * asin                                   // Make it positive

  rmp:a = oscili:a(100, wahrt * wrt, wahtb)            // pwm
  ayi:a = oscili:a(ar * rmp, plsf, 1)                  // Y
  ayf:a = 0.1 / (0.1 + ayi * ayi)                      // Sort of a square pulse wave at this point

  sig:a = oscili:a(1, fqc * kpbnd, 1)                  // Sine oscillator with pitch bend

  outs ayf * amp * sig * dclk * panl, ayf * amp * sig * dclk * panr // Output the sound

endin
</CsInstruments>
<CsScore>
// SCO

t 0 20

//  Sta Dur Amp  Pitch Pan PlsFqc WahRate WahTable PtchBend
i 1 0   16  .244 7.06  .5  80     .5      20       13
i 1 8   15  .183 8.00  0   32     .2      21       11
i 1 11  17  .397 7.00  1   10     .4      22       12
i 1 12  16  .366 8.07  .3  30     .2      20       14
i 1 16  20  .336 9.05  .8  120    .3      21       15
i 1 18  23  .214 10.03 .5  25     .1      22       11
i 1 20  22  .153 7.00  .5  46     .4      20       12
</CsScore>
</CsoundSynthesizer>
