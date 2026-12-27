<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bel-crossfade-switch-modern.csd: A Switch without a Click
// Rory Walsh. From The Csound Catalog: Dr.B's Bela Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab2@global:i = ftgen(2, 0, 2, 2, 0, 1)

// Fade IO opcode. Rory Walsh
// Syntax:
// kLeft, kRight fadeIO trigger, kdur, kamp
// trigger:       toggling between 0 and 1 will trigger the fading
// kdur:          duration of the fade in seconds
// kamp:          amp scaling factor (0-1)

opcode fadeIO(trig:k, Rise0:k, amp:k):(k, k)
  setksmps 1
  sig:k init 0
  Rise:k = Rise0
  if (trig == 1) then
  Rise = 1 / Rise            // set increment size
  sig = sig + (Rise / sr)    // rise
  sig = (sig > 1 ? 1 : sig)  // limit
  elseif (trig == 0) then
  Rise = 1 / Rise            // set increment size
  sig = sig - (Rise / sr)    // fall
  sig = (sig < 0 ? 0 : sig)  // limit
  endif
  xout sig * amp, (1 - sig) * amp
endop

instr 1
  // different signals
  sig1:a = oscil:a(0.4, 200, 1)
  sig2:a = oscil:a(0.4, 300, 1)

  // create simple trigger mech. Toggles between 0 and 1
  trig:k = oscil:k(1, 0.3, 2)
  trig = round(abs(trig))

  left:k, right:k fadeIO trig, 1, 1
  outs left * sig1, right * sig2

endin
</CsInstruments>
<CsScore>
i 1 0 16
</CsScore>
</CsoundSynthesizer>
