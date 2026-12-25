<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-growing-noise-modern.csd: Noise Opens Up
// Joe Ciarcia. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  anoise:a = rand:a(0.0305)
  sweep:k = expon:k(20, p3, 7000)
  filt:a = reson(anoise, 20, sweep, 2)
  pole:a = reson(filt, 20, sweep, 2)
  outall pole
endin
</CsInstruments>
<CsScore>
// lpf.sco

i 1 0 1
e
</CsScore>
</CsoundSynthesizer>
