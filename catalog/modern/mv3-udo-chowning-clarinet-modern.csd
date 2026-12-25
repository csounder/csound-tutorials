<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-udo-chowning-clarinet-modern.csd: Chowning's Clarinet as an Opcode
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode CHOWNClar(amp:k, note:k):a
  gtemp1@global:i = ftgen(0, 0, 8192, -12, 8)
  gtemp2@global:i = ftgen(0, 0, 8192, 9, 1, 1, 0)
  gtemp3@global:i = ftgen(0, 0, 8192, 9, 1, 1, 90)

  // inote          cpsmidib
  // iveloc         ampmidi 1
  gate:k = linenr:k(amp, 0, 1, 0.01)
  env:k = linseg:k(0, 0.1, 1, 2 - 0.3, 1, 0.2, 0)
  ramp:k = linseg:k(0, 2 / 2, 4, 2 / 2, 0)
  k1:k = ramp * (0.8 - 1 / 0.8) / 2
  k2a:k = ramp * (0.8 + 1 / 0.8) / 2
  k2b:k = 200 * k2a
  k3a:k = table:k(k1 * 2, gtemp1, 0, 0, 0)
  k3b:k = k3a * (-1 / 2)
  a1:a = poscil:a(k2b, note * 2, gtemp3)
  a2:a = poscil:a(k1, note * 2, gtemp3)
  a3:a = env * exp(a2 + k3b)
  sig:a = poscil:a(a3, note + a1, gtemp2)
  xout sig * gate
endop

instr 1
  amp:i = 3000 * p5 / 127
  freq:i = cpsmidinn(p4)
  kadsr:k = madsr:k(1, 0.2, 1, 0.8)
  a1:a = CHOWNClar(amp * kadsr, freq)
  outs a1 / 32768, a1 / 32768
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
