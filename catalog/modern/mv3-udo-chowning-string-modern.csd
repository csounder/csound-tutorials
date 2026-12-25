<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-udo-chowning-string-modern.csd: Chowning's String as an Opcode
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1, 1)

opcode CHOWString(amp:k, note:k, func:i):a

  iveloc:i = 1 * p5 / 127

  gate:k = linenr:k(1, 0, 0.2, 0.01)
  ifc:i = cpspch(5.00)
  fm1:i = ifc
  fm2:i = ifc * 3
  fm3:i = ifc * 4
  ndx1:i = 7.5 / log(ifc)               // range from ca 2 to 1
  ndx2:i = 15 / sqrt(ifc)               // range from ca 2.6 to .5
  ndx3:i = 1.25 / sqrt(ifc)             // range from ca .2 to .038
  vib:k init 0
  timout 0, 0.75, transient

  vbctl:k = linen:k(1, 0.5, 2 - 0.75, 0.1)
  krnd:k = randi:k(0.0075, 15)          // random deviation in vib width
  vib = poscil:k(vbctl * 0.03 + krnd, 5.5 * vbctl, func)

transient:
  timout 0.2, 2, resume

  trans:k = linseg:k(1, 0.2, 0, 1, 0)   // transient envelope
  anoise:a = randi:a(trans, 0.2 * ifc)  // noise...
  ttack:a = poscil:a(anoise, note, func)

resume:

  mod1:a = poscil:a(fm1 * (ndx1 + trans), note, func)
  mod2:a = poscil:a(fm2 * (ndx2 + trans), note * 3, func)
  mod3:a = poscil:a(fm3 * (ndx3 + trans), note * 4, func)
  sig:a = poscil:a(amp, (mod1 + mod2 + mod3) * (1 + vib), func)
  sig = linen:a(sig + ttack, 0.2, 2, 0.2)

  xout sig * gate
endop

instr 1

  iampmidi:i = 10000 * p5 / 127
  freq:i = cpsmidinn(p4)

  a1:a = CHOWString(iampmidi, freq, 1)

  outs a1 / 148945, a1 / 148945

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
