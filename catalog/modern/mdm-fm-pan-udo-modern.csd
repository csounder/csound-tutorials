<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-fm-pan-udo-modern.csd: FM and a Pan of Your Own
// Unknown author. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 7, -1, 1024, 1)

opcode pan_sqrt(sig:a, panl:k):(a, a)

  panr:k = sqrt(1 - panl) // Use square root of 1-kpan for the right side
  panl = sqrt(panl)  // Take the square root for the left side
  xout sig * panl, sig * panr
endop

instr 222

  cps:i = cpsmidinn(p4)
  iamp:i = 20000 * p5 / 127

  kamp:k = 0.787402  // controller 1, 0 to 1
  kamp = port(kamp, 0.1)
  car:k = 0.5        // controller 2, .5 to 4
  car = port(car, 0.01)
  mod:k = 0.5        // controller 3, .5 to 4
  mod = port(mod, 0.01)
  indx:k = 20        // controller 4, 1 to 20
  indx = port(indx, 0.8)
  kpan:k = 0.503937  // controller 5, 0 to 1
  kpan = port(kpan, 0.01)

  sig:a = foscil(kamp * iamp, cps, car, 1 + (mod), indx, 1)
  a1:a, a2:a pan_sqrt sig, kpan
  mgate:k = madsr:k(0.01, 0.01, 0.8, 0.2)
  outs (a1 * mgate) / 32768, (a2 * mgate) / 32768

endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 222 0   0.66 48 100
i 222 0.6 0.66 55 80
i 222 1.2 0.66 60 90
i 222 1.8 0.66 63 85
i 222 2.4 0.66 67 95
i 222 3   0.66 72 110
i 222 3.6 0.66 70 90
i 222 4.2 1.32 67 80
i 222 5.4 3    48 85
i 222 5.4 3    60 85
i 222 5.4 3    63 85
i 222 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
