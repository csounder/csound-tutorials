<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-soprano-keys-modern.csd: Chowning's Soprano on the Keys
// John Chowning. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab3@global:i = ftgen(3, 0, 512, 9, 1, 1, 0)
Tab4@global:i = ftgen(4, 0, 512, -7, 3000, 71, 3000, 168, 2300, 100, 2100, 71, 2000, 102, 2000)
Tab5@global:i = ftgen(5, 0, 512, -7, .025, 71, .02, 102, .025, 71, .05, 268, .06)
Tab6@global:i = ftgen(6, 0, 512, -7, .25, 71, .25, 102, .08, .05, 339, .05)
Tab7@global:i = ftgen(7, 0, 512, -7, 5, 71, 2.3, 102, 1.5, 237, 2.5, 102, 2.3)
Tab8@global:i = ftgen(8, 0, 512, -7, 5, 512, 6.5)

// chowning soprano from the dodge collection in *the csound catalog

instr 1
  note:i = cpsmidinn(p4)
  note = note * 2
  iveloc:i = 1 * p5 / 127
  gate:k = linenr:k(iveloc, 0, 1, 0.01)
  i7:i = note
  i2:i = 7000
  i2 = (i2 / i7) + 0.5
  i2 = int(i2)
  i3:i = 0.04
  i4:i = 0.25
  i5:i = 5 * 0.4
  i6:i = 5
  i8:i = i5 / i4
  i9:i = exp(1.5 * log(7000 / 32767))
  i10:i = 0.00311 * log(i7)
  i11:i = sqrt(7000 / 32767)
  i12:i = (1 - i3) * i11
  i13:i = i4 * i7
  i14:i = i9 * i3
  a1:a = linenr:a(i12, 0.1, 1, 0.08)
  a2:a = oscil:a(i13, i7, 3)
  a8:a = i7 + a2
  a4:a = linenr:a(i10, 0.6, 2, 0.1)
  a4 = oscil:a(a4, i6, 3)
  a5:a = randi:a(i10, 15)
  a6:a = linsegr:a(0.03, 0.07, 0.03, 0.03, 0, 1 - 0.1, 0)
  a6 = a4 + a5 + a6 + 1.
  a1 = oscili:a(a1, (a8 + a2) * a6, 3)
  a7:a = (a2 * i8) + i2
  a3:a = linsegr:a(0, 0.07, 0.1, 0.03, 1., 2 - 0.18, 1, 0.02, 0.1, 0.06, 0)
  a3 = a3 * (i9 * i3)
  a3 = oscili:a(a3, a7 * a6, 3)

  outall (((a1 + a3) * 10000) * gate) / 14895
endin
</CsInstruments>
<CsScore>
// end of score
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
