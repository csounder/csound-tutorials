<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-boombox-modern.csd: Boom Box: a Bass from an Octave Below
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                        // Bass enhancer inspired by the dBX120 "Boom Box"
  setksmps 1

  levl:i = p4 * 0.28           // Output level
  mix:i = p5                   // Bass boost mix: 0=Input 1=Bass Boost
  kcount:k init 0              // Initialize count to 0
  loop:k init 0                // Initialize loop to 0

  a1:a, a2:a soundin "beat1.aif"
  ain:a = a1 + a2              // Sum inputs to mono

  bass:a = butterlp(ain, 100)  // Lowpass filter input
  env:a = follow(bass, 0.025)  // Follow envelope
  env = butterlp(env, 25)      // Smooth envelope
  kin:k = downsamp(bass)       // Convert input to kr
  trig:k = trigger(kin, 0, 0)  // Detect zero crossings
  if trig == 0 goto step1      // If no zero crossing goto step1...
  kcount = kcount + 1          // ... otherwise increment count
  loop = wrap:k(kcount, 0, 4)  // Loop count at 4
step1:                         // 1
  if loop != 1 goto step2      // If count is not 1 goto step2
  down1:a = a(1)               // Set subharmonic 1 to +1
  down2:a = a(1)               // Set subharmonic 2 to +1...
  goto output                  // ... then goto output
step2:
  if loop != 2 goto step3
  down1 = -1
  down2 = 1
  goto output
step3:
  if loop != 3 goto step4
  down1 = 1
  down2 = -1
  goto output
step4:
  down1 = -1
  down2 = -1
output:                        // Output
  sub:a = butterlp(down1 + down2, 100) // Lowpass filter subharmonics
  outs1 (a1 * (1 - mix) + sub * mix * env) * levl // L level, mix and output
  outs2 (a2 * (1 - mix) + sub * mix * env) * levl // R level, mix and output

endin
</CsInstruments>
<CsScore>
//  Strt Leng Levl Boost
i 1 0.00 1.50 1.00 0.25
i 1 2.00 .    .    0.50
i 1 4.00 .    .    0.75
i 1 6.00 .    .    1.00
e
</CsScore>
</CsoundSynthesizer>
