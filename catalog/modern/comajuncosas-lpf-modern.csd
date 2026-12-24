<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// comajuncosas-lpf-modern.csd: String with a Low-Pass Loop
// Josep M. Comajuncosas. From The Csound Catalog: Comajuncosas Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 10, 1)

zakinit 2, 2

instr 1
  dur:i = 1 / 150
  timout 0, dur, noise
  turnoff
noise:
  amp:k = linen:k(1, dur / 5, dur, dur / 5)
  anoise:a = rand:a(amp)
  // anoise   oscili    kamp,150,1; see how a PNF corrupts
  // an innocent sine wave ;-)

  zaw anoise, 0
endin

instr 2            // lowpass loop filter
  // coded by josep m comajuncosas /feb´98
  att1:i = 0.998   // attenuation
  fco1:i = -0.058  // freq dependent decay

  back:a init 0

  anoise:a = zar(0)
  input1:a = anoise + back
  out1:a = delay(input1, 1 / 150)
  lpf:a = filter2:a(out1 * att1, 1, 1, 1 + fco1, fco1)

  input2:a = lpf
  back = delay(input2, 1 / 150)

  outall out1 * 0.854
  zacl 0, 2
endin
</CsInstruments>
<CsScore>
i 1 0 1
i 2 0 5.5
s
i 1 0 1
i 2 0 5.5
s
i 1 0 1
i 2 0 5.5
s
i 1 0 1
i 2 0 5.5
s
i 1 0 1
i 2 0 5.5
s
i 1 0 1
i 2 0 5.5
s
e
</CsScore>
</CsoundSynthesizer>
