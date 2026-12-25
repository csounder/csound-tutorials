<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-udo-chowning-vibraphone-modern.csd: Chowning's Three Modulators
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab2@global:i = ftgen(2, 0, 4096, 10, 1, 2, 3, 1, 1)

opcode CHOWVibr(amp:k, ifc:k, func:i):a
  gtemp100@global:i = ftgen(0, 0, 128, 7, 0, 128, 1)
  ifm1:k = ifc
  ifm2:k = ifc * 3
  ifm3:k = ifc * 4
  indx1:k = 7.5 / log(ifc)                // range from ca 2 to 1
  indx2:k = 15 / sqrt(ifc)                // range from ca 2.6 to .5
  indx3:k = 1.25 / sqrt(ifc)              // range from ca .2 to .038
  vib:k init 0

  timout 0, 0.75, transient               // delays vibrato for p8 seconds
  vbctl:k = linen:k(1, 0.5, 10, 0.1)      // vibrato control envelope
  krnd:k = randi:k(0.0075, 15)            // random deviation in vib width
  vib = oscili:k(vbctl * 0.03 + krnd, 5.5 * vbctl, func) // vibrato generator

transient:
  timout 0.2, 10, resume                  // execute for .2 secs only
  trans:k = linseg:k(1, 0.2, 0, 1, 0)     // transient envelope
  anoise:a = randi:a(trans, 0.2 * ifc)    // noise...
  ttack:a = poscil:a(anoise, 2000, func)  // ...centered around 2khz

resume:
  mod1:a = oscili:a(ifm1 * (indx1 + trans), ifm1, func)
  mod2:a = oscili:a(ifm2 * (indx2 + trans), ifm2, func)
  mod3:a = oscili:a(ifm3 * (indx3 + trans), ifm3, func)
  sig:a = oscili:a(amp, (ifc + mod1 + mod2 + mod3) * (1 + vib), func)
  sig = linen:a(sig + ttack, 0.26, 10, 0.2)
  imax:i = 1 * p5 / 127
  gate:k = linenr:k(imax, 0, 1, 0.01)
  aout:a = sig * gate

  xout aout
endop

instr 1

  iampmidi:i = 10000 * p5 / 127
  freq:i = cpsmidinn(p4)

  a1:a = CHOWVibr(iampmidi, freq, 1)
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
