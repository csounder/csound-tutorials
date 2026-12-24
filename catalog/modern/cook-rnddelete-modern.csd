<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-rnddelete-modern.csd: Cycles Thrown Out by Chance
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                             // Random wavecycle delete - complementary outputs

  levl:i = p4                       // Output level
  line1:i = p5 * 2 - 1              // Fraction deleted - start
  line2:i = p6 * 2 - 1              // Fraction deleted - end

  ain:a = soundin("perotin.aif")

  kin:k = downsamp(ain)             // Convert input to kr
  kline:k = line:k(line1, p3, line2) // Generate control line
  krand:k = rand:k(1)               // Generate random signal
  zero:k = trigger(kin, 0, 0)       // Detect zero crossings
  if zero == 0 goto output          // Do nothing if not zero
  if krand + kline < 0 goto delete  // Goto delete if random < 0
  adelete:a = a(1)                  // Don't delete wavecycle
  goto output
delete:
  adelete = 0                       // Delete wavecycle
output:
  outs1 ain * adelete * levl        // Output, delete and level
  outs2 ain * (1 - adelete) * levl  // Output, -delete and level

endin
</CsInstruments>
<CsScore>
// Delete - Left: 0=100% 1=0%
// Delete - Right: 0=0% 1=100%

//  Strt Leng Levl Delete1 Delete2
i 1 0.00 1.47 1.00 0.00    1.00
e
</CsScore>
</CsoundSynthesizer>
