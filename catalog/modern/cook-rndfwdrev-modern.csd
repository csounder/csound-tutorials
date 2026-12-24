<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-rndfwdrev-modern.csd: Forward and Backward by Chance
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 524288, 1, "perotin.aif", 0, 4, 0)  // Sample1

instr 1                        // Constant pitch random forward / reverse Sample indexer
  setksmps 1

  levl:i = p4                  // Output level
  istart:i = p5                // Initial position
  rate:i = p6 / kr             // Replay rate: 1=Original Pitch
  rev:i = p7                   // Reversing rate
  ramp:k init istart           // Initialise ramp

  iseed:i = rnd(1)             // Generate random seed value
  krnd:k = randi:k(1, rev, iseed) // Generate random numbers
  if krnd > 0 goto up          // Goto 'up' 50% of the time, if not...
  ramp = ramp + rate           // ...Decrement ramp
  goto out
up:
  ramp = ramp - rate           // Increment ramp
  goto out
out:
  ind:k = mirror:k(ramp, 0, 1) // Constrain ramp 0 < 1
  ain:a = tablei:a(ind, 1, 1)  // Index Sample table
  outall ain * levl            // Output and level

endin
</CsInstruments>
<CsScore>
//  Strt Leng Levl Init Rate Reverse
i 1 0.00 8.00 1.00 0.50 1.00 3.21
e
</CsScore>
</CsoundSynthesizer>
