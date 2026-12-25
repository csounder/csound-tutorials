<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syl-organ3-modern.csd: Live Code Synth: Organ3, Claribel Flute
// Steven Yi. From The Csound Catalog: Steven Yi: Live Coding. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

grvL@global:a init 0
grvR@global:a init 0

gorgan_claribel_flute@global:i = ftgen(0, 0, 65536, 10, 1, ampdbfs(-30), ampdbfs(-35), ampdbfs(-40), ampdbfs(-32), ampdbfs(-40), ampdbfs(-42))

// Wavetable Organ using Flute 8' and Flute 4', wavetable based on Claribel Flute http://www.pykett.org.uk/the_tonal_structure_of_organ_flutes.htm
instr 1
  cps:i = cpsmidinn(p4)
  amp:i = p5 / 127 * 0.25
  foot:k init 0    // Sixteen-foot stop, 0 to 1
  kpan:k init 0.5  // Pan, 0 to 1
  send:k init 0.2  // Reverb, 0 to 1

  sig:a = oscili(amp, cps, gorgan_claribel_flute)
  sig += oscili(amp * foot, cps * 0.5, gorgan_claribel_flute)
  sig += oscili(amp, cps * 2, gorgan_claribel_flute)

  sig *= linen:a(1, 0.02, p3, 0.01)

  aL:a, aR:a pan2 sig, kpan
  outs aL, aR
  grvL = grvL + aL * send
  grvR = grvR + aR * send
endin

instr 99           // the reverb of the library's mixer
  size:k init 0.7  // Reverb size, 0.3 to 0.97
  aL:a, aR:a reverbsc grvL, grvR, size, 12000
  outs aL, aR
  clear grvL, grvR
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0 3.8  48 90
i 1  0 1.9  60 75
i 1  0 1.9  64 85
i 1  0 3.8  67 80
i 1  2 1.9  62 100
i 1  2 1.9  65 90
i 1  4 3.8  43 75
i 1  4 1.9  59 85
i 1  4 1.9  62 80
i 1  4 3.8  67 100
i 1  6 1.9  60 90
i 1  6 1.9  64 75
i 1  8 4    48 85
i 1  8 4    60 80
i 1  8 4    64 100
i 1  8 4    72 90
i 99 0 14.5
e
</CsScore>
</CsoundSynthesizer>
