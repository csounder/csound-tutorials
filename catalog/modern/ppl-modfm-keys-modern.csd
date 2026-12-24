<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ppl-modfm-keys-modern.csd: Modified FM on the Keys
// Victor Lazzarini. From The Csound Catalog: Dr.B's Models: Friends and Colleagues. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65537, 19, 1, 1, 90, 0)
Tab2@global:i = ftgen(2, 0, 131073, -5, 56000, 4096, 1500, 4096, 241, 8192, 40, 8192, 15, 8192, 6.4, 32768, 1, 65536, 0.17)
Tab3@global:i = ftgen(3, 0, 65537, "exp", 0, -14, 1)

grec@global:a init 0

instr 1

  // table ranges
  bot:i = 55
  top:i = 7040
  itm:i = 14

  // MIDI input
  vib:k init 0     // controller 1, 0 to 0.001
  kmod:k init 0.1  // controller 7, 1 to 0.1
  rat:k init 0.5   // controller 8, 1 to 0.5
  scl:k init 0.3   // controller 7, 1 to 0.3
  kfr:k = cpsmidinn(p4)
  ifr:i = cpsmidinn(p4)
  scal:i = ifr / 440

  // mod index & vibrato control
  ndx:k = tablei:k((kfr - bot) / (top - bot), 2, 1)
  ndx = ndx * kmod
  vibw:k = kfr * vib
  kv:k = oscili:k(vibw, 5, 1)

  // bandlimited saw modFM algorithm
  amod:a = oscili:a(ndx, kfr + kv, 1)
  aexp:a = tablei:a((ndx - amod) / itm, 3, 1)
  car:a = oscili:a(0dbfs * aexp, kfr * rat + kv, 1)
  aout:a = integ:a(car)
  blk:a = dcblock2(aout * 0.333)
  sig:a = dcblock2(blk)

  // envelope shaper
  env:k = expsegr:k(0.0001, 0.005 * scal, 0.5, 3, 0.001, 0.01, 0.0001)
  sig = sig * env * scl

  // output
  outs sig, sig

  // recording patchcord
  grec = sig + grec

endin

// test instrument
instr 30
  bot:i = 55
  top:i = 7040
  tmx:i = 14
  kfc:k = expon:k(bot, p3, top)
  ndx:k = tablei:k((kfc - bot) / (top - bot), 2, 1)
  mod:a = oscili:a(ndx, kfc * 2, 1)
  ndx = ndx / 2
  aexp:a = tablei:a((ndx - mod) / tmx, 3, 1)
  car:a = oscili:a(0dbfs * aexp, kfc, 1)
  aout:a = integ:a(car)
  out2:a = dcblock2(aout * 0.75)
  out3:a = dcblock2(out2)
  env:k = linseg:k(0, 1, 0.05, p3 - 1.5, 0.05, 0.5, 0)
  outs out2 * env, out2 * env
endin

// recording instrument
instr 100
  fout "analogtest.wav", 2, grec
  grec = 0
endin
</CsInstruments>
<CsScore>
// cosine wave

// exponential

// i100 0 60
// i30 0 20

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
