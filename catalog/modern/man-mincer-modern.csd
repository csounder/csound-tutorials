<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-mincer-modern.csd: Any Moment, Any Pitch
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 0, 1, "fox.wav", 0, 0, 0)

instr 1

  dur:i = p3
  lock:i = p4
  ipitch:i = 1
  timescale:i = 0.5
  amp:i = 0.8

  time:a = line:a(0, dur, dur * timescale)
  sig:a = mincer:a(time, amp, ipitch, 1, lock)
  outs sig, sig

endin
</CsInstruments>
<CsScore>
i 1 0 5 0  // not locked
i 1 6 5 1  // locked

e
</CsScore>
</CsoundSynthesizer>
