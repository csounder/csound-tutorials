<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-4waysplicer-modern.csd: Four-Way Splicer
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                     // 4-Way Splicer: Switches between inputs when at similar level
  setksmps 1

  levl:i = p4               // Output level
  range:i = (2^p5) / 65536  // Similarity needed to splice: 1 to 16 bits
  kcount:k init 0           // Initialize counter
  gate1:k init 1            // Initialize gate 1
  gate2:k init 0            // Initialize gate 1
  gate3:k init 0            // Initialize gate 1
  gate4:k init 0            // Initialize gate 1

  ain1:a = diskin:a("dl_break1.aif", 1, 0, 1)
  ain1 = ain1 * 32768
  ain2:a = diskin:a("hamlet.aif", 1, 0, 1)
  ain2 = ain2 * 32768
  ain3:a = diskin:a("dl_break1.aif", 1, 0, 1)
  ain3 = ain3 * 32768
  ain4:a = diskin:a("hamlet.aif", 1, 0, 1)
  ain4 = ain4 * 32768

  kin1:k = downsamp(ain1)   // Convert to kr
  kin2:k = downsamp(ain2)   // Convert to kr
  kin3:k = downsamp(ain3)   // Convert to kr
  kin4:k = downsamp(ain4)   // Convert to kr
  kin1 = int(kin1 * range)  // Quantise
  kin2 = int(kin2 * range)  // Quantise
  kin3 = int(kin3 * range)  // Quantise
  kin4 = int(kin4 * range)  // Quantise
  if kcount == 1 goto step2 // Select input pair to compare
  if kcount == 2 goto step3
  if kcount == 3 goto step4
  if kcount == 4 goto step1
step1:
  if kin1 != kin2 goto out  // If unequal go to output
  gate1 = 0                 // Set gates
  gate2 = 1
  gate3 = 0
  gate4 = 0
  kcount = 1                // Set count
  goto out
step2:
  if kin2 != kin3 goto out  // If unequal go to output
  gate1 = 0                 // Set gates
  gate2 = 0
  gate3 = 1
  gate4 = 0
  kcount = 2                // Set count
  goto out
step3:
  if kin3 != kin4 goto out  // If unequal go to output
  gate1 = 0                 // Set gates
  gate2 = 0
  gate3 = 0
  gate4 = 1
  kcount = 3                // Set count
  goto out
step4:
  if kin4 != kin1 goto out  // If unequal go to output
  gate1 = 1                 // Set gates 2
  gate2 = 0
  gate3 = 0
  gate4 = 0
  kcount = 4                // Set count
out:                        // Output section
  out1:a = ain1 * gate1 + ain2 * gate2 // Gate input signals to splice
  out2:a = ain3 * gate3 + ain4 * gate4 // Gate input signals to splice
  outall ((out1 + out2) * levl) / 32768 // Output and level

endin
</CsInstruments>
<CsScore>
//      Strt  Leng  Levl  Range: 1 to 16 bits
i 1 0.00 4.00 1.00 02
i 1 4.00 .    .    15
e
</CsScore>
</CsoundSynthesizer>
