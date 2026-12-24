<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04a09-wobble-bass-modern.csd: Wobble Bass
// Bjørn Houdorf. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, 10, 1)

// Example by BjÃÂ¸rn Houdorf, March 2013

instr 1
  amp:k = 24                                          // Amplitude
  freq:k = expseg:k(p4, p3 / 2, 50 * p4, p3 / 2, p4)  // Base frequency
  loopnum:i = p5                                      // Number of all partials generated
  lyd1:a init 0
  lyd2:a init 0
  seed 0
  freqmult:k = oscili:k(1, 2, 1)
  osc:k = oscili:k(1, 2.1, 1)
  ktone:k = randomh:k(0.5, 2, 0.2)                    // A random input
  icount:i = 1

loop:                                                 // Loop to generate partials to additive synthesis
  freq = freqmult * freq
  tal:a = oscili:a(1, 0.5, 1)
  part:a = oscili:a(1, icount * exp(tal * ktone), 1)  // Modulate each partials
  num:a = part * freq * osc
  sig1:a = oscili:a(amp, num, 1)
  sig2:a = oscili:a(amp, 1.5 * num, 1)                // Chorus effect to make the sound more "fat"
  sig3:a = oscili:a(amp, 2 * num, 1)
  sig4:a = oscili:a(amp, 2.5 * num, 1)
  lyd1 = (lyd1 + sig1 + sig4) / icount                // Sum of partials
  lyd2 = (lyd2 + sig2 + sig3) / icount
  loop_lt icount, 1, loopnum, loop                    // End of loop

  outs lyd1 * 0.89, lyd2 * 0.89                       // Output generated sound
endin
</CsInstruments>
<CsScore>
i 1 0 60 110 50
e
</CsScore>
</CsoundSynthesizer>
