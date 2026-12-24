<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// comajuncosas-apf-modern.csd: String with an All-Pass Loop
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
  // anoise oscili kamp,150,1; see how a pnf corrupts
  // an innocent sine wave ;-)

  zaw anoise, 0
endin

instr 2            // allpass dispersive filter
  // coded by josep m comajuncosas /feb´98
  att1:i = 0.998   // attenuation
  fco1:i = -0.058  // freq dependent decay
  stiff:i = p4

  back:a init 0

  anoise:a = zar(0)
  input1:a = anoise + back
  out1:a = delay(input1, 1 / 150)
  lpf:a = filter2:a(out1 * att1, 1, 1, 1 + fco1, fco1)
  lpf2:a = biquad(lpf, stiff, 1, 0, 1, stiff, 0)

  input2:a = lpf2
  back = delay(input2, 1 / 150)

  outall out1 * 0.305
  zacl 0, 2
endin
</CsInstruments>
<CsScore>
i 1 0 1
i 2 0 5.5 -.3
s
i 1 0 1
i 2 0 5.5 .32
s
i 1 0 1
i 2 0 5.5 -.55
s
i 1 0 1
i 2 0 5.5 -.35
s
i 1 0 1
i 2 0 5.5 .15
s
i 1 0 1
i 2 0 5.5 .05
s
e
</CsScore>
</CsoundSynthesizer>
