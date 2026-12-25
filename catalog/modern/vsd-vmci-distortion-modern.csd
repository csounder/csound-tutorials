<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// vsd-vmci-distortion-modern.csd: VMCI: Distortion with Moving Tables
// Gabriel Maldonado. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Modern (Csound 7) style.
// From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab870@global:i = ftgen(870, 0, 4097, 9, .5, 1, 90)  // sigmoid
Tab871@global:i = ftgen(871, 0, 4097, 8, 8, 2032, 1, 32, -1, 2032, -8)  // cubic spline 1
Tab872@global:i = ftgen(872, 0, 4097, 8, 0.3, 1024, 1, 2048, -1, 1024, -0.3)  // cubic sline 2
Tab873@global:i = ftgen(873, 0, 4097, 8, 0, 256, 1, 3584, -1, 256, 0)  // cubic spline 3
Tab874@global:i = ftgen(874, 0, 4097, 8, -1, 512, 1, 512, -1, 2048, -1, 512, 1, 512, -1)
Tab875@global:i = ftgen(875, 0, 4097, 8, -1, 512, 1, 512, -1, 2048, 1, 512, -1, 512, 1)
Tab876@global:i = ftgen(876, 0, 4097, 8, -1, 512, 6, 512, -4, 2048, 1, 512, -1, 512, 1)
Tab879@global:i = ftgen(879, 0, 1024, 19, 1, 1, 0, 1)

gdist@global:k init 1.2
gcut@global:k init 90
gres@global:k init 6
gswamp@global:k init 1.5
gswfr@global:k init 0.3
gfam@global:k init 12
gffr@global:k init 0.2
gtab@global:k init 871

ga1@global:a init 0

instr 30           // the sliders of VMCI Plus
  dist:k init 1.2  // Distortion, 0.1 to 5
  cut:k init 90    // Filter cutoff (key number), 30 to 120
  res:k init 6     // Resonance, 1 to 30
  swamp:k init 1.5 // Amount of the distortion sweep, 0 to 8
  swfr:k init 0.3  // Speed of the distortion sweep (Hz), 0.1 to 10
  fam:k init 12    // Amount of the filter sweep (semitones), 0 to 36
  ffr:k init 0.2   // Speed of the filter sweep (Hz), 0.03 to 20
  ktab:k init 871  // Distortion table, 870 to 878
  gdist = dist
  gcut = cut
  gres = res
  gswamp = swamp
  gswfr = swfr
  gfam = fam
  gffr = ffr
  gtab = ktab
endin

instr 1            // every note adds a sine, and one table bends them all together
  cps:i = cpsmidinn(p4)
  amp:i = p5 / 127 * 0.4
  k2:k = linsegr:k(0, 0.15, 1, 6, 0.15, 1, 0.15, 0.4, 0)
  a1:a = oscili:a(k2 * amp, cps, 1)
  ga1 = ga1 + a1
endin

instr 2            // the distortion, the sweeps and the resonant filter
  kosc:k = oscili:k(gswamp, gswfr, 879)
  kosc = tonek(gdist + kosc, 5)
  aosc:a = interp(kosc)
  mod:a = tableikt:a(ga1 * aosc * 0.5, int(gtab), 1, 0.5, 0)
  filt:k = oscili:k(gfam, gffr, 879)
  filt = cpsmidinn(gcut + filt - 12)
  filt = limit:k(filt, 30, 14000)
  filt = tonek(filt, 5)
  afl:a = rezzy(mod, filt, gres)
  afl = tanh(afl * 0.1) * 0.5
  del:a = delay(afl, 0.3)
  outs afl * 18, del * 18
  ga1 = 0
endin
</CsInstruments>
<CsScore>
f 877 0 4097 8 7 128 8 128 6 128 7 128 5 128 6 128 4 128 5 128 3 128 4 128 2 128 3 128 1 128 2 128 0
    128 1 128 0 128 -1 128 0 128 -2 128 -1 128 -3 128 -2 128 -4 128 -3 128 -5 128 -4 128 -6 128 -5
    128 -7 128 -6 128 -8 128 -7
f 878 0 4097 8 12 128 8 128 6 128 7 128 5 128 6 128 4 128 5 128 3 128 4 128 2 128 11 128 1 128 2 128
    0 128 6 128 0 128 -6 128 0 128 -2 128 -1 128 -3 128 -2 128 -4 128 -3 128 -5 128 -4 128 -6 128 -5
    128 -7 128 -13 128 -8 128 -12
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0  3  60 90
i 1  3  3  67 80
i 1  6  4  55 95
i 1  10 3  64 85
i 1  13 3  72 75
i 1  13 6  48 95
i 30 0  21
i 2  0  21
e
</CsScore>
</CsoundSynthesizer>
