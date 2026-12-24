<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-slewlimiter-modern.csd: Slew Limiter
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                           // Slew limiter
  setksmps 1

  levl:i = p4                     // Output level
  slew1:i = p5                    // Slew rate - start
  slew2:i = p6                    // Slew rate - end
  kout:k init 0                   // Initialise output

  ain:a = soundin("dl_break1.aif")
  ain = ain * 32768

  kin:k = downsamp(ain)           // Convert to kr
  slew:k = expon:k(slew1, p3, slew2) // Generate exponential sweep
  if kin > (kout + slew) goto up  // Detect slew up over limit
  if kin < (kout - slew) goto dn  // Detect slew down over limit
  kout = kin                      // Let pass if below slew limit
  goto out                        // Goto output
up:
  kout = kout + slew              // Limit slew up
  goto out                        // Goto output
dn:
  kout = kout - slew              // Limit slew down
  goto out                        // Goto output
out:
  aout:a = upsamp(kout)           // Convert to sr
  outall (aout * levl) / 32768    // Level and output

endin
</CsInstruments>
<CsScore>
//  Strt Leng Levl Slew1 Slew2
i 1 0.00 1.47 1.00 32767 1.00
e
</CsScore>
</CsoundSynthesizer>
