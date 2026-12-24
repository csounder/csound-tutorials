<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-fracaddress-modern.csd: Synthesis by Fractional Addressing
// Damián Keller. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)  // SINE TABLE

// orchestra
// FracAddress.orc
// Damian Keller. May 1997.
// Synthesis by fractional addressing.
// Reference: Hartmann, W.R. (1987) ÒDigital waveform generation by fractional
// addressingÓ. J. of Acoust. Soc. of America, 82(6), 1883-1891.

instr 1

  ipitch:i = cpspch(p5)                 // pitch.
  amp:i = p4                            // amplitude.
  dur:i = p3                            // duration.

  // ADD IS AN OFFSET ON THE POINTER TO THE ADDRESSES IN ft1.
  // small amount of noise will introduce correlated noise.
  // moving offsets will generate moving spectra.

  aline:a = line:a(0.5, dur, 0.001)     // aline: FROM 0 TO .5 CONTROLS AMPLITUDE,
  index:a = oscili:a(aline, ipitch, 1)  // aindex CONTROLS FREQUENCY.
  add:a = line:a(0.5, dur, 0.001)
  // add rand  .01
  sig:a = tablei:a((add + index), 1, 1)
  outall sig * amp
endin
</CsInstruments>
<CsScore>
// score
// FracAddress.sco

//  time dur amp  pitch
i 1 0    5   .854 5.00
i 1 5    5   .684 6.05
i 1 10   10  .427 8.00
</CsScore>
</CsoundSynthesizer>
