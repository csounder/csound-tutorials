<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-chorus-opcode-modern.csd: A Chorus of Your Own Size
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode chorus, a, aio
  ain:a, depth:i, top:i xin

  del:i = 40
  half:i = (del / 2)

  klfo:k = lfo:k(half * 0.3, 1 / (rnd(10) + 10), 1)

  klfo = klfo + half

  aout:a = vdelay3(ain, klfo, del)

  if depth <= 1 goto end
  a1:a = chorus(ain, (depth - 1), 1)
  aout = aout + a1
end:

  if top != 0 goto output

  aout = aout + ain
  aout = balance(aout, ain)

output:

  xout aout
endop

instr 1  // untitled
  p3 = p3 + 0.3

  amp:i = ampdb(76)
  freq:i = cpspch(p4)

  env:k = adsr:k(0.2, 0.1, 0.95, 0.3)
  aout:a = vco2(1, freq)

  aout = chorus(aout, 8)
  aout = butterlp(aout, freq * 8)

  aout = aout * env

  aout = aout * amp

  outs aout / 32768, aout / 32768
endin
</CsInstruments>
<CsScore>
i 1 0 2 8.00

i 1 0 2 8.04

i 1 0 2 8.07

e
</CsScore>
</CsoundSynthesizer>
