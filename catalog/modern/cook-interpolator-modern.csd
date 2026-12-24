<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-interpolator-modern.csd: One Sample in a Hundred
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 100
nchnls = 2
0dbfs = 1

instr 1        // Sample1 interpolator - Set kr to rate wanted

  levl:i = p4  // Output level

  ain:a = soundin("guitar.aif")
  kin:k = downsamp(ain)
  aout:a = interp(kin)
  outall aout * levl

endin
</CsInstruments>
<CsScore>
//  Strt Leng Levl
i 1 0.00 1.47 1.00
e
</CsScore>
</CsoundSynthesizer>
