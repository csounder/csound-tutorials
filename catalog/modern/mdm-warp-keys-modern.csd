<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-warp-keys-modern.csd: Time Stretch under Your Hand
// Unknown author. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 262144, 1, "sa_hellorcb.aif", 0, 4, 0)
Tab3@global:i = ftgen(3, 0, 4097, 20, 2, 1)

instr 1
  cps:i = cpsmidinn(p4)
  amp:i = 0.305 * p5 / 127
  twarp:k = 6.09646   // controller 2, .25 to 25
  twarp = portk(twarp, 0.1)
  kt2:k = madsr:k(0.1, 0.1, 0.5, 0.1)
  resamp:k = 1.13583  // controller 1, .25 to 4
  resamp = portk(resamp, 0.1)
  a1:a sndwarp amp, twarp + kt2, resamp, 2, 0, 2000, 1000, 10, 3, 0
  a2:a = linenr:a(a1, 0.01, 0.4, 0.5)
  outall a2
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
