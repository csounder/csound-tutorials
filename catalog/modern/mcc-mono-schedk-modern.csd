<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-mono-schedk-modern.csd: A Monosynth with schedkwhen
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 131072, 10, 1)  // A SINE WAVE - USED BY BOTH THE VIBRATO AND THE vco

// initialise global variables
gcps@global:k init 0
gNumInstr1@global:k init 0
gvib@global:k init 0
instr 1999                        // the end
  event_i "e", 0, 30
endin

instr 1
  cps:i = cpsmidinn(p4)           // read values for frequency from a MIDI keyboard
  gcps = cps                      // create a k-rate global variable from MIDI freq. values

  // create a vibrato function - this envelope will be triggered with each new new that is pressed whether legato or not
  vibamp:i = 0.1
  vibdelayTim:i = 0.3
  vibRiseTim:i = 1
  vibenv:k = expseg:k(0.001, (vibdelayTim), 0.001, (vibRiseTim), vibamp, (1), vibamp)
  vibfreq:k = 6
  vibwave:i = 1
  vib:k = oscil:k(vibenv, vibfreq, vibwave)
  gvib = vib + 1

  // instr 2 is instructed to play a very long note - only one note at a time is allowed
  // ktrigger, kmintim, kmaxnum, kinsnum, kwhen, kdur
  schedkwhen 1, 0, 1, 2, 0, 3600
endin

instr 2

  porttime_gui:k init 0.061       // Portamento time, 0 to 1

  releaseflag:k = release()
  gNumInstr1 = active:k(1)        // sense the number of notes are being played by instr 1
  if gNumInstr1 != 0 || releaseflag == 1 kgoto KEEP_PLAYING // if instr 1 is playing at least one note then instr 2 mustn't turn itself off
  // i.e. skip the next line...
  turnoff                         // instr 2 turns itself off
KEEP_PLAYING:                     // skip to here if instr 1 is still playing

  // create portamento on pitch parameter
  porttime:k = linseg:k(0, 0.01, 1, 1, 1)
  porttime = porttime * porttime_gui
  cps:k = portk(gcps, porttime)

  // CREATE AN OSILLATOR USING THE vco OPCODE
  wave:i = 1
  kpw:k = 0.5
  ifn:i = 1
  maxd:i = 1
  leak:i = 0
  nyx:i = 0.5
  sig:a = vco(0.3, cps * gvib, wave, kpw, ifn, maxd, leak, nyx)

  // filter envelope - all levels are given in oct format
  FAttTim:i = 0.1                 // attack time
  FAttLev:i = 7                   // attack level
  FDecTim:i = 0.1                 // decay time
  FSusLev:i = 5                   // sustain level
  FRelTim:i = 0.01                // release time
  // create an envelope with a MIDI release segment to influence the filter cutoff
  FEnv:k = linsegr:k(0, FAttTim, FAttLev, FDecTim, FSusLev, FRelTim, 0)
  CFOct:k = 6                     // base level of the filter (before the envelope is added)
  CFcps:k = cpsoct(CFOct + FEnv)  // final filter cutoff value (in CPS) incorporating the filter envelope and the filter base level
  res:k = 0.5                     // resosnance
  iscale:i = 1
  // create a filtered version of the oscillator signal
  Filt:a = moogvcf(sig, CFcps, res, iscale)
  // send filtered signal to output
  env:a = linsegr:a(0, 0.001, 1, 0.01, 0) // anti click envelope
  outs (Filt * env) * 3.3, (Filt * env) * 3.3
endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds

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
