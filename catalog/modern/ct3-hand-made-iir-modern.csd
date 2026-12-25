<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-hand-made-iir-modern.csd: A Resonant Filter in Two Lines
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  setksmps 1
  ia:i = 1.02
  iw:i = (2000 / (sr / 2)) * (3.14159)
  input:a = rand:a(0.0305)
  prev1:a init 0
  prev2:a init 0
  // y[n] = x[n]+b1*y[n-1]+b2*y[n-2]
  output:a = input + ((2 / ia) * cos(iw)) * prev1 - ((1 / ia)^2) * prev2
  prev2 = prev1
  prev1 = output
  outall output
endin
</CsInstruments>
<CsScore>
i 1 0 5
e
</CsScore>
</CsoundSynthesizer>
