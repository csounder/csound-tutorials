<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-scanned-hammer-places-modern.csd: Where the Hammer Hits
// Richard Boulanger. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  amp:i = 0.13
  pch:i = cpsmidinn(p4)
  tablesize:i = 128

  // ?is this position - moving or is it the initial displacement - shape/topology?
  // ?is scantable static or evolvoing based on ftables?

  mass:i = ftgen(2, 0, tablesize, -7, 1, tablesize * 0.4, 0.93, tablesize * 0.1, 1, tablesize * 0.4, 0.82) // masses
  stiff:i = ftgen(3, 0, tablesize, -7, 1, tablesize * 0.3, 0.01, tablesize * 0.2, 1, tablesize * 0.5, 0.04) // stiff
  damp:i = ftgen(4, 0, tablesize, -7, 1, tablesize * 0.2, 0.11, tablesize * 0.3, 1, tablesize * 0.5, 0.62) // damping
  velo:i = ftgen(5, 0, tablesize, -7, 1, tablesize * 0.1, 0.21, tablesize * 0.4, 1, tablesize * 0.5, 0.04) // velocity

  nitial11:i = ftgen(11, 0, tablesize, -7, 0, tablesize * 0.1, 1, tablesize * 0.3, 0, tablesize * 0.4, 1, tablesize * 0.2, 0) // position
  nitial12:i = ftgen(12, 0, tablesize, -7, 0, tablesize * 0.7, 1, tablesize * 0.2, 0, tablesize * 0.1, 1)
  nitial13:i = ftgen(13, 0, tablesize, -7, 0, tablesize * 0.5, 1, tablesize * 0.5, 0)
  nitial14:i = ftgen(14, 0, tablesize, -7, 0, tablesize * 0.3, 0, tablesize * 0.2, 1, tablesize * 0.2, 0, tablesize * 0.3, 0)
  nitial15:i = ftgen(15, 0, tablesize, -7, 0, tablesize * 0.2, 1, tablesize * 0.7, 0, tablesize * 0.1, 1)
  nitial16:i = ftgen(16, 0, tablesize, -7, 0, tablesize * 0.6, 0, tablesize * 0.2, 1, tablesize * 0.1, 0, tablesize * 0.1, 1)
  nitial17:i = ftgen(17, 0, tablesize, -7, 1, tablesize * 0.1, 0, tablesize * 0.5, 1, tablesize * 0.4, 0)
  nitial18:i = ftgen(18, 0, tablesize, -7, 1, tablesize * 0.7, 0, tablesize * 0.3, 1)

  scanhammer p5, 11, tablesize * 0.56, 1                  // copy into scantable
  scanhammer p5, 11, tablesize * 0.36, 1                  // ... check out the timbre changes with different positions
  scanhammer p5, 11, tablesize * 0.16, 1

  sig:a = scantable(amp, pch, 11, 2, 3, 4, 5)
  sig = dcblock2(sig)
  env:k = adsr:k(0.13, 0.1, 0.8, 0.33)
  outall (sig * env) * 3.1

endin
</CsInstruments>
<CsScore>
//         note  position
i 1 0 .9 48 11
i 1 + .  47 12
i 1 + .  48 13
i 1 + .  45 14
i 1 + .  48 15
i 1 + .  47 16
i 1 + .  48 17
i 1 + .  36 18
s

s
i 1 0 3 36 11
i 1 + . 38 12
i 1 + . 36 13
i 1 + . 40 14
i 1 + . 36 15
i 1 + . 41 16
i 1 + . 38 17
i 1 + . 43 18
s

s
i 1 0 12 36 15
i 1 2 10 52 16
i 1 5 8  57 17
i 1 8 6  59 18
</CsScore>
</CsoundSynthesizer>
