<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-again-again-modern.csd: Again and Again
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1, .5, .25)

gCount@global:i = 0
gLeft@global:a init 0
gRight@global:a init 0

instr again
  Dur:i = random:i(1, 3)
  p3 = Dur
  gCount = gCount + 1
  Time:k = times:k()
  Last:k = release()                          // returns 1 in the last k-cycle of this instance
  if Last == 1 && Time < 38 then
  event "i", "again", 0, 1
  endif

  amp:i = active:i(1)                         // scale amplitudes
  notes:k = randh:k(12, 0.1, 2)               // frequencies
  notes = abs(int(notes)) * 0.01              // scale random values between .01 and .11
  oct:k = randh:k(3, 0.1, 2)
  notes = notes + int(oct)
  Env:a = expseg:a(0.01, 0.01, 1 / amp, p3, 0.01) // output envelope
  a1:a = oscili:a(Env, cpspch(7 + notes), 1)  // output signal generator using cpspch
  apan:a = jspline:a(1, 1, 2)                 // panning
  outs a1 * abs(apan) * 0.5, a1 * (1 - abs(apan)) * 0.5 // putput signal

  gLeft = a1 * abs(apan) * 0.5                // patch signal to gaLeft
  gRight = a1 * (1 - abs(apan)) * 0.5         // patch signal to gaRight
endin

instr fx_processor                            // processes the signal from the above instrument
  aL:a = comb(gLeft, 4, 0.35)                 // add feedback delay to left channel
  aR:a = comb(gRight, 4, 0.17)                // add feedback delay to right channel
  outs aL, aR                                 // output left and right
endin
</CsInstruments>
<CsScore>
i "again" 0 1

i "fx_processor" 0 45
</CsScore>
</CsoundSynthesizer>
