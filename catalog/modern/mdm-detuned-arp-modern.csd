<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-detuned-arp-modern.csd: Three LFOs Play an Arpeggio
// Unknown author. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1, .5, .333, .25, .125)  // GEN10
Tab2@global:i = ftgen(2, 0, 2, 7, 1, 1, 1, 0, 0, 1, 0)  // GEN7

// 23arpeggiator.csd

instr 1                                                   // Arpeggiator

  num:i = p4
  cps:i = cpsmidinn(p4)
  vol:i = 0.107                                           // controller 70, 500 to 10000
  iamp:i = vol * p5 / 127

  atk:i = rnd(0.02) + 0.003
  detune:i = 25                                           // controller 73, 0 to 50
  kmp:k = linsegr:k(0, atk, iamp, 1, iamp, 2, iamp * 0.2, 1, 0) // **use relase < 7 secs
  amp:a = interp(kmp)

  osc1:k = oscil:k(2, 4, 2)
  osc2:k = oscil:k(2, 0.5, 2)
  osc3:k = oscil:k(2, 2, 2)
  osc4:k = oscil:k(2, 1, 2)
  osc5:k = oscil:k(2, 0.25, 2)

  k1:k = osc1 + osc2 + osc3 + osc4

  a1:a = oscili:a(amp, cps * k1, 1)
  a2:a = oscili:a(amp, cps * 0.994 * k1, 1)
  a3:a = oscili:a(amp, cps * 0.006 * k1, 1)
  a4:a = oscili:a(amp, cps * 0.501 * k1, 1)
  a5:a = a1 + a2 + a3 + a4
  outall a5

endin
</CsInstruments>
<CsScore>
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
