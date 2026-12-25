<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-clarinet-by-hand-modern.csd: A Clarinet Built by Hand
// Unknown author. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 7, 0, 124, 1, 800, 0, 100, 0)
Tab2@global:i = ftgen(2, 0, 1024, 7, 0, 800, 1, 124, 0, 100, 0)
Tab3@global:i = ftgen(3, 0, 1024, 10, 1)
Tab4@global:i = ftgen(4, 0, 1024, 10, 1, 1, 1, 1, 1, 1)
Tab100@global:i = ftgen(100, 0, 128, 7, 0, 128, 1)

instr 1                            // waveguide clarinet

  // init section

  ipitch:i = cpsmidinn(p4)
  damp:i = 1000                    // determines brightness of clarinet
  pmax:i = 10                      // max mouth pressure
  vol:i = 0.0305                   // bring to audible level factor
  pbp:a init 0                     // init the returning pressure wave

  // control section

  apm:a = linseg:a(0, p3 / 2, pmax, p3 / 2, 0)

  am:a = a(0.01)                   // embrochure/reed stiffness factor

  krand:k = rand:k(1)              // random element
  krand = port(krand, 1 / kr)
  apm = apm - (krand * pmax) / 10

  kvs:k = line:k(0, p3, 1)         // simple time varying vibrato
  kpitch:k = oscil:k(kvs * 50, kvs * 5, 3)
  kpitch = ipitch - kpitch + krand * 50
  growl:a = oscil:a(apm, 100, 4)   // growling
  apm = apm + growl

  // waveguide starts here

  // the ugly variable names mean:

  // apdp:         CLOSED REED PRESSURE DROP
  // apbp, apbm:   TRAVELING PRESSURE WAVES
  // atr:          REED RESPONCE TO PRESSURE
  // abell:        PRESSURE WAVE AT BELL
  // arefl:        REFLECTED PRESSURE WAVE AT BELL
  // aout:         OUTPUT FROM BELL

  pdp:a = 2 * pbp - apm
  atr:a = 1 - am * (pdp - pmax)
  // atr           reed      apdp, ipmax, am     ;My reed opcode (not used now)
  pbm:a = apm / 2 + atr * pdp / 2  // Start from reed

  // mit csound implementation (no vibrato and pitch bends)

  bell:a = delay(pbm, 0.5 / ipitch) // go to bell
  refl:a = tone(-bell, damp)       // damp/reflect on bell
  aout:a = atone(bell, damp)       // get out of bell
  pbp = delay(refl, 0.5 / ipitch)  // go back to reed

  imax:i = 1 * p5 / 127
  gate:k = linenr:k(imax, 0.02, 0.5, 0.001)

  outs aout * vol * gate, aout * vol * gate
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
