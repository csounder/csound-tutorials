<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-pluck-and-field-modern.csd: Raspberry Pi: Pluck and Field
// Montez Hardy. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)
Tab2@global:i = ftgen(2, 0, 16, 7, 1, 8, 0, 8)  // square
Tab3@global:i = ftgen(3, 0, 16384, 10, 1, 0.5, 0.3, 0.25, 0.2, 0.167, 0.14, 0.125, .111)  // Sawtooth
Tab4@global:i = ftgen(4, 0, 16384, 10, 1, 0, 0.3, 0, 0.2, 0, 0.14, 0, .111)  // Square
Tab5@global:i = ftgen(5, 0, 16384, 10, 1, 1, 1, 1, 0.7, 0.5, 0.3, 0.1)  // Pulse

instr 1

  kcps:k = 220
  icps:i = 220
  ifn:i = 0
  meth:i = 1
  mid:i = cpsmidinn(p4)
  vol:i = 0.8                            // controller 7, 0 to 1
  sig:a = pluck(1 * vol, 1 * mid, 1 * icps, ifn, meth, 0.1, 10)
  outs sig * 0.42, sig * 0.42

endin

instr 2

  res:a = adsr:a(0.90, 0.79, 0.75, 0.2)

  ims:i = 50
  a2:a = poscil3:a(ims / 10, 1 / p3, 2)  // make an LFO
  a2 = a2 + ims / 2

  cps:i = cpsmidinn(p4)
  wavepck:i = 3                          // controller 10, 1 to 5
  aout:a = oscil:a(0.15, cps, 1)
  out2:a = oscil:a(0.15, cps, 1 * wavepck)
  aouts:a = aout * out2

  ips:i = 13.6                           // controller 7, 0 to 17
  sig:a = vdelay((aouts * ips) * res, a2, ims)

  outs sig * 0.42, sig * 0.42

endin
</CsInstruments>
<CsScore>
// i 1 5  5 4 ;needs 2 extra parameters (iparm1, iparm2)
// i 1 10 5 6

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

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 8.8  0.66 48 100
i 2 9.4  0.66 55 80
i 2 10   0.66 60 90
i 2 10.6 0.66 63 85
i 2 11.2 0.66 67 95
i 2 11.8 0.66 72 110
i 2 12.4 0.66 70 90
i 2 13   1.32 67 80
i 2 14.2 3    48 85
i 2 14.2 3    60 85
i 2 14.2 3    63 85
i 2 14.2 3    67 85
</CsScore>
</CsoundSynthesizer>
