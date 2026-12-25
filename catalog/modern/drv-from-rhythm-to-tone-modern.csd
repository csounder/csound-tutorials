<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-from-rhythm-to-tone-modern.csd: From a Rhythm to a Tone
// Unknown author. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 16, 10, 1, .5, .333, .25, .2)

maxalloc 1, 60

// polyphony-dependent arpeggiators

gndx@global:i = 0
grvb@global:a init 0

instr 1
  knotes:k[] = fillarray:k(0, 1, 2, 3, 4, 5, 6, 7)

  env:k = expsegr:k(1, 0.8, 0.001)
  sig:a = oscil:a(env, cpsmidinn(p4 + knotes[gndx]), 2)
  gndx += 1
  gndx = gndx % 8

  grvb += sig

  outs sig * 0.3, sig * 0.3
endin

instr 2
  S_line:S = sprintf("i1 0 .01 %d", p5)
  trig:k = metro(1000 / (30000./p4))
  scoreline S_line, trig
endin

instr 99
  al:a, ar:a reverbsc grvb, grvb, 0.8, 12000
  outs al * 0.3, ar * 0.3
  clear grvb
endin
</CsInstruments>
<CsScore>
i 2  0  6  40  36
i 2  6  6  80  72
i 2  12 8  160 60
i 2  20 8  320 84
i 99 0  32
e
</CsScore>
</CsoundSynthesizer>
