<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-flanged-voice-modern.csd: Flange a Greeting
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 1024, -8, .1, 512, .9, 512, .1)

instr 1

  ip3:i = 3.02362      // controller 1, 0 to 8
  ims:i = 7.79528      // controller 2, 0 to 15
  pch:k init 0.645669  // controller 3, -2 to 2

  // a1       in
  a1:a = diskin2:a("hellorcb.aif", pch, 0, 1)

  k1:k = line:k(0.1, ip3, 16)
  a2:a = oscil:a(ims, k1 / ip3, 2)
  a3:a = vdelay(a1, a2, ims)
  a4:a = vdelay(a3, a2, ims)
  a5:a = vdelay(a4, a2, ims)

  gate:k = linseg:k(0, 0.001, 1, ip3 * 0.998, 1, 0.001, 0)
  mgate:k = linsegr:k(0, 0.1, 1, 2, 0)

  outall ((a1 + a3 + a4 + a5) * gate * mgate) * 0.52
endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
