<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-mid-side-modern.csd: Middle and Side
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode stereoMS(left:a, right:a):(a, a)

  fac:i = 0.5 * sqrt(2)
  out1:a = fac * (left + right)
  out2:a = fac * (left - right)

  xout out1, out2

endop

instr 1

  // ainl, ainr ins   ; input signal
  inl:a, inr:a soundin "hamlet-stereo.aif"
  mid:a, side:a stereoMS inl, inr           // convert to ms
  outl:a, outr:a stereoMS mid, side * 0.25  // and back to l/r but with reduced side
  outs outl, outr

endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
