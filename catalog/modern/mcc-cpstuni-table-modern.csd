<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-cpstuni-table-modern.csd: Tunings for Score Notes
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// GEN02 TUNING TABLE (SEE MANUAL ENTRY FOR 'cpstuni' OPCODE FOR DETAILS)
// fn_num | init_time | size | gen_routine | num_grades | repeat |  base_freq     | base_key_midi | tuning_ratios:-0-|----1----|---2----|----3----|----4----|----5----|----6----|----7----|----8----|----9----|----10-----|---11----|---12---|---13----|----14---|----15---|---16----|----17---|---18----|---19---|----20----|---21----|---22----|---23---|----24----|----25----|----26----|----27----|----28----|----29----|----30----|----31----|----32----|----33----|----34----|----35----|----36----|
gTTable1@global:i = ftgen(1, 0, 64, -2, 12, 13, cpsmidinn(60), 60, 1 / 5, 2 / 5, 3 / 5, 4 / 5, 5 / 5, 6 / 5, 7 / 5, 8 / 5, 9 / 5, 10 / 5, 11 / 5, 12 / 5, 13 / 5)

// icps  cpstuni2  inote,itable
// initialisation:
// inote  -- Note number (as in MIDI). Fractional values will be interpretted appropriately.
// itable -- Function table number containing tuning ratios (see manual entry or my example for 'cpstun' for further details).
// ouput arg:
// icps   -- CYCLES-PER-SECOND FREQUENCY

opcode cpstuni2(note:i, itable:i):i
  cpsLo:i = cpstuni(int(note), itable)                    // define a cps value for the integer note value beneath the fractional note value
  cpsUp:i = cpstuni(int(note) + 1, itable)                // define a cps value for the integer note value above the fractional note value
  octLo:i = octcps(cpsLo)                                 // lower pitch in oct format
  octUp:i = octcps(cpsUp)                                 // upper pitch in oct format
  cps:i = cpsoct(octLo + ((octUp - octLo) * frac(note)))  // linearly interpoloated pitch according to fractional note value in oct format
  xout cps
endop

instr 1
  // print p4
  cps:i = cpstuni2(p4, gTTable1)                          // derive a CPS value from note played and pitch bend using the user defined tuning system
  env:a = expseg:a(0.001, 0.01, 1, (p3 / 2) - 0.01, 1, p3 / 5, 0.001) // amplitude envelope (release sensing)
  sig:a = vco2(0.2, cps, 4, 0.5)                          // create a triangle wave oscillator
  outall (sig * env) * 4.3                                // send audio to output
endin
</CsInstruments>
<CsScore>
// p4 = note number
// a scale - whole number steps
i 1 0 0.2 60
i 1 + .   >
i 1 + .   >
i 1 + .   >
i 1 + .   >
i 1 + .   >
i 1 + .   >
i 1 + .   >
i 1 + .   >
i 1 + .   >
i 1 + .   >
i 1 + .   >
i 1 + .   72

// a scale - steps of 0.5
i 1 + . 60
i 1 + . >
i 1 + . >
i 1 + . >
i 1 + . >
i 1 + . >
i 1 + . >
i 1 + . >
i 1 + . >
i 1 + . >
i 1 + . >
i 1 + . >
i 1 + . >
i 1 + . >
i 1 + . >
i 1 + . >
i 1 + . >
i 1 + . >
i 1 + . >
i 1 + . >
i 1 + . >
i 1 + . >
i 1 + . >
i 1 + . >
i 1 + . 72

// a scale - steps of 0.25
i 1 + .1 60
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  >
i 1 + .  72
e
</CsScore>
</CsoundSynthesizer>
