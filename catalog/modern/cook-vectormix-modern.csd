<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-vectormix-modern.csd: Vector Mixer
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4097, -7, 0, 2048, 1, 2048, 0)  // Unipolar triangle

instr 1         // 4-way vector mixer with LFOs

  levl:i = p4   // Output level
  rate1:i = p5  // X LFO rate
  rate2:i = p6  // Y LFO rate

  dclick:k = linseg:k(0, 0.002, 1, p3 - 0.004, 1, 0.002, 0)
  lfo1:a = oscili:a(1, rate1, 1)
  lfo2:a = oscili:a(1, rate2, 1)
  in1:a = diskin:a("dl_break1.aif", 1, 0, 1)
  in2:a = diskin:a("hamlet.aif", 1, 0, 1)
  in3:a = diskin:a("guitar.aif", 1, 0, 1)
  in4:a = diskin:a("perotin.aif", 1, 0, 1)
  out1:a = in1 * lfo1 + in2 * (1 - lfo1)
  out2:a = in3 * lfo1 + in4 * (1 - lfo1)
  aout:a = out1 * lfo2 + out2 * (1 - lfo2)
  outall aout * dclick * levl

endin
</CsInstruments>
<CsScore>
//  Strt Leng Levl RateX RateY
i 1 0.00 4.00 1.00 3.37  1.21
e
</CsScore>
</CsoundSynthesizer>
