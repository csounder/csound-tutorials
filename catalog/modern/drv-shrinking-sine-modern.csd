<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-shrinking-sine-modern.csd: A Sine inside a Sine inside a Sine
// Josep M. Comajuncosas. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // sine [-1,1]
Tab2@global:i = ftgen(2, 0, 8192, 19, 1, 1, 0, 1)  // sine [0,1]
Tab3@global:i = ftgen(3, 0, 16384, 9, 1, 1, 90)  // cosine

instr 1
  // N-synth - another synth
  // Josep M Comajuncosas / Aug'2000

  // initial settings; control the overall character of the sound
  portime:i = 0.06          // slide time for legato notes
  maxamp:i = 20000          // maximum amplitude. Max 32768 for 16 bit output

  // read controls from zak space
  fco:k init 0.3
  res:k init 0.2
  envmod:k init 0.5
  decay:k init 0.3
  kpan:k init 0.5

  // init variables; donÂ´t touch this!
  pid2:i = 0.5 * 3.14159265358979
  icps:i = p4               // cpspch(p4)

  // Skip rest of initialization on tied note:
  tigoto tieskip

  // Init pitch for untied note
  kcps:k init icps
  // Drift towards target pitch
  kcps = port(icps, portime, icps)

  // LFO section

  lfo1:k = lfo:k(1, 0.1345, 0)
  lfo2:k = lfo:k(1, 0.1712, 0)

  // eg section

  eg1:k = expseg:k(0.000001, 0.3, 1, 5, 0.7, 20, 0.000001)
  eg2:k = 1                 // xadsr .3, 10, 0.000001, 0

  // kmeg expon 1, imindec + (idectime-imindec)*i(kdecay), 0.000001
  // filter envelope
  // kfco = 50+kfco*((2300-1600*kenvmod)+kmeg*(700+1500*kfco+(1500+kfco*(44100/2-6000))*kenvmod))

  // VOLUME & FILTER ENVELOPES (you could define any other env. here)
  amp:k = eg1
  fco = 10000 * eg2
  fco = 0.01                // controller 1, 0.01 to 1
  fco = tonek(fco, 5)
  fco = fco * 5000
  // VCO1 SECTION (IFS oscil, sine to noise)

  kcount:k = 0              // counter for iterations.
  // Keep inb small to reduce processing time!
  // high inb add harmonic content (or noise, near the chaotic regime)
  inb:i = 15

  kir:k init 1.625          // controller 2, 0.1 to 3.15
  irw:k init 1.625          // controller 3, 0.1 to 3.15

  ir1:k = tonek(kir, 5)
  irf:k = tonek(irw, 5)

oscil:
  osc:a = oscili:a(1, kcps, 1)
  rigoto end

  ar:a = kir + irw * osc    // cyclic ar to get an arbitrary pitched wave

  ax:a = a(1)               // reinit initial condition

iter:
  ax = sin(ar * ax)
  kcount = kcount + 1
  if kcount < inb goto iter

  avco:a = ax
  // avco dcblock ax
  // avco = aosc

  // VCO2 SECTION (chorus to make the sound thicker)

  // chorusing by downshifting & upshifting an octave
  // with some processing in the way

  avco2:a init 0
  areal:a, aimag:a hilbert avco + 0.4 * avco2

  asin:a = oscili:a(1, kcps / 2 * (1 + 0.001 * lfo1), 1)
  acos:a = oscili:a(1, kcps / 2 * (1 + 0.001 * lfo2), 1, 0.25)

  mod1:a = areal * acos
  mod2:a = aimag * asin

  downshift:a = (mod1 - mod2) * 0.707

  real2:a, imag2:a hilbert downshift

  avco2 = real2^2 - imag2^2

  vco0:a = 0.5 * (avco + avco2)

  // VCF section (overdrive1+vcf1+overdrive2)
  ovdrv1:k init 32.2        // controller 7, 1 to 40
  vco0 = tanh(ovdrv1 * vco0)

  lowmix:k init 0.5         // controller 4, 0 to 1
  highmix:k init 0.5        // controller 5, 0 to 1
  bandmix:k init 0.5        // controller 6, 0 to 1

  low:a, high:a, band:a svfilter vco0, fco, 30, 1

  low = balance(low, avco)  // 0
  high = balance(high, avco) // 0
  band = balance(band, avco) // 0

  vco0 = 0.33 * (low * lowmix + high * highmix + band * bandmix)

  ovdrv2:k init 10.5        // controller 8, 1 to 20
  aout:a = tanh(ovdrv2 * vco0)

tieskip:
  aout = aout * amp * maxamp
  // outs sin(ipid2*kpan)*aout, cos(ipid2*kpan)*aout
  outall aout / 32768

end:
endin
</CsInstruments>
<CsScore>
i 1.01 0  -5 220
i 1.01 5  -5 440
i 1.01 10 5  880
i 1.01 16 -4 110
i 1.01 20 -4 165
i 1.01 24 6  55
e
</CsScore>
</CsoundSynthesizer>
