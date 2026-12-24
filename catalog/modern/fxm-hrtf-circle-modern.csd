<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-hrtf-circle-modern.csd: Drums around Your Head
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// hrtfer.orc
// Initialize the global variables.

instr 1
  kaz:k = linseg:k(0, p3, -360)  // move the sound in circle
  kel:k = linseg:k(-40, p3, 45)  // around the listener, changing
  // elevation as its turning
  src:a = diskin2:a("dl_break8.aif", 1, 0, 1)
  src = src * 32768
  left:a, right:a hrtfer src, kaz, kel, "HRTFcompact"
  leftscale:a = left * 200
  rightscale:a = right * 200

  outs leftscale / 63015, rightscale / 63015
endin

// hrtfer.orc
</CsInstruments>
<CsScore>
i 1 0 24
e
</CsScore>
</CsoundSynthesizer>
