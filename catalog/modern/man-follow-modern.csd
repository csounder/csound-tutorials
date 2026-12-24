<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-follow-modern.csd: The Beat Moves a Tone
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 10, 1)

instr 1

  sig:a = soundin("beats.wav")
  outs sig * 0.85, sig * 0.85

endin

instr 2                 // envelope follower

  as:a = soundin("beats.wav")
  as = as * 0.7         // reduce volume a bit
  at:a = tone(as, 500)  // smooth estimated envelope
  af:a = follow(at, p4)
  asin:a = poscil3:a(0.5, 440, 1)
  // "beats.wav" provides amplitude for poscil
  sig:a = balance(asin, af)
  outs sig * 0.85, sig * 0.85

endin
</CsInstruments>
<CsScore>
// sine wave.

i 1 0 2
i 2 2 2 0.001  // follow quickly
i 2 5 3 0.2  // follow slowly
e
</CsScore>
</CsoundSynthesizer>
