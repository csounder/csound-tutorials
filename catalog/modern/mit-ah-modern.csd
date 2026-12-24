<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-ah-modern.csd: A Singing Ah
// Kopyc. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 10, 1)
Tab2@global:i = ftgen(2, 0, 17, 7, 0, 17, 1)

// a singing voice instrument

gmaxamp@global:i = 1.98

// AH

instr 1

  ristim:i = 0.2                  // envlelope rise time in secs.
  dectim:i = 1.5                  // envelope decay time in secs.
  vibst:i = 0.4                   // seconds of wait before vibrato starts in
  vibpnt:i = 2                    // percent vibrato (of fundamental freq.)

  steady:i = p3 - ristim - dectim // seconds of envelope pseudo-steady state
  vibris:i = p3 - vibst - dectim  // seconds for total vibrato rise

  amp:k = envlpx:k(p4, ristim, p3, dectim, 2, 1.1, 0.0001)

  ie0:i = 0.0001
  vibamt:k = expseg:k(ie0, vibst, ie0, vibris / 3, 1, vibris * 2 / 3 + dectim, 0.5)
  vib:k = oscili:k(vibamt, 4 + (vibamt * 2), 1)

  kf0:k = p5 + (vib * vibpnt / 100 * p5)
  nharm:k = sr / 2 / kf0          // number of harmonics for driving F0

  buz:a = buzz(amp, kf0, nharm, 1)
  voc:a = tone(buz, kf0 * 1.5)    // rolloff filter 12db/octave

  bandw:k = 200 + (amp * 200)     // open up bandwidth along with amp

  form1:a = reson(voc, 609, bandw, 1)
  form2:a = reson(voc, 1000, 300, 1)
  form3:a = reson(voc, 2450, 300, 1)
  form4:a = reson(voc, 2700, 250, 1)
  form5:a = reson(voc, 3240, 250, 1)

  afout:a = form1 + (form2 / 2) + (form3 / 4) + (form4 / 3.5) + (form5 / 16)
  fil:a = afout / 5               // five filters, so average
  bal:a = balance(fil, buz)       // then balance with original drive

  revb:a = reverb(bal, 0.5)
  rev:a = revb / 2.3

  aout:a = (bal + rev) / 2 * gmaxamp
  outs aout, aout
endin

// OO

instr 2

  ristim:i = 0.2                  // envlelope rise time in secs.
  dectim:i = 0.7                  // envelope decay time in secs.
  vibst:i = 0.4                   // seconds of wait before vibrato starts in
  vibpnt:i = 3                    // percent vibrato (of fundamental freq.)

  steady:i = p3 - ristim - dectim // seconds of envelope pseudo-steady state
  vibris:i = p3 - vibst - dectim  // seconds for total vibrato rise

  amp:k = envlpx:k(p4, ristim, p3, dectim, 2, 1.1, 0.0001)

  vibamt:k = linseg:k(0, vibst, 0, vibris / 3, 0.7, vibris * 2 / 3, 1, dectim, 0)
  vib:k = oscili:k(vibamt, 5, 1)

  kf0:k = p5 + (vib * vibpnt / 100 * p5)
  nharm:k = sr / 2 / kf0          // number of harmonics for driving F0

  imp:a = buzz(1, kf0, nharm, 1)
  roll:a = tone(imp, kf0 * 1.5)   // rolloff filter 12db/octave
  voc:a = roll * amp

  bandw:k = 100 + (vibamt * 100)  // open up bandwidth along with vibrato

  form1:a = reson(voc, 360, bandw, 1)
  form2:a = reson(voc, 750, 100, 1)
  form3:a = reson(voc, 2400, 200, 1)
  form4:a = reson(voc, 2675, 250, 1)
  form5:a = reson(voc, 2950, 250, 1)

  afout:a = form1 + (form2 / 4) + (form3 / 28) + (form4 / 25) + (form5 / 60)
  fil:a = afout / 5               // five filters, so average
  sig:a = balance(fil, voc)       // then balance with original drive

  revb:a = reverb(sig, 1)
  rev:a = revb / 2.3

  aout:a = (sig + rev) / 2 * gmaxamp
  outs aout, aout
endin
</CsInstruments>
<CsScore>
i 1 0 8 1 200
i 1 3 5 1 400

// i1  2    6    1    800
// i2  3    3    1    600
// i2  6    5    1    300
e
</CsScore>
</CsoundSynthesizer>
