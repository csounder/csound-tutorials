<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-random-switch-modern.csd: Notes that Replace Themselves
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1999                     // the end
  event_i "e", 0, 30
endin

instr 1
  trig:k = random:k(0, 1)
  if trig > 0.99 then          // if ktrig
  freq:k = random:k(400, 800)  // calculate new frequency
  event "i", 1, 0, -1, freq    // turn on the next instance of i1
  turnoff                      // and end this one
  endif
  asin:a = oscils(0dbfs / 10, p4, 0)
  env:a = linenr:a(asin, 0.01, 0.1, 0.01)
  outall env / 331
endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
i 1    0 -1 400
</CsScore>
</CsoundSynthesizer>
