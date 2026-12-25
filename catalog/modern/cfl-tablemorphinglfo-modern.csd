<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-tablemorphinglfo-modern.csd: Table Morphing LFO
// Takahiko Tsuchiya. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

gmorf@global:i = ftgen(1, 0, 3, -2, 3, 4, 5)
gmres@global:i = ftgen(2, 0, 1024, 10, 1)
gwav1@global:i = ftgen(3, 0, 1024, 10, 1)
gwav2@global:i = ftgen(4, 0, 1024, 10, 1, 0, 0.333, 0, 0.2, 0, 0.143, 0, 0.111)
gwav3@global:i = ftgen(5, 0, 1024, 10, 1, 0.5, 0.333, 0.25, 0.2, 0.167, 0.143, 0.125, 0.111, 0.1)

gbpm@global:i = 120
giwn@global:i = 60 / gbpm * 4

chn_k "kLFOout", 2
turnon 1
instr 1999          // the end
  event_i "e", 0, 33
endin

instr 1

  kswitch:k init 0  // switch

  frq:k init 2      // Frequency, 0.01 to 200

  kinterp:k init 1  // toggle 2, 0 to 1
  if kinterp == 1 then
  LFOout:k = oscili:k(1, frq, 2, 0)
  // kLFOout port kLFOout, 3
  else
  LFOout = oscil:k(1, frq, 2, 0)
  endif

  kplay:k init 1    // lfo Play
  chnset LFOout * kplay, "kLFOout"

endin

// the wave of table 2 is a mixture of tables 3, 4 and 5
instr 10
  ftindex:k init 0  // Morph Index, 0 to 1
  klf:k = lfo:k(0.5, 0.13)
  ftmorf limit((ftindex * 2) + 1 + klf * 2, 0, 1.999), 1, 2
endin

turnon 10

instr 3

  turnoff2 1, 0, 0

endin

instr 4

  turnon 1

endin

// the LFO made audible: it moves the pitch and the filter of a tone
instr 20
  kl:k = chnget:k("kLFOout")
  as:a = vco2(0.25, 220 * 2^(kl / 4), 0)
  af:a = moogladder(as, 1200 * 2^(kl * 1.5), 0.4)
  outs af * 5.6, af * 5.6
endin
</CsInstruments>
<CsScore>
i 1999 0 33  // stops after 33 seconds
i 20   0 30
</CsScore>
</CsoundSynthesizer>
