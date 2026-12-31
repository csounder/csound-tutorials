<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-piano-forte-db-modern.csd: A Fader that Feels Right
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode ampdbN(kdb:k):k

  amp:k = (kdb <= 0 ? 0 : ampdbfs(90.3 * (kdb - 1)))
  xout amp

endop

instr 2

  kdb:k = linen:k(1, p3 * 0.5, p3, p3 * 0.5)
  amp:k = ampdbN(kdb)
  sig:a = rand:a(amp * 0dbfs)
  outall (sig * 0.86)*0.359

endin
</CsInstruments>
<CsScore>
i 2 0 10
</CsScore>
</CsoundSynthesizer>
