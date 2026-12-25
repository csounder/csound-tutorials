<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syl-form1-modern.csd: Live Code Synth: Form1, Soprano Ah
// Steven Yi. From The Csound Catalog: Steven Yi: Live Coding. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

grvL@global:a init 0
grvR@global:a init 0

g_lc_sine@global:i = ftgen(0, 0, 65536, 10, 1)

// Formant Synth, buzz source, soprano ah formants
instr 1
  cps:i = cpsmidinn(p4)
  amp:i = p5 / 127 * 0.4
  vib:k init 1     // Vibrato, 0 to 6
  kvoice:k init 1  // Size of the voice, 0.5 to 1.4
  kpan:k init 0.5  // Pan, 0 to 1
  send:k init 0.2  // Reverb, 0 to 1

  sig:a = buzz(1, cps * (1 + lfo(0.003 * vib, 4)), (sr / 2) / cps, g_lc_sine)

  a1:a = butterbp(sig, 800 * kvoice, 80)
  a2:a = butterbp(sig * ampdbfs(-6), 1150 * kvoice, 90)
  a3:a = butterbp(sig * ampdbfs(-32), 2900 * kvoice, 120)
  a4:a = butterbp(sig * ampdbfs(-20), 3900 * kvoice, 130)
  a5:a = butterbp(sig * ampdbfs(-50), 4950 * kvoice, 140)

  sig = a1 + a2 + a3 + a4 + a5
  sig *= 35 * amp * adsr(0.05, 0, 1, 0.01)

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
