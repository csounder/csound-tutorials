<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-sone-modern.csd: Equally Loud?
// Unknown author. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)

// sonetest.orc

instr 1

  ifq:i = cpspch(p4 + 4)
  isones:i = p5
  asones:a = expseg:a(0.1, 0.1, isones, p3 - 0.11, isones, 0.01, 0.1)
  res1:a = pow:a(asones / ifq, 3, 1)
  res2:i = pow:i(10, -12)
  adb:a = 10 * ((log((res1) / res2)) / log(10))
  mpenv:a = ampdb(adb)
  amp:a = mpenv
  sig:a = oscili:a(amp, ifq, 1)

  outs sig / 32768, sig / 32768

endin
</CsInstruments>
<CsScore>
// sonetest.sco

// sones  !According to the equation these should sound equally loud!
i 1 0   1 1.00 2.816
i 1 1.5 1 2.00
i 1 3   1 3.00
i 1 4.5 1 4.00
i 1 6   1 5.00
i 1 7.5 1 6.00
i 1 9   1 7.00
i 1 10  1 8.00
e
</CsScore>
</CsoundSynthesizer>
