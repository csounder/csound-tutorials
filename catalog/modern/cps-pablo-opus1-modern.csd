<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-pablo-opus1-modern.csd: Opus 1
// Frank Pablo. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096., 10., 1.)
Tab2@global:i = ftgen(2, 0, 513., 7., 0., 256., 1., 257., 0.01)
Tab3@global:i = ftgen(3, 0, 513., 5., 1., 400., 0.2, 113., 0.001)
Tab4@global:i = ftgen(4, 0, 513., 5., 0.01, 505., 1., .01, 0.01, 7.99, .01)
Tab5@global:i = ftgen(5, 0, 513., 5., 1., 500., 1., 5., 0.05, 8., 0.01)
Tab6@global:i = ftgen(6, 0, 513., 5., 1., 256., 0.1, 250., 1., 7., 0.01)
Tab7@global:i = ftgen(7, 0, 513., 5., 0.01, 156., 0.5, 100., 0.8, 100., 0.5, 157., 0.01)
Tab8@global:i = ftgen(8, 0, 8192., 9., 1., 1., 90.)

// Frank Pablo

// sr = 44100
// kr = 4410
// ksmps = 10

grvbsig@global:a init 0                                   // of instr1
grvbsig0@global:a init 0                                  // of instr1

grvbsig3@global:a init 0                                  // instr3
grvbsig03@global:a init 0                                 // instr3

grvbsig4l@global:a init 0                                 // of instr4
grvbsig4r@global:a init 0                                 // of instr4

grvbsig5d@global:a init 0                                 // of instr5
grvbsig5u@global:a init 0                                 // of instr5
grvbsig5g@global:a init 0                                 // of instr5
grvbsig5d1@global:a init 0                                // of instr5
grvbsig5u1@global:a init 0                                // of instr5

instr 1                                                   // sound that "cut itself" to 2 sounds

  // pannning

  panning:k = linseg:k(0.6, p3 * 0.30, 0.6, 0.5, 1, p3 * 0.30, 1, p3 * 0.20, 1, p3 * 0.20, 0.5)

  // Noise generator
  knoise:k = expseg:k(0.01, p3 * 0.20, 0.01, p3 * 0.30, 07400, p3 * 0.20, 07400, p3 * 0.10, 0.01, p3 * 0.10, 0.01) // turned on and off
  knoise1:k = expseg:k(0.01, p3 * 0.25, 0.01, p3 * 0.30, 30000, p3 * 0.20, 30000, p3 * 0.15, 0.01, p3 * 0.10, 0.01) // turned on and off

  anoise:a = rand:a(knoise, p8)
  anoise1:a = rand:a(knoise1, p8)

  // Noise filter

  noisef:a = butterlp(anoise, 5000)
  noisef2:a = butterlp(noisef, 5000)
  noisef3:a = butterlp(noisef2, 5000)                     // treble filter

  noise1f:a = butterlp(anoise1, 2000)
  noise1f2:a = butterlp(noise1f, 2000)
  noise1f3:a = butterlp(noisef2, 2000)                    // bass filter

  // Volume
  volgen:k = linseg:k(0, 3, 1, (p3 * 0.3), 2, 0.3, 2, (p3 * 0.35) - 0.3, 0, p3 * 0.35, 0) // treble carrier
  volgentreb:k = linseg:k(2, (p3 * 0.3), 2, 0.3, 2, (p3 * 0.35) - 0.3, 0, p3 * 0.35, 0) // and it's modulator

  volgenbass:k = linseg:k(0, 3, 4, (p3 * 0.3) - 3, 4, 0.3, 2, (p3 * 0.27) - 0.3, 0, p3 * 0.43, 0) // bass carrier
  volgenbasm:k = linseg:k(3, (p3 * 0.3), 3, 0.2, 3, (p3 * 0.30) - 0.2, 3, p3 * 0.40, 3) // and it's modulator

  // Freq changes

  // ;;;;;;;;;;;;;;;;;;;;;;;;Addings
  begin:k = linseg:k(p10, 10, 0)                          // beggining

  // ;;;;;;;;;;;;;;;;;;;;;;;;Side that goes down

  ampvib1:k = expseg:k(p5 / 16, p3 * 0.2, p5 / 16, p3 * 0.15, 1, p3 * 0.65, 1) // vibrato's amplitude
  freqvib1:k = expseg:k(0.2, p3 * 0.1, 0.2, p3 * 0.1, 0.2, p3 * 0.1, 0.2, 0.2, 2, p3, 2) // vibrato's frequency
  vib1:k = randi:k(ampvib1, freqvib1, p8)                 // mod's vibrato

  kmod:k = expseg:k(p6, p3 * 0.1, p6, p3 * 0.1, p7, p3 * 0.1, p7, 0.3, 0.5, p3 * 0.2, 0.5, p3 * 0.2, 0.5, p3 * 0.3, 0.5) // from inharmonic to harmonic
  carr:k = expseg:k(1, p3 * 0.3, 1, 0.3, 0.5, p3 * 0.2, 0.5, p3 * 0.2, 0.5, p3 * 0.3, 0.5) // from the tonic to tonic/2 (p5 *xxx...)

  // ;;;;;;;;;;;;;;;;;;;;;;;;;Side that goes up

  // mod's vibrato
  ampvib2:k = expseg:k(1, p3 * 0.3, 1, 0.2, 120, p3 * 0.2, 120, p3 * 0.2, 120, p3 * 0.3, 120)
  freqvib2:k = expseg:k(1, p3 * 0.3, 1, 0.2, 40, p3 * 0.2, 40, p3 * 0.2, 40, p3 * 0.3, 40)
  vib2:k = randi:k(ampvib2, freqvib2, p8 / 2)             // mod's vibrato

  // carrier's vibrato
  ampvibcarrier:k = linseg:k(0.5, p3 * 0.3, 0.5, 0.2, 10, p3 * 3, 10, (p3 * 0.3) - 2, 10)
  vibfreqcarrier:k = linseg:k(0.5, p3 * 0.3, 0.5, 0.2, 1, p3 * 3, 0.5, (p3 * 0.3) - 2, 1)
  vibcarrier1:k = randi:k(ampvibcarrier, vibfreqcarrier, p8 / 4) // carrier's vibrato

  kmod1:k = expseg:k(p6, p3 * 0.1, p6, p3 * 0.1, p7, p3 * 0.1, p7, 0.2, p9, p3 * 0.2, p9 * 1.1, p3 * 0.2, p9 * 1.1, p3 * 0.3, p9) // from inharmonic to harmonic
  carr1:k = expseg:k(1, p3 * 0.3, 1, 0.2, p9, p3 * 0.2, p9 * 1.1, p3 * 0.2, p9 * 1.1, p3 * 0.3, p9) // from the tonic to tonic*40 (p5 *xxx...)

  // gen

  amod:a = oscil3:a(p4 * 1.5, p5 * kmod + noisef3 + vib1, 1)
  sig:a = oscil3:a(volgenbass * p4, carr * p5 + amod + begin + vib1 + noise1f3, 1) // from the tonic to tonic/2 (p5 *xxx...)

  amod1:a = oscil3:a(volgentreb * p4, p5 * kmod1 + anoise1 + vib2, 1)
  sig1:a = oscil3:a(volgen * p4, carr1 * p5 + amod1 + begin + noisef3 + vibcarrier1, 1) // from the tonic to tonic*40 (p5 *xxx...)

  // ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;Filter

  llinseg:k = linseg:k(0, p3 * 0.3, 0, 0.3, 250, (p3 * 0.7) - 0.3, 250)
  sig1f:a = butterhp(sig1, llinseg)
  sig1f2:a = butterhp(sig1f, llinseg)
  sig1f3:a = butterhp(sig1f2, llinseg)
  sig1f4:a = butterhp(sig1f3, llinseg)
  sig1f3 = butterhp(sig1f4, llinseg)
  sig1f5:a = butterhp(sig1f4, llinseg)
  sig1f6:a = butterhp(sig1f5, llinseg)
  sig1f7:a = butterhp(sig1f6, llinseg)
  sig1f8:a = butterhp(sig1f7, llinseg)
  sig1f9:a = butterhp(sig1f8, llinseg)
  sig1f10:a = butterhp(sig1f9, llinseg)
  sig1f11:a = butterhp(sig1f10, llinseg)
  sig1f12:a = butterhp(sig1f11, llinseg)

  outs ((sig * (1 - panning) + sig1f12 * panning) / 32768)*0.891, ((sig1f12 * (1 - panning) + sig * panning) / 32768)*0.891

  grvbsig = grvbsig + sig * (1 - panning) + sig1 * panning
  grvbsig0 = grvbsig0 + sig1 * (1 - panning) + sig * panning

endin

instr 2                                                   // ------------------Noise generator------------------

  knoise1:k = expseg:k(0.001, p3 * 0.05, 10000, p3 * 0.35, 25000, p3 * 0.30, 2000, p3 * 0.3, 0.01) // turned on and off

  anoise1:a = rand:a(knoise1, p4)

  // filter

  band:k = expseg:k(1000, p3 * 0.3, 100, p3 * 0.2, 10, p3 * 0.1, 10, p3 * 0.4, 0.01)
  // band1
  noise1f:a = butterbp(anoise1, 300, band)
  noise1f2:a = butterbp(noise1f, 300, band)
  noise1f3:a = butterbp(noise1f2, 300, band)
  // band2
  noise1g:a = butterbp(anoise1, 610, band)
  noise1g2:a = butterbp(noise1g, 610, band)
  noise1g3:a = butterbp(noise1g2, 610, band)
  // band3
  noise1h:a = butterbp(anoise1, 920, band)
  noise1h2:a = butterbp(noise1h, 920, band)
  noise1h3:a = butterbp(noise1h2, 920, band)

  outs (((noise1f3 + noise1g3 + noise1h3) * 2) / 32768)*0.891, ((noise1f3 * 0) / 32768)*0.891

endin

// ;;;;;;;;;;;;;;;;;;;;;;;;    part II

instr 3                                                   // sequences of sounds

  // general variables
  kar:k = p6

  // Volume and frequency

  // volume
  amp2:k = oscil:k(p4, 1 / p3, p11)

  // frequency variation
  amp:k = expseg:k(p8, p3 / 2, p9, p3 / 2, p10)
  var0:k = randi:k(amp, 1000, p7)
  sig0:a = oscili:a(amp2, p5 + var0, 1)

  if kar < 0 kgoto inarmonic
  if kar > 0 kgoto armonic

inarmonic:
  k1:k = 1.75
  k2:k = 3.2
  k3:k = 4.4

  var1:k = randi:k(amp, 1000, p7 * 2)
  sig1:a = oscili:a(amp2 * 0.8, p5 * k1 + var1, 1)
  var2:k = randi:k(amp, 1000, p7 * 3)
  var3:k = randi:k(amp, 1000, p7 * 4)
  sig2:a = oscili:a(amp2 * 0.65, p5 * k2 + var2, 1)
  sig3:a = oscili:a(amp2 * 0.5, p5 * k3 + var3, 1)

  // ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;panning

  panning:k = p12

  outs (((sig0 + sig1 + sig2 + sig3) * panning) / 32768)*0.891, (((sig0 + sig1 + sig2 + sig3) * (1 - panning)) / 32768)*0.891

  grvbsig3 = grvbsig + (sig0 + sig1 + sig2 + sig3) * (1 - panning)
  grvbsig03 = grvbsig0 + (sig0 + sig1 + sig2 + sig3) * panning

  kgoto finalout

armonic:
  k1 = 2.03
  k2 = 3.01
  k3 = 4.02

  var1 = randi:k(amp, 1000, p7 * 2)
  var2 = randi:k(amp, 1000, p7 * 3)
  var3 = randi:k(amp, 1000, p7 * 4)
  sig1 = oscili:a(amp2 * 0.75, p5 * k1 + var1, 1)
  sig2 = oscili:a(amp2 * 0.65, p5 * k2 + var2, 1)
  sig3 = oscili:a(amp2 * 0.40, p5 * k3 + var3, 1)

  // ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;panning

  panning = p12

  outs (((sig0 + sig1 + sig2 + sig3) * panning) / 32768)*0.891, (((sig0 + sig1 + sig2 + sig3) * (1 - panning)) / 32768)*0.891

  grvbsig3 = grvbsig + (sig0 + sig1 + sig2 + sig3) * (1 - panning)
  grvbsig03 = grvbsig0 + (sig0 + sig1 + sig2 + sig3) * panning
finalout:

endin

// sound that rounds and change to pulses
instr 4

  // GBUZZ instrument

  // Direction's movement
  if p8 == 1 kgoto left
  if p8 == 0 kgoto right

left:

  // Frequency
  randfreq:k = randi:k(1, 1, p5 * 0.01)                   // rand variaton of the gbuzz frequency
  freq:k = expseg:k(p4, p3 * 0.2, p5, p3 * 0.24, 9, p3 * 0.26, 1, p3 * 0.3, 1) // from sound to pulse
  // Brightness
  brightness:k = 1
  // Volume
  vol:k = linseg:k(0.01, 6, p9, p3 - 0.01, p9)
  // Gbuzz
  a1:a = gbuzz(vol, freq + randfreq, (sr / freq) / 2, 1, brightness, 1)
  // Filtering
  kfilter:k = linseg:k(p7, p3 * 0.1, p7, p3 * 0.2, p7, p3 * 0.7, p7)

  afilter:a = butterbp(a1, p6, kfilter)
  afilter2:a = butterbp(afilter, p6, kfilter)
  filter3:a = butterbp(afilter2, p6, kfilter)
  filter4:a = butterbp(filter3, p6, kfilter)
  filter5:a = butterbp(filter4, p6, kfilter)
  filter6:a = butterbp(filter5, p6, kfilter)
  filter7:a = butterbp(filter6, p6, kfilter)
  filter8:a = butterbp(filter7, p6, kfilter)
  filter9:a = butterbp(filter8, p6, kfilter)
  filter10:a = butterbp(filter9, p6, kfilter)
  filter11:a = butterbp(filter10, p6, kfilter)
  filter12:a = butterbp(filter11, p6, kfilter)

  // Volume
  volume:k = linseg:k(4, p3 * 0.25, 4, p3 * 0.25, 20, p3 * 0.2, 60, p3 * 0.3, 60)

  // First panning (with oscilator)
  varoscil:k = expseg:k(0.5, p3 * 0.4, 0.5, p3 * 0.35, 0.01, p3 * 0.15, 0.01)
  koscil:k = oscil:k(varoscil, 0.25, 1)
  oscil2:k = koscil + 0.5

  // Second panning (with random)
  linsegpann:k = expseg:k(0.01, p3 * 0.2, 0.01, p3 * 0.1, 0.5, p3 * 0.7, 0.5)
  randpann:k = randi:k(linsegpann, 0.1, p5 * 0.01)
  panning:k = randpann + 0.5
  // Outs
  outs ((filter12 * volume * panning * (1 - oscil2)) / 32768)*0.891, ((filter12 * volume * (1 - panning) * oscil2) / 32768)*0.891

  grvbsig4l = grvbsig4l + filter12 * volume * panning * (1 - oscil2)
  grvbsig4r = grvbsig4r + 0.5 * filter12 * volume * (1 - panning) * oscil2
  kgoto finalout

right:
  // Frequency
  randfreq = randi:k(1, 1, p5 * 0.01)                     // rand variaton of the gbuzz frequency
  freq = expseg:k(p4, p3 * 0.2, p5, p3 * 0.25, 10, p3 * 0.25, 1, p3 * 0.3, 1) // from sound to pulse
  // Brightness
  brightness = 1
  // Volume
  vol = linseg:k(0.01, 6, p9, p3 - 0.01, p9)
  // Gbuzz
  a1 = gbuzz(vol, freq + randfreq, (sr / freq) / 2, 1, brightness, 1)
  // Filtering
  kfilter = linseg:k(p7, p3 * 0.1, p7, p3 * 0.2, p7, p3 * 0.7, p7)

  afilter = butterbp(a1, p6, kfilter)
  afilter2 = butterbp(afilter, p6, kfilter)
  filter3 = butterbp(afilter2, p6, kfilter)
  filter4 = butterbp(filter3, p6, kfilter)
  filter5 = butterbp(filter4, p6, kfilter)
  filter6 = butterbp(filter5, p6, kfilter)
  filter7 = butterbp(filter6, p6, kfilter)
  filter8 = butterbp(filter7, p6, kfilter)
  filter9 = butterbp(filter8, p6, kfilter)
  filter10 = butterbp(filter9, p6, kfilter)
  filter11 = butterbp(filter10, p6, kfilter)
  filter12 = butterbp(filter11, p6, kfilter)

  // Volume
  volume = linseg:k(4, p3 * 0.25, 4, p3 * 0.25, 20, p3 * 0.2, 60, p3 * 0.3, 60)

  // pannings
  // First panning (with oscilator)
  varoscil = expseg:k(0.5, p3 * 0.4, 0.4, p3 * 0.35, 0.01, p3 * 0.15, 0.01)
  koscil = oscil:k(varoscil, 0.25, 1)
  oscil2 = koscil + 0.5

  // Second panning (with random)
  linsegpann = expseg:k(0.01, p3 * 0.205, 0.01, p3 * 0.095, 0.5, p3 * 0.7, 0.5)
  randpann = randi:k(linsegpann, 0.1, p5 * 0.03)
  panning = randpann + 0.5

  // Outs
  outs ((filter12 * volume * panning * oscil2) / 32768)*0.891, ((filter12 * volume * (1 - panning) * (1 - oscil2)) / 32768)*0.891

  grvbsig4r = grvbsig4r + 0.5 * filter12 * volume * (1 - panning) * (1 - oscil2)
  grvbsig4l = grvbsig4l + 0.5 * filter12 * volume * panning * oscil2
finalout:
endin

instr 5                                                   // pulses that change to sounds

  dir:i = p9

  // Gbuzz instrument
  // frequency
  krandh:k = linseg:k(0, p3 * 0.25, 0, p3 * 0.1, 10, p3 * 0.65, 10) // amplitude of the random variation of the frecuency
  randfreq:k = randh:k(krandh, 3, p4 * 0.01)              // random variation of the frequency

  fundenv:k = linseg:k(1, p3 * 0.001, 1, p3 * 0.227, 1, p3 * 0.0227, 1, p3 * 0.16, p4 * 0.5, p3 * 0.16, p4, p3 * 0.24, p4) // frequency envelope

  // brightness
  brightness:i = 1

  // Direction
  if dir < 0 kgoto down
  if dir > 0 kgoto up

down:

  // Volumen
  vol:k = expseg:k(0.01, p3 * 0.001, p5 * 0.1, p3 * 0.09, p5 * 0.1, p3 * 0.09, p5 * 20, p3 * 0.34, p5 * 0.4, p3 * 0.47, p5 * 0.1)
  // Principal
  a1:a = gbuzz(vol, fundenv + randfreq, (sr / fundenv / 2), 1, brightness, 1)

  // Filters
  // Bandfilter
  kfilter:k = linseg:k(p6, p3 * 0.5, p6, 10, p7 * 0.15, p3 * 0.25 - 3, p7 * 0.15, p3 * 0.25, p7 * 0.15)

  center:k = linseg:k(p8, p3 * 0.4, p8, p3 * 0.2, p8 * 0.8, p3 * 0.4, p8 * 0.8)
  afilter:a = butterbp(a1, center, kfilter)
  afilter2:a = butterbp(afilter, center, kfilter)
  filter3:a = butterbp(afilter2, center, kfilter)
  filter4:a = butterbp(filter3, center, kfilter)
  filter5:a = butterbp(filter4, center, kfilter)
  filter6:a = butterbp(filter5, center, kfilter)
  filter7:a = butterbp(filter6, center, kfilter)
  filter8:a = butterbp(filter7, center, kfilter)
  filter9:a = butterbp(filter8, center, kfilter)
  filter10:a = butterbp(filter9, center, kfilter)
  filter11:a = butterbp(filter10, center, kfilter)
  filter12:a = butterbp(filter11, center, kfilter)

  // Lowpassfilter

  low:k = linseg:k(1100, p3 * 0.5, 1100, p3 * 0.5, 1100)
  filter13:a = butterlp(filter12, low)
  filter14:a = butterlp(filter13, low)
  filter15:a = butterlp(filter14, low)
  filter16:a = butterlp(filter15, low)
  filter17:a = butterlp(filter16, low)
  filter18:a = butterlp(filter17, low)
  filter19:a = butterlp(filter18, low)
  filter20:a = butterlp(filter19, low)
  filter21:a = butterlp(filter20, low)
  filter22:a = butterlp(filter21, low)
  filter23:a = butterlp(filter22, low)
  filter24:a = butterlp(filter23, low)

  // panning
  panning:k = linseg:k(0, p3 * 0.3, 0, p3 * 0.3, -0.5, p3 * 0.4, -0.5) // from center to the sides
  panning0:k = 0.5 + panning                              // centralization

  // randpanning
  ini:k = linseg:k(0, p3 * 0.5, 0, p3 * 0.2, 0.5, p3 * 0.2, 1) // initialization of the rand movement
  ampr:k = linseg:k(0, p3 * 0.5, 0, p3 * 0.2, 0.5, p3 * 0.2, 0.5) // amplitud of the rand mov. left-right
  krand:k = randi:k(ampr, 0.5, 0.01)                      // rand movement
  rand0:k = (0.5 + krand) * ini                           // centralization of the rand

  pannfinal:k = panning0 + rand0

  volume:k = linseg:k(20, p3 * 0.2, 60, p3 * 0.3, 350, p3 * 0.5, 350)
  outs ((filter24 * volume * pannfinal) / 32768)*0.891, ((filter24 * volume * (1 - pannfinal)) / 32768)*0.891

  grvbsig5d = grvbsig5d + filter24 * 3

  grvbsig5d1 = grvbsig5d1 + filter24 * 3

  kgoto finalout

up:

  // Volumen
  vol = expseg:k(0.01, p3 * 0.001, p5 * 50, p3 * 0.034, p5 * 200, p3 * 0.034, p5 * 600, p3 * 0.068, p5 * 1200, p3 * 0.113, p5 * 1000, p3 * 0.136, p5 * 500, p3 * 0.068, p5 * 200, p3 * 0.045, p5 * 100, p3 * 0.034, p5 * 10, p3 * 0.034, p5 * 2, p3 * 0.113, p5 * 0.4, p3 * 0.227, p5 * 0.3, p3 * 0.068, p5 * 0.3)

  // Principal
  a1 = gbuzz(vol, fundenv + randfreq, (sr / fundenv / 2), 1, brightness, 1)

  // Filters
  // Bandfilter
  kfilter = expseg:k(p6, p3 * 0.5, p6, 10, p7, p3 * 0.25 - 3, p7 * 0.3, p3 * 0.25, p7 * 0.3)

  afilter = butterbp(a1, p8, kfilter)
  afilter2 = butterbp(afilter, p8, kfilter)
  filter3 = butterbp(afilter2, p8, kfilter)
  filter4 = butterbp(filter3, p8, kfilter)
  filter5 = butterbp(filter4, p8, kfilter)
  filter6 = butterbp(filter5, p8, kfilter)
  filter7 = butterbp(filter6, p8, kfilter)
  filter8 = butterbp(filter7, p8, kfilter)
  filter9 = butterbp(filter8, p8, kfilter)
  filter10 = butterbp(filter9, p8, kfilter)
  filter11 = butterbp(filter10, p8, kfilter)
  filter12 = butterbp(filter11, p8, kfilter)

  // Highpassfilter
  high:k = linseg:k(1100, p3 * 0.5, 1100, p3 * 0.5, 1100)
  filter13 = butterhp(filter12, high)
  filter14 = butterhp(filter13, high)
  filter15 = butterhp(filter14, high)
  filter16 = butterhp(filter15, high)
  filter17 = butterhp(filter16, high)
  filter18 = butterhp(filter17, high)
  filter19 = butterhp(filter18, high)
  filter20 = butterhp(filter19, high)
  filter21 = butterhp(filter20, high)
  filter22 = butterhp(filter21, high)
  filter23 = butterhp(filter22, high)
  filter24 = butterhp(filter23, high)

  // panning
  panning = linseg:k(0, p3 * 0.3, 0, p3 * 0.3, -0.5, p3 * 0.4, -0.5) // from center to the sides
  panning0 = 0.5 + panning                                // centralization

  // randpanning
  ini = linseg:k(0, p3 * 0.5, 0, p3 * 0.2, 0.5, p3 * 0.2, 1) // initialization of the rand movement
  ampr = linseg:k(0, p3 * 0.4, 0, p3 * 0.2, 0.5, p3 * 0.4, 0.5) // amplitud of the rand mov. left-right
  krand = randi:k(ampr, 0.5, 0.01)                        // rand movement
  rand0 = (0.5 + krand) * ini                             // centralization of the rand

  pannfinal = panning0 + rand0

  grvbsig5u = grvbsig5u + filter24 * 3

  grvbsig5u1 = grvbsig5u1 + filter24 * 3

  volume = linseg:k(20, 23, 90, 8, 200, 5, 40, 23.2, 140)
  outs ((filter24 * volume * (1 - pannfinal)) / 32768)*0.891, ((filter24 * volume * pannfinal) / 32768)*0.891

finalout:
endin

instr 97                                                  // reverb that disappears

  sigd:a = reverb(grvbsig5d, 3)

  sigru:a = reverb(grvbsig5u, 3)

  // Panning

  gen:k = linseg:k(1, 16, 1, 4, 0, 40, 0)
  outs (((sigru + sigd) * gen) / 32768)*0.891, (((sigru + sigd) * gen) / 32768)*0.891

  grvbsig5d = 0
  grvbsig5u = 0

endin

instr 93

  sigr0:a = reverb(grvbsig03 * 0.3, 3)
  sigr:a = reverb(grvbsig3 * 0.3, 3)

  outs (sigr0 / 32768)*0.891, (sigr / 32768)*0.891

  grvbsig3 = 0
  grvbsig03 = 0
endin

instr 98                                                  // reverb que aparece

  sigd:a = reverb(grvbsig5d1, 5)
  sigru:a = reverb(grvbsig5u1, 5)

  // Panning

  sides:k = linseg:k(0, 13, 0, 5, 1, 30, 1)

  outs ((sigd * sides) / 32768)*0.891, ((sigru * sides) / 32768)*0.891

  grvbsig5d1 = 0
  grvbsig5u1 = 0
endin

instr 99

  klinseg:k = linseg:k(4, 30, 4, 0.3, 6, 90, 6)
  sigr:a = reverb(grvbsig * 0.3, klinseg)

  linseg2:k = expseg:k(3, 28, 3, 0.5, 1, 6, 3, 30, 3)
  sigr0:a = reverb(grvbsig0 * 0.3, linseg2)
  outs (sigr / 32768)*0.891, (sigr0 / 32768)*0.891

  grvbsig = 0
  grvbsig0 = 0
endin

instr 104                                                 // reverb que aparece

  amp:k = linseg:k(0, p3 * 0.25, 0, p3 * 0.1, 1, p3 * 0.65, 1)

  sigr:a = reverb(grvbsig4r, 0.5)

  low:k = linseg:k(1500, p3, 1500)
  filter13:a = butterlp(sigr, low)
  filter14:a = butterlp(filter13, low)
  filter15:a = butterlp(filter14, low)
  filter16:a = butterlp(filter15, low)
  filter17:a = butterlp(filter16, low)
  filter18:a = butterlp(filter17, low)
  sigl:a = reverb(grvbsig4l, 0.5)
  filter19:a = butterlp(sigl, low)
  filter20:a = butterlp(filter19, low)
  filter21:a = butterlp(filter20, low)
  filter22:a = butterlp(filter21, low)
  filter23:a = butterlp(filter22, low)
  filter24:a = butterlp(filter23, low)

  // amplitude

  outs ((filter24 * amp) / 32768)*0.891, ((filter18 * amp) / 32768)*0.891

endin
</CsInstruments>
<CsScore>
// sound that "mitpatzel"
// P0p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14 p15
i 1 0. 90.3 700. 150. 1. 1. 0.1 8. 15.
i 1 0. 90.6 700. 150. 1. 1. 0.2 8. 10.
i 1 0. 90.9 700. 150. 1. 1. 0.3 8. 20.
i 1 0. 91.2 700. 150. 1. 1. 0.4 8. -25.
i 1 0. 91.5 700. 150. 1. 1. 0.5 8. -15.
i 1 0. 91.8 700. 150. 1. 1. 0.6 8. 20.
i 1 0. 92.1 700. 150. 1. 1. 0.7 8. 25.
i 1 0. 92.4 700. 150. 1. 1. 0.8 8. 12.

// noise
i 2 40. 36. 0.1 0.

// sequence of sounds
i 3 70  50.  2000. 450.  1.  0.08 76.   100. 1000. 7. 0.
i 3 110 20.  2000. 150.  1.  0.08 1000. 76.  16.   3. 0.5
i 3 120 20.  2000. 150.  -1. 0.08 10.   56.  1000. 3. 0.75
i 3 130 20.  700.  1200. 1.  0.08 1000. 200. 1000. 3. 1.
i 3 140 10.1 1000. 1200. -1. 0.08 16.   76.  1000. 4. 1.

i 3 150 25. 800. 450. -1. 0.08 200. 80. 50. 3. 0.
// I 3 155 10. 600. 500. -1. 0.08 1000. 56. 10. 4. 0.
// I 3 160 10. 2000. 150. 1. 0.08 76. 200. 76. 4. 0.75
i 3 165 10. 1000. 450. 1. 0.08 76. 100. 1000. 4. 0.25

i 3 174.894 5. 300.  900. -1. 0.08 220. 276. 216. 5. 0.
i 3 177.42  5. 500.  500. -1. 0.08 210. 226. 220. 5. 1.
i 3 179.913 5. 1000. 250. -1. 0.08 176. 176. 176. 5. 0.25
i 3 182.457 5. 600.  450. -1. 0.08 176. 176. 176. 5. 0.75

i 3 185.955 2.5 600. 640. -1. 0.08 176.    176.    176.    5. 0.3
i 3 186.884 2.5 500. 440. -1. 0.08 174.211 174.211 174.211 5. 0.7
i 3 187.998 2.5 500. 760. -1. 0.08 172.421 172.421 172.421 5. 0.4
i 3 188.886 2.5 600. 330. -1. 0.08 170.632 170.632 170.632 5. 0.6

i 3 190.378 1. 560. 600. -1. 0.08 168.842 168.842 168.842 5. 0.4
i 3 190.894 1. 900. 200. -1. 0.08 167.053 167.053 167.053 5. 0.6
i 3 191.493 1. 800. 300. -1. 0.08 165.263 165.263 165.263 5. 0.5
i 3 191.938 1. 600. 400. -1. 0.08 163.474 163.474 163.474 5. 0.5

i 3 192.121 0.5 330. 700. -1. 0.08 161.684 161.684 161.684 5. 0.4
i 3 192.381 0.5 700. 250. -1. 0.08 159.895 159.895 159.895 5. 0.6
i 3 192.944 0.5 600. 400. -1. 0.08 158.105 158.105 158.105 5. 0.5
i 3 193.106 0.5 500. 300. -1. 0.08 156.316 156.316 156.316 5. 0.5

i 3 193.369 0.5 200. 400. -1. 0.08 154.526 154.526 154.526 5. 0.2
i 3 193.742 0.5 700. 300. -1. 0.08 152.737 152.737 152.737 5. 0.8
i 3 193.858 0.5 550. 200. -1. 0.08 150.947 150.947 150.947 5. 0.9
i 3 194.195 0.5 440. 300. -1. 0.08 149.158 149.158 149.158 5. 0.1

i 3 194.421 0.5 200. 500. -1. 0.08 147.368 147.368 147.368 5. 0.3
i 3 194.635 0.5 500. 330. -1. 0.08 145.579 145.579 145.579 5. 0.6
i 3 194.992 0.5 350. 270. -1. 0.08 143.789 143.789 143.789 5. 0.8
i 3 195.161 0.5 340. 320. -1. 0.08 142.    142.    142.    5. 0.3

i 3 194.43  0.5 200. 340. -1. 0.08 140.211 140. 140. 5. 0.3
i 3 194.705 0.5 300. 400. -1. 0.08 138.421 138. 138. 5. 0.7
i 3 194.907 0.5 300. 200. -1. 0.08 136.632 136. 136. 5. 0.9
i 3 195.153 0.5 280. 330. -1. 0.08 134.842 134. 134. 5. 0.2

i 3 195.33 0.5 200. 300. -1. 0.08 133.053 133. 133. 5. 0.3
i 3 195.6  0.5 500. 300. -1. 0.08 131.263 131. 131. 5. 0.6
i 3 195.7  0.5 350. 200. -1. 0.08 129.474 129. 129. 5. 0.8
i 3 195.9  0.5 340. 300. -1. 0.08 127.684 127. 127. 5. 0.1

i 3 196.38 0.5 200. 400. -1. 0.08 125.895 125. 125. 5. 0.2
i 3 196.65 0.5 400. 300. -1. 0.08 124.105 124. 124. 5. 0.7
i 3 196.75 0.5 300. 200. -1. 0.08 122.316 122. 122. 5. 0.5
i 3 196.92 0.5 300. 350. -1. 0.08 120.526 120. 120. 5. 0.2

i 3 197.3 0.5 200. 300. -1. 0.08 118.737 118. 118. 5. 0.3
i 3 197.6 0.5 300. 300. -1. 0.08 116.947 116. 116. 5. 0.9
i 3 197.7 0.5 400. 200. -1. 0.08 115.158 115. 115. 5. 0.3
i 3 197.9 0.5 300. 200. -1. 0.08 113.368 113. 113. 5. 0.2

i 3 198.1  0.5 200. 250. -1. 0.08 111.579 111. 111. 5. 0.3
i 3 198.2  0.5 300. 280. -1. 0.08 109.789 109. 109. 5. 0.9
i 3 198.35 0.5 400. 300. -1. 0.08 108.    108. 108. 5. 0.3
i 3 198.6  0.5 300. 220. -1. 0.08 106.211 106. 106. 5. 0.2

i 3 198.1  0.5 200. 200. -1. 0.08 104.421 104. 104. 5. 0.3
i 3 198.2  0.5 200. 280. -1. 0.08 102.632 102. 102. 5. 0.9
i 3 198.35 0.5 300. 320. -1. 0.08 100.842 100. 100. 5. 0.3
i 3 198.6  0.5 400. 240. -1. 0.08 99.053  99.  99.  5. 0.2

i 3 198.85 0.5 200. 280. -1. 0.08 97.263 97. 97. 5. 0.3
i 3 199    0.5 200. 250. -1. 0.08 95.474 95. 95. 5. 0.9
i 3 199.2  0.5 400. 220. -1. 0.08 93.684 93. 93. 5. 0.3
i 3 199.35 0.5 300. 300. -1. 0.08 91.895 91. 91. 5. 0.2

i 3 199.5  0.5 200. 270. -1. 0.08 90.105 90. 90. 5. 0.3
i 3 199.7  0.5 400. 250. -1. 0.08 88.316 88. 88. 5. 0.9
i 3 199.95 0.5 200. 320. -1. 0.08 86.526 86. 86. 5. 0.3
i 3 200.1  0.5 300. 200. -1. 0.08 84.737 84. 84. 5. 0.2

i 3 200.188 0.5 200. 230. -1. 0.08 82.947 82. 82. 5. 0.3
i 3 200.277 0.5 250. 200. -1. 0.08 81.158 81. 81. 5. 0.9
i 3 200.427 0.5 200. 250. -1. 0.08 79.368 79. 79. 5. 0.3
i 3 200.478 0.5 250. 200. -1. 0.08 77.579 77. 77. 5. 0.2

i 3 200.588 0.5 200. 230. -1. 0.08 75. 75. 75. 5. 0.3
i 3 200.677 0.5 250. 200. -1. 0.08 74. 74. 74. 5. 0.9
i 3 200.827 0.5 200. 250. -1. 0.08 72. 72. 72. 5. 0.3
i 3 200.878 0.5 250. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 201.023 0.5 200. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 201.109 0.5 200. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 201.242 0.5 200. 250. -1. 0.08 70. 70. 70. 5. 0.3
i 3 201.316 0.5 230. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 201.423 0.5 200. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 201.479 0.5 230. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 201.665 0.5 200. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 201.693 0.5 220. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 201.723 0.5 200. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 201.809 0.5 200. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 201.942 0.5 200. 250. -1. 0.08 70. 70. 70. 5. 0.3
i 3 202.016 0.5 230. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 202.123 0.5 200. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 202.179 0.5 230. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 202.365 0.5 200. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 202.393 0.5 220. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 202.488 0.5 190.  230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 202.577 0.5 237.5 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 202.727 0.5 190.  200. -1. 0.08 70. 70. 70. 5. 0.3
i 3 202.778 0.5 237.5 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 202.888 0.5 190.  230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 202.977 0.5 237.5 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 203.127 0.5 190.  200. -1. 0.08 70. 70. 70. 5. 0.3
i 3 203.178 0.5 237.5 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 203.323 0.5 190.  230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 203.409 0.5 190.  200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 203.542 0.5 190.  200. -1. 0.08 70. 70. 70. 5. 0.3
i 3 203.616 0.5 218.5 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 203.723 0.5 190.  230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 203.779 0.5 218.5 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 203.965 0.5 190.  230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 203.993 0.5 209.  200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 204.023 0.5 190.  230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 204.109 0.5 190.  200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 204.242 0.5 190.  200. -1. 0.08 70. 70. 70. 5. 0.3
i 3 204.316 0.5 218.5 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 204.423 0.5 190.  230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 204.479 0.5 218.5 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 204.665 0.5 190.  230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 204.693 0.5 209.  200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 205.023 0.5 200. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 205.109 0.5 199. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 205.242 0.5 198. 250. -1. 0.08 70. 70. 70. 5. 0.3
i 3 205.316 0.5 197. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 205.423 0.5 196. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 205.479 0.5 195. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 205.665 0.5 194. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 205.693 0.5 193. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 205.723 0.5 192. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 205.809 0.5 191. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 205.942 0.5 190. 250. -1. 0.08 70. 70. 70. 5. 0.3
i 3 206.016 0.5 189. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 206.123 0.5 188. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 206.179 0.5 187. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 206.365 0.5 186. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 206.393 0.5 185. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 206.488 0.5 184. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 206.577 0.5 183. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 206.727 0.5 182. 200. -1. 0.08 70. 70. 70. 5. 0.3
i 3 206.778 0.5 181. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 206.888 0.5 180. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 206.977 0.5 179. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 207.127 0.5 178. 200. -1. 0.08 70. 70. 70. 5. 0.3
i 3 207.178 0.5 177. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 207.323 0.5 176. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 207.409 0.5 175. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 207.542 0.5 174. 200. -1. 0.08 70. 70. 70. 5. 0.3
i 3 207.616 0.5 173. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 207.723 0.5 172. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 207.779 0.5 171. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 207.965 0.5 170. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 207.993 0.5 169. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 208.023 0.5 168. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 208.109 0.5 167. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 208.242 0.5 166. 200. -1. 0.08 70. 70. 70. 5. 0.3
i 3 208.316 0.5 165. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 208.423 0.5 164. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 208.479 0.5 163. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 208.665 0.5 162. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 208.693 0.5 161. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 208.823 0.5 176. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 208.909 0.5 175. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 209.042 0.5 174. 200. -1. 0.08 70. 70. 70. 5. 0.3
i 3 209.116 0.5 173. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 209.223 0.5 172. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 209.279 0.5 171. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 209.465 0.5 170. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 209.493 0.5 169. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 209.523 0.5 168. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 209.609 0.5 167. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 209.742 0.5 166. 200. -1. 0.08 70. 70. 70. 5. 0.3
i 3 209.816 0.5 165. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 209.923 0.5 164. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 209.979 0.5 163. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 210.165 0.5 162. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 210.193 0.5 161. 200. -1. 0.08 70. 70. 70. 5. 0.2

// sound that rounds and change to pulses
// kfundenv
// ;p0   p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14 15
i 4 200.01 40. 50.    54.  1000. 200. 0. 4000. 0.
i 4 200.02 40. 50.133 53.8 1000. 200. 0. 4000. 0.
i 4 200.01 42  50.267 53.6 1000. 200. 0. 4000. 0.
i 4 200.03 42  50.4   53.4 1000. 200. 0. 4000. 0
i 4 200.02 44  50.533 53.2 1000. 200. 0. 4000. 0.
i 4 200.04 44  50.667 53.  1000. 200. 0. 4000. 0.
i 4 200.03 46  50.8   52.8 1000. 200. 0. 4000. 0.
i 4 200.01 46  50.933 52.6 1000. 200. 0. 4000. 0.
i 4 200.02 48  51.067 52.4 1000. 200. 0. 4000. 0.
i 4 200.02 48  51.2   52.2 1000. 200. 0. 4000. 0.
i 4 200.02 52  51.333 52.  1000. 200. 0. 4000. 0.
i 4 200.02 52  51.467 51.8 1000. 200. 0. 4000. 0

// P0p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14 p15
i 4 200.01 40. 50.    54.  600. 200. 1. 4000. 0.
i 4 200.02 40. 50.133 53.8 600. 200. 1. 4000. 0.
i 4 200.01 42  50.267 53.6 600. 200. 1. 4000. 0.
i 4 200.03 42  50.4   53.4 600. 200. 1. 4000. 0
i 4 200.02 44  50.533 53.2 600. 200. 1. 4000. 0.
i 4 200.04 44  50.667 53.  600. 200. 1. 4000. 0.
i 4 200.03 46  50.8   52.8 600. 200. 1. 4000. 0.
i 4 200.01 46  50.933 52.6 600. 200. 1. 4000. 0.
i 4 200.02 48  51.067 52.4 600. 200. 1. 4000. 0.
i 4 200.02 48  51.2   52.2 600. 200. 1. 4000. 0.
i 4 200.02 52  51.333 52.  600. 200. 1. 4000. 0.
i 4 200.02 52  51.467 51.8 600. 200. 1. 4000. 0

//sound that begins like pulse and finish like sound
i 5     245  58     50   300   200 5000   1000 1
i 5     .    .      51.5 300   200 5000   1000 .
i 5     .    .      53   300   200 5000   1000 .
i 5     .    .      54.5 300   200 5000   1000 .
i 5     .    .      55.5 300   200 5000   1000 .
i 5     .    .      56   300   200 5000   1000 .

i 5 245 58. 50.5 500 200 5000 1000 -1
i 5 .   .   52   500 200 5000 1000 .
i 5 .   .   53.5 500 200 5000 1000 .
i 5 .   .   54   500 200 5000 1000 .
i 5 .   .   55   500 200 5000 1000 .
i 5 .   .   55.5 500 200 5000 1000 .

i 98  262 50
i 100 262 50
i 99  0.  350
</CsScore>
</CsoundSynthesizer>
