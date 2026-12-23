<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-2waysplicer-modern.csd: Two-Way Splicer
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                      // 2-Way Splicer: Switches between inputs when at similar level
  setksmps 1

  levl:i = p4                // Output level
  range:i = (2^p5) / 2       // Similarity needed to splice: 1 to 16 bits
  kcount:k init 0
  gate1:k init 1
  gate2:k init 0

  ain1:a = soundin("marimba.aif")
  ain2:a = soundin("oboe.aif")

  kin1:k = downsamp(ain1)    // Convert to kr
  kin2:k = downsamp(ain2)    // Convert to kr
  kin1 = int(kin1 * range)   // Quantise
  kin2 = int(kin2 * range)   // Quantise
  if kcount == 1 goto look2  // Flip count
  if kcount == 2 goto look1  // Flip count
look1:
  if kin1 != kin2 goto out   // If unequal, skip to output
  gate1 = 0
  gate2 = 1
  kcount = 1
  goto out
look2:
  if kin2 != kin1 goto out   // If unequal, skip to output
  gate1 = 1
  gate2 = 0
  kcount = 2
out:                         // Output section
  out1:a = ain1 * gate1 + ain2 * gate2 // Gate input signals to splice
  outall out1 * levl         // Output and level

endin
</CsInstruments>
<CsScore>
//    Strt  Leng  Levl  Range: 1 to 16 bits
i 1 0.00 1.47 1.00 08
e
</CsScore>
</CsoundSynthesizer>
