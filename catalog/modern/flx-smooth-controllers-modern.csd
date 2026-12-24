<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-smooth-controllers-modern.csd: Smoothing the Steps of a Controller
// Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSine@global:i = ftgen(0, 0, 2^12, 10, 1)

instr 1
  Cps:i = cpsmidinn(p4)                  // read in midi pitch in cycles-per-second
  Amp:i = 1 * p5 / 127                   // read in note velocity - re-range 0 to 1
  kVol:k init 1                          // controller 1, 0 to 1
  PortTime:k = linseg:k(0, 0.001, 0.01)  // create a value that quickly ramps up to .01
  kVol = portk(kVol, PortTime)           // create a filtered version of kVol
  aVol:a = interp(kVol)                  // create an a-rate version of kVol
  Sig:a = poscil:a(Amp * aVol, Cps, gSine)
  outall Sig
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
