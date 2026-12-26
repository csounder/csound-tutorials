<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-bass-guitar-modern.csd: Bass Guitar from First Principles
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr set by host

gNoteTrig@global:k init 0
gactive@global:k init 0                  // Will contain number of active instances of instr 3 when legato mode is chosen. NB. notes in release stage will not be regarded as active.

opcode PluckedElectricString(iPlk:i, iFund:i, aFund:a, Pickup:a, Refl:k, cutoff:a, abw:a, Inharm:k, Vel:i):a
  setksmps 1
  aPlk:a = linseg:a(0, (1 / iFund) * iPlk, 1, (1 / iFund) * (1 - iPlk), 0)
  aPlk = butlp(aPlk, cpsoct((Vel * 7) + 6))
  Buf:a delayr 4
  Tap1:a = deltapi(Pickup / aFund)
  Tap2:a = deltapi(1 / aFund)
  // aTap2   tone     aTap2, (sr*0.5) * (1-kDamp)
  if Inharm == 1 then
  Tap2, aR2:a hilbert Tap2
  endif
  abw = limit:a(cutoff * abw, 0.001, 10000) // limit bandwidth values to prevent explosion
  Tap2 = butbp(Tap2, cutoff, abw)        // bandpass filter (nb. within delay buffer)

  delayw aPlk + (Tap2 * Refl)
  xout Tap2 - Tap1
endop

instr 1                                  // read in widgets - this instrument runs constantly during performance
  gfeedback@global:k init 0.999          // Sustain, 0.9 to 1
  gFiltRatio@global:k init 1             // Filter ratio, 0.5 to 32
  gkbw@global:k init 16                  // B width, 1 to 32
  gatt@global:k init 0.16                // Attack, 0 to 3
  glegato@global:k init 1                // Legato
  gLegSpeed@global:k init 0.05           // Legato speed, 0.01 to 1
  gVibDep@global:k init 0.25             // Vibrato depth, 0 to 1
  gVibRte@global:k init 3                // Vibrato rate, 0.5 to 20
  glevel@global:k init 0.7               // Level, 0 to 1
  gPickupPos@global:k = 0.1              // Pickup position, 0.01 to 0.99
  gInharm@global:k init 0                // Inharmonicity
endin

instr 2                                  // triggered via MIDI
  gNoteTrig init 1                       // at the beginning of a new note set note trigger flag to '1'
  cps:i = cpsmidinn(p4)                  // read in midi note pitch in cycles per second
  gvel@global:i = veloc(0, 1)            // read in midi note velocity

  gcps@global:k = cps                    // update a global krate variable for note pitch

  if i(glegato) == 0 then                // if we are *not* in legato mode...
  num:i = p4                             // read midi note number (0 - 127)
  event_i "i", p1 + 1 + (num * 0.001), 0, -1, cps // call sound producing instr
  rel:k = release()                      // release flag (1 when note is released, 0 otherwise)
  if rel == 1 then                       // when note is released...
  turnoff2 p1 + 1 + (num * 0.001), 4, 1  // turn off the called instrument
  endif                                  // end of conditional
  else                                   // otherwise... (i.e. legato mode)
  iactive:i = i(gactive)                 // number of active notes of instr 3 (notes in release are disregarded)
  if iactive == 0 then                   // ...if no notes are active
  event_i "i", p1 + 1, 0, -1, cps        // ...start a new held note
  endif
  endif
endin

instr 3
  porttime:k = linseg:k(0, 0.001, 1)     // portamento time function rises quickly from zero to a held value
  porttime = porttime * gLegSpeed        // scale portamento time function with value from GUI knob widget
  Plk:i = 0.1                            // Pluck position, 0.01 to 0.99

  if i(glegato) == 1 then                // if we are in legato mode...
  rel:k = release()                      // sense when note has been released
  gactive = 1 - rel                      // if note is in release, gkactive=0, otherwise =1
  kcps:k = portk(gcps, porttime)         // apply portamento smooth to changes in note pitch (this will only have an effect in 'legato' mode)
  acps:a = interp(kcps)                  // create a a-rate version of pitch (cycles per second)
  cutoff:k = limit:k(gcps * gFiltRatio, 20, 20000) // cutoff frequency of the bandpass filter will be relative to the pitch of the note. Limit it to prevent out of range values that would cause filter expolosion.
  kactive:k = active:k(p1 - 1)           // ...check number of active midi notes (previous instrument)
  if kactive == 0 then                   // if no midi notes are active...
  turnoff                                // ... turn this instrument off
  endif
  else                                   // otherwise... (polyphonic / non-legato mode)
  acps = p4                              // pitch equal to the original note pitch
  cutoff = limit:k(p4 * gFiltRatio, 20, 20000) // cutoff frequency of the bandpass filter will be relative to the pitch of the note. Limit it to prevent out of range values that would cause filter expolosion.
  endif

  // In legato mode modulations are reinitialised
  if gNoteTrig == 1 && glegato == 1 then
  reinit RESTART_ENVELOPE
  endif
RESTART_ENVELOPE:
  krise:k = linseg:k(0, 0.3, 0, 1.5, 1)  // build-up envelope - modulations do not begin immediately
  rireturn
  arise:a = interp(krise)                // interpolation prevents discontinuities (clicks) when oscili lfos are reinitialised
  vib:a = oscil:a(0.8 * arise * gVibDep, gVibRte) // vibrato
  acps = acps * semitone(vib)
  trm:a = oscil:a(0.8 * arise * gVibDep, gVibRte) // tremolo

  gPickupPos = portk(gPickupPos, porttime) // smooth changes made to pickup position slider

  res:a = PluckedElectricString(Plk, p4, acps, a(gPickupPos), gfeedback, a(cutoff), a(gkbw), gInharm, gvel)

  env:a = linsegr:a(0.7, 0.05, 0)        // amplitude envelope

  if i(gatt) > 0 then                    // if attack time is anything greater than zero call the lowpass filter envelope

  cfenv:a = expseg:a(p4 / (i(gatt) * 5), i(gatt), sr / 2, 1, sr / 2)
  res = tone(res, cfenv)
  endif

  res = res * env * (1 + trm) * glevel   // scale amplitude of audio signal with envelope, tremolo and level knob widget
  outs res * 3.3, res * 3.3
  gNoteTrig = 0                          // reset new-note trigger (in case it was '1')
endin
</CsInstruments>
<CsScore>
i 1 0 36  // instrument that reads in widget data
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.57 48 100
i 2 0.6 0.57 55 80
i 2 1.2 0.57 60 90
i 2 1.8 0.57 63 85
i 2 2.4 0.57 67 95
i 2 3   0.57 72 110
i 2 3.6 0.57 70 90
i 2 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
