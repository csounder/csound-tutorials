<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-filter-noise-keys-modern.csd: Gated Noise around the Key
// Paris Smaragdis. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 512, 7, 0, 64, 1, 16, 0)
Tab3@global:i = ftgen(3, 0, 513, 5, .05, 512, 1)
Tab4@global:i = ftgen(4, 0, 129, 7, -1, 129, 1)
Tab5@global:i = ftgen(5, 0, 129, 7, 1, 129, -1)
Tab6@global:i = ftgen(6, 0, 512, 7, 1, 512, 0)
Tab7@global:i = ftgen(7, 0, 513, 5, .001, 128, .95, 128, .7, 257, 1)
Tab8@global:i = ftgen(8, 0, 512, 5, .001, 512, 1)
Tab100@global:i = ftgen(100, 0, 128, 7, 0, 128, 1)

instr 1
  icf:i = cpsmidinn(p4)
  ifc:i = sr / 4                      // HP cutoff defaults to SR/4
  iq:i = 15                           // q of filter, can't be zero
  ibw:i = icf / iq
  gate:k = oscili:k(1, 16, 2, 0)
  env:k = oscili:k(1, 1, 3)
  kpan:k = oscili:k(0.5, 1, 4)
  kpan = 0.5 + kpan
  anoise:a = rand:a(0.312)
  sig:a = reson(anoise, icf, ibw, 2)  // band pass
  sig = atone(sig, ifc)               // high pass
  sig = atone(sig, ifc)               // sharply
  sig = balance(sig, anoise)
  sig = sig * gate * env              // apply envelopes after balance
  left:a = a(sqrt(kpan))
  right:a = a(sqrt(1 - kpan))

  imax:i = 1 * p5 / 127
  gate = linenr:k(imax, 0, 1, 0.01)
  outs sig * left * gate, sig * right * gate
endin

instr 2
  cps:i = cpsmidinn(p4)

  cps1:i = cps * 1.649432             // cntr freq for bank of flts
  cps2:i = cps1 * 1.649432
  cps3:i = cps2 * 1.649432

  arnd:a = rand:a(19.5)               // white noise
  flt1:a = reson(arnd, cps1, 500, 1)  // bank o' filters
  flt2:a = reson(flt1, cps2, 500, 0)
  flt3:a = reson(flt2, cps3, 500, 0)
  cf1:k = oscil1(0, cps, 8, 6)        // vary the center frequency
  cfval:k = cps + cf1
  bw1:k = oscil1(0, cps, 8, 6)        // and the bandwidth
  bwval:k = cps + bw1
  flt4:a = reson(flt3, cfval, bwval, 0) // of this filter
  bal:a = balance(flt4, arnd)
reset:
  timout 0, 0.05, contin              // repeat snd every .05 secnds
  reinit reset
contin:
  sig:a = envlpx:a(bal, 3 / 2, 3, 3 / 2, 7, 1, 0.01, 0.9)
  rireturn

  imax:i = 1 * p5 / 127
  gate:k = linenr:k(imax, 0.02, 0.5, 0.001)

  kpan:k = oscili:k(0.5, 0.3, 4)
  kpan = 0.5 + kpan
  left:a = a(sqrt(kpan))
  right:a = a(sqrt(1 - kpan))

  outs sig * left * gate, sig * right * gate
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
