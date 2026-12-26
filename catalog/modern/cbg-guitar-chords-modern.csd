<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-guitar-chords-modern.csd: Guitar Chords, Six or Twelve Strings
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr set by host

// A small amount of fixed random detuning improves the 12 string guitar sound
DetuneRange:i = 0.025
gdetune@global:i = ftgen(0, 0, 8, -21, 6, DetuneRange)  // table of detuning values for each string in a 12 string guitar configuration

instr 2                                                 // string pluck
  damp:k init 0.17                                      // Damp, 0.01 to 0.99
  plk:i = 0.02                                          // Position, 0.0001 to 0.5
  amp:i = random:i(0.1, 0.2)

  GuitarType:i = 1                                      // Guitar type, 1 to 2: 6 String | 12 String
  if (GuitarType == 2) then                             // if 12 string guitar...
  mvt1:k = jspline:k(0.15, 0.2, 0.4)                    // a bit of random pick-up movement animates the tone of the guitar
  mvt2:k = jspline:k(0.15, 0.2, 0.4)
  dtn:i = table:i(p5, gdetune)                          // detuning value. used in 12 string guitar only.
  if p5 < 5 then                                        // strings 1 - 4 are in octaves in a 12-string guitar
  a1:a = wgpluck2(plk, amp / 2, p4, 0.2 + mvt1, damp)
  a2:a = wgpluck2(plk, amp / 2, p4 * (2 + dtn), 0.2 + mvt2, damp)
  else                                                  // strings 5 & 6 are in unison in a 12-string guitar
  a1 = wgpluck2(plk, amp / 2, p4, 0.2 + mvt1, damp)
  a2 = wgpluck2(plk, amp / 2, p4 * (1 + dtn), 0.2 + rnd(0.5) + mvt2, damp)
  endif
  a2 = delay(a2, 0.01 + rnd(0.01))                      // slight delay to second string
  sig:a = a1 + a2
  else                                                  // otherwise 6 string
  mvt:k = jspline:k(0.15, 0.2, 0.4)
  sig = wgpluck2(plk, amp, p4, 0.2 + mvt, damp)
  endif

  env:a = linsegr:a(0, 0.0008, 1, p3 - 0.1008, 0, 0.05, 0) // amplitude envelope. Attack removes excessive 'click'. Decays to nothing across note duration (p3). Short release stage prevents click if a note is interrupted.

  // filtering to improve the sound
  af1:a = resonz(sig, 200, 200)
  af2:a = resonz(sig, 550, 550)
  af3:a = resonz(sig, 2100, 2100)
  sig = sum:a(af1, af2 * 5, af3)
  sig = sig / 200

  sig = sig * env
  outs sig * 4.2, sig * 4.2
endin
</CsInstruments>
<CsScore>
// strummed chords, the sixth string first: p4 = frequency, p5 = string
// G
i 2.6 0.00 3 98.00  6
i 2.5 0.05 3 123.47 5
i 2.4 0.10 3 146.83 4
i 2.3 0.15 3 196.00 3
i 2.2 0.20 3 246.94 2
i 2.1 0.25 3 392.00 1
// D
i 2.4 2.50 3 146.83 4
i 2.3 2.55 3 220.00 3
i 2.2 2.60 3 293.66 2
i 2.1 2.65 3 369.99 1
// Em
i 2.6 4.80 3 82.41  6
i 2.5 4.85 3 123.47 5
i 2.4 4.90 3 164.81 4
i 2.3 4.95 3 196.00 3
i 2.2 5.00 3 246.94 2
i 2.1 5.05 3 329.63 1
// C
i 2.5 7.25 3 130.81 5
i 2.4 7.30 3 164.81 4
i 2.3 7.35 3 196.00 3
i 2.2 7.40 3 261.63 2
i 2.1 7.45 3 329.63 1
// G
i 2.6 9.60 3 98.00  6
i 2.5 9.65 3 123.47 5
i 2.4 9.70 3 146.83 4
i 2.3 9.75 3 196.00 3
i 2.2 9.80 3 246.94 2
i 2.1 9.85 3 392.00 1
// D
i 2.4 12.10 3 146.83 4
i 2.3 12.15 3 220.00 3
i 2.2 12.20 3 293.66 2
i 2.1 12.25 3 369.99 1
// Am
i 2.5 14.45 3 110.00 5
i 2.4 14.50 3 164.81 4
i 2.3 14.55 3 220.00 3
i 2.2 14.60 3 261.63 2
i 2.1 14.65 3 329.63 1
// C
i 2.5 16.85 3 130.81 5
i 2.4 16.90 3 164.81 4
i 2.3 16.95 3 196.00 3
i 2.2 17.00 3 261.63 2
i 2.1 17.05 3 329.63 1
// G
i 2.6 19.20 7 98.00  6
i 2.5 19.25 7 123.47 5
i 2.4 19.30 7 146.83 4
i 2.3 19.35 7 196.00 3
i 2.2 19.40 7 246.94 2
i 2.1 19.45 7 392.00 1
e
</CsScore>
</CsoundSynthesizer>
