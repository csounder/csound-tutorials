<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-glockenspiel-modern.csd: Glockenspiel
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Initialize the global variables.

// function tables containing modal ratios, Q values and dB values
// Must be in this order: Ratios, Qs, Amps(dBs)
// Must all contain the same number of members
gGlockenspielRatios@global:i = ftgen(0, 0, 0, -2, 1567.982 / 1567.982, 4400 / 1567.982, 6430 / 1567.982, 8370 / 1567.982, 3140 / 1567.982, 10420 / 1567.982, 12420 / 1567.982, 13840 / 1567.982, 17025 / 1567.982, 20515 / 1567.982)
gGlockenspielQs@global:i = ftgen(0, 0, 0, -2, 3000, 600, 1700, 1000, 2000, 800, 4000, 2000, 3300, 3000)
gGlockenspieldBs@global:i = ftgen(0, 0, 0, -2, -10, -19, -27, -8, -37, -31, -35, -23, -28, -27)

gTestRatios@global:i = ftgen(0, 0, 0, -2, 1)
gTestQs@global:i = ftgen(0, 0, 0, -2, 1000)
gTestdBs@global:i = ftgen(0, 0, 0, -2, -6)

// giRndPitches f # time size 21 type level [arg1  [arg2]]
gRndRatios@global:i = ftgen(0, 0, 1028576, 21, 6, 1)
giNotesActive@global:i[] init 128

// UDO that defines a single mode partial (recursive according to members in function table)
opcode ModePartial, a, aikio
  Imp:a, CPS:i, Sus:k, Ratios:i, iCount:i xin          // read in variables
  RandOS:i = 0.01                                      // random offset ratio of partials to add a bit of variation
  CPSL:i = CPS * table:i(iCount, Ratios) * (octave(table(iCount + int(CPS), gRndRatios) * RandOS)) // derive freq value for this partial
  iQL:i = table:i(iCount, Ratios + 1) * 2              // derive Q value for this partial
  dBL:i = table:i(iCount, Ratios + 2)                  // derive dB value for this partial

  kRMS:k init 1
  if kRMS > 0.00001 then
  aMode:a = mode(Imp * ampdbfs(dBL), CPSL, iQL * Sus)  // create mode filter
  kRMS = rms(aMode)
  else
  aMode = 0
  endif

  if iCount < ftlen(Ratios) then                       // if more partials are needed...
  Mix:a = ModePartial(Imp, CPS, Sus, Ratios, iCount + 1) // conditionally call UDO again
  endif
  xout aMode + Mix                                     // mix subsequent partials with partials form this recursion and send back to caller instrument
endop

instr 1
  CPS:i = cpsmidinn(p4)                                // read in MIDI note pitch in cycles per second
  Vel:i = 1 * (p5 / 127)                               // read in MIDI velocity
  Note:i = p4

  BSus:k init 0                                        // Bars: Sustain, -4 to 4
  BRel:k init 0                                        // Bars: Release, -8 to 0
  BLev:k init 1                                        // Bars: Level, 0 to 2

  // impulse sound
  MHard:k init 0.75                                    // Mallet: Hardness, 0 to 1
  MDamp:i = 0                                          // Mallet: Hold damping, 0 to 1
  Env:k = expon:k(1, 0.001, 0.001)                     // a quickly decaying amplitude envelope for the impulse sound
  Imp:a = rand:a(Env)                                  // create some noise
  Imp = buthp(Imp, CPS)                                // remove some low frequencies
  Imp = butlp(Imp, cpsoct(6 + 8 * MHard * Vel^3))      // remove high frequencies according to the note velocity

  // holding a strike will cause a damped hit
  if MDamp > 0 then
  kQ:k = expon:k(1, 1.02 - MDamp, 0.01)
  else
  kQ = 1
  endif

  if release:k() == 1 then
  kQ = 1
  iRel:i = limit:i(10 * 1567.982 / CPS, 1, 30)
  aRel:a = linsegr:a(1, iRel, 0)
  else
  aRel = 1
  endif

  if release:k() == 1 then
  kQ *= octave(BRel)
  endif

  PortTime:k = linseg:k(0, 0.001, 0.02)
  kQ = portk(kQ, PortTime)

  // call mode partials... (a recursive UDO)
  Mix:a = ModePartial(Imp, CPS, kQ * octave(BSus), gGlockenspielRatios)
  Mix *= aRel
  Mix *= 0.3 * BLev

  outs Mix * 2.2, Mix * 2.2
endin
</CsInstruments>
<CsScore>
// causes Csound to run for about 7000 years...

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
