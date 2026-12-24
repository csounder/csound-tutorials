<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-cook-fold-modern.csd: Limit, Mirror, Wrap
// Steven Cook. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                // Limit / Mirror / Wrap

  gain1:i = p4         // Gain start
  gain2:i = p5         // Gain end
  levl1:i = p6 * 0.85  // +Level
  levl2:i = p7 * 0.85  // -Level
  imode:i = p8         // 1=Limit, 2=Mirror, 3=Wrap

  kgain:k = line:k(gain1, p3, gain2)

  ain:a = diskin2:a("sa_BT_Fast_Satellite.wav", 1, 0, 1)
  ain = ain * kgain

  if imode == 1 goto limit
  if imode == 2 goto mirror
  a1:a = wrap:a(ain, levl2, levl1)
  goto out

limit:
  a1 = limit:a(ain, levl2, levl1)
  goto out

mirror:
  a1 = mirror:a(ain, levl2, levl1)

out:
  outall a1

endin
</CsInstruments>
<CsScore>
// Mode: 1=Limit 2=Mirror 3=Wrap
// Gain1=Start
// Gain2=End

//  Strt Leng Gain1 Gain2 +Levl -Levl Mode
i 1 0.00 3    4.00  1.00  0.25  -1.00 1
s
//  Strt Leng Gain1 Gain2 +Levl -Levl Mode
i 1 1.00 3    4.00  1.00  0.25  -1.00 2
s
//  Strt Leng Gain1 Gain2 +Levl -Levl Mode
i 1 1.00 3    4.00  1.00  0.25  -1.00 3
e
</CsScore>
</CsoundSynthesizer>
