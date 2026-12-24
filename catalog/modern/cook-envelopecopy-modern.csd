<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-envelopecopy-modern.csd: The Envelope of Another Sound
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                                  // Replaces envelope of one sound with that of another
  setksmps 1

  levl:i = p4                            // Output level
  env1:k init 1                          // Initialize output 1
  env2:k init 1                          // Initialize output 2

  ain1:a = soundin("perotin.aif")        // Carrier
  ain1 = ain1 * 32768
  ain2:a = soundin("hamlet.aif")         // Modulator
  ain2 = ain2 * 32768

  kin1:k = downsamp(ain1)                // Convert to kr
  kin1 = mirror:k(kin1, 0, 32767)        // Full wave rectify
  if kin1 > env1 goto up1                // See if input larger than output
  env1 = env1 - ((32767 - kin1) / 1000)  // Release
  goto out1
up1:
  env1 = kin1                            // Attack
out1:
  aout1:a = ain1 * (32767 / (env1 + 1))  // De-envelope
  kin2:k = downsamp(ain2)                // Convert to kr
  kin2 = mirror:k(kin2, 0, 32767)        // Full wave rectify
  if kin2 > env2 goto up2                // See if input larger than output
  env2 = env2 - ((32767 - kin2) / 1000)  // Release
  goto out2
up2:
  env2 = kin2                            // Attack
out2:
  aout2:a = aout1 * (env2 / 32767)       // Apply new envelope
  outall (aout2 * levl) / 32768          // Level and output

endin
</CsInstruments>
<CsScore>
//  Strt Leng Levl
i 1 0.00 1.50 1.00
e
</CsScore>
</CsoundSynthesizer>
