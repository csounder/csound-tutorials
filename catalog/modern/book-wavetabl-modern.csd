<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-wavetabl-modern.csd: Eight Ways to Use a Table
// Jon Christopher Nelson. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // 8192 point sine for use with
Tab2@global:i = ftgen(2, 0, 8192, 9, 1, 1, 90)  // 8192 point cosine for use with
Tab3@global:i = ftgen(3, 0, 513, 10, 1, 0, .333, 0, .2, 0, .143, 0, .111, 0, .0909, 0, .077, 0, .0666, 0, .0588, 0, .0526)
Tab4@global:i = ftgen(4, 0, 513, 10, 1, .5, .333, .25, .2, .166, .143, .125, .111, .1, .0909, .0833, .077, .071, .0666, .0625)  // .0588 .055 .0526 .05
Tab5@global:i = ftgen(5, 0, 513, 9, 1, 1, 0, 3, .111, 180, 5, .04, 0, 7, .0204, 180, 9, .01234, 0, 11, .00826, 180, 13, .005917, 0)
Tab6@global:i = ftgen(6, 0, 1024, 9, 1, 1, 0, 1.5, .5, 0, 2.01, .33, 0, 4.078, .25, 0)  // rather discontinuous
Tab7@global:i = ftgen(7, 0, 1024, 9, 1, 1, 0, 2.1, .9, 0, 3.2, .8, 0, 4.3, .7, 0, 5.4, .6, 0, 6.5, .5, 0, 7.6, .4, 0, 8.7, .3, 0, 9.8, .2, 0, 10.9)  // .1 0 12 .1 0 ;also discontinuous
Tab8@global:i = ftgen(8, 0, 1024, 9, 1, 1, 0, 2.1, 1, 0, 3.2, 1, 0, 4.3, 1, 0, 5.4, 1, 0, 6.5, 1, 0, 7.6, 1, 0, 8.7, 1, 0, 9.8, 1, 0, 10.9, 1, 0, 12)  // 1 0 ; not too bad--the fund and 12th harmonic being full strength
Tab20@global:i = ftgen(20, 0, 1024, 11, 20)  // buzz with 20 harmonics
Tab21@global:i = ftgen(21, 0, 1024, 11, 20, 1, .9)  // gbuzz with 20 harmonics, amp coefficient .9
Tab22@global:i = ftgen(22, 0, 1024, 11, 20, 1, .75)  // gbuzz with 20 harmonics, amp coefficient .75
Tab23@global:i = ftgen(23, 0, 1024, 11, 20, 1, .5)  // gbuzz with 20 harmonics, amp coefficient .5
Tab24@global:i = ftgen(24, 0, 1024, 11, 20, 1, .33)  // gbuzz with 20 harmonics, amp coefficient .33
Tab25@global:i = ftgen(25, 0, 1024, 11, 20, 1, .25)  // gbuzz with 20 harmonics, amp coefficient .25
Tab30@global:i = ftgen(30, 0, 262144, 1, "oboe.aif", 0, 4, 1)  // GEN 1 to read soundin.11 into a table
Tab40@global:i = ftgen(40, 0, 1024, -12, 1)  // Bessel function--defined from 0 to 1
Tab41@global:i = ftgen(41, 0, 1024, -12, 10)  // Bessel function--defined from 0 to 10
Tab42@global:i = ftgen(42, 0, 1024, -12, 20)  // Bessel function--defined from 0 to 20
Tab43@global:i = ftgen(43, 0, 1024, -12, 30)  // Bessel function--defined from 0 to 30
Tab44@global:i = ftgen(44, 0, 1024, -12, 40)  // Bessel function--defined from 0 to 40
Tab45@global:i = ftgen(45, 0, 1024, -12, 50)  // Bessel function--defined from 0 to 50
Tab46@global:i = ftgen(46, 0, 1024, -12, 75)  // Bessel function--defined from 0 to 75
Tab47@global:i = ftgen(47, 0, 1024, -12, 150)  // Bessel function--defined from 0 to 150
Tab48@global:i = ftgen(48, 0, 1024, -12, 2000)  // Bessel function--defined from 0 to 2000
Tab49@global:i = ftgen(49, 0, 1024, -12, 25000)  // Bessel function--defined from 0 to 25000
Tab50@global:i = ftgen(50, 0, 1024, 13, 1, 1, 0, 5, 0, 3, 0, 1)
Tab51@global:i = ftgen(51, 0, 1024, 13, 1, 1, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10)
Tab52@global:i = ftgen(52, 0, 1024, 13, 1, 1, 0, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1)  // 53 and 54 are redundant
Tab53@global:i = ftgen(53, 0, 1024, 13, 1, 1, 0, 1, .1, .9, .2, .8, .3, .7, .4, .6, .5)
Tab54@global:i = ftgen(54, 0, 1024, 13, 1, 1, 0, 1, .9, .8, .7, .6, .5, .4, .3, .2, .1)
Tab55@global:i = ftgen(55, 0, 1024, 13, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)
Tab56@global:i = ftgen(56, 0, 1024, 13, 1, 1, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 1)
Tab57@global:i = ftgen(57, 0, 1024, 13, 1, 1, 0, 1, 0, .333, 0, .2, 0, .143, 0, .111, 0, .0909, 0, .077)
Tab58@global:i = ftgen(58, 0, 1024, 13, 1, 1, 0, 5, 0, .111, 0, .04, 0, .0204, 0, .01234, 0, .00826, 0, .005917)
Tab59@global:i = ftgen(59, 0, 1024, 13, 1, 1, 0, 1, 1, 0, 1, 1, 0, 1, 1, 0, 1, 1)
Tab60@global:i = ftgen(60, 0, 1024, 13, 1, 1, 0, 5, 0, 3, 0, 1)
Tab61@global:i = ftgen(61, 0, 1024, 14, 1, 1, 0, 5, 0, 3, 0, 1)
Tab62@global:i = ftgen(62, 0, 1024, 13, 1, 1, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10)
Tab63@global:i = ftgen(63, 0, 1024, 14, 1, 1, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10)
Tab64@global:i = ftgen(64, 0, 1024, 13, 1, 1, 0, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1)
Tab65@global:i = ftgen(65, 0, 1024, 14, 1, 1, 0, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1)
Tab66@global:i = ftgen(66, 0, 1024, 13, 1, 1, 0, 1, .1, .9, .2, .8, .3, .7, .4, .6, .5)
Tab67@global:i = ftgen(67, 0, 1024, 14, 1, 1, 0, 1, .1, .9, .2, .8, .3, .7, .4, .6, .5)
Tab68@global:i = ftgen(68, 0, 1024, -7, -1, 1024, 1)  // for use with waveshaping -7=no normalizing
Tab69@global:i = ftgen(69, 0, 1024, -7, -1, 400, -1, 224, 1, 400, 1)  // waveshaping
Tab70@global:i = ftgen(70, 0, 1024, 13, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)  // 31 h
Tab71@global:i = ftgen(71, 0, 1024, 13, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)  // 15 h
Tab72@global:i = ftgen(72, 0, 1024, 13, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)  // 20 h
Tab73@global:i = ftgen(73, 0, 1024, 13, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)  // 25 h
Tab100@global:i = ftgen(100, 0, 1024, 3, -1, 1, 1, 1, 1, 1, 1, 1, 1, 1)
Tab101@global:i = ftgen(101, 0, 1024, 3, -1, 1, 1, 0, .8, 0, .6, 0, .4, 0, .2)
Tab102@global:i = ftgen(102, 0, 1024, 3, -1, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1)  // similar to one of the GEN 13 ones
Tab103@global:i = ftgen(103, 0, 1024, 3, -1, 1, 1, .9, .8, .7, .6, .5, .4, .3, .2, .1)
Tab104@global:i = ftgen(104, 0, 1024, 3, -1, 1, 1, 13, -4, 1, 1)  // gentle slope, almost linear
Tab105@global:i = ftgen(105, 0, 1024, 3, -1, 1, -3, 2, -1, 1, 0, 5)  // a lot of third partial
Tab106@global:i = ftgen(106, 0, 1024, 3, -1, 1, 0, 0, 0, 0, 1)  // sounds up an octave
Tab107@global:i = ftgen(107, 0, 1024, 3, -1, 1, 2, -1, 1, -1, 1, -1, 1, -1)  // more of a backwards shape
Tab120@global:i = ftgen(120, 0, 1024, 15, 1, 1, 0, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0)
Tab122@global:i = ftgen(122, 0, 1024, 15, 1, 1, 0, 0, 1, 0, 1, 180, 1, 0, 1, 180, 1, 0, 1, 180, 1, 0, 1, 180, 1, 0, 1, 180)
Tab124@global:i = ftgen(124, 0, 1024, 15, 1, 1, 0, 0, 1, 0, 1, 90, 1, 180, 1, 270, 1, 0, 1, 90, 1, 180, 1, 270, 1, 0, 1, 90)
Tab126@global:i = ftgen(126, 0, 1024, 15, 1, 1, 0, 0, 1, 0, 1, 45, 1, 315, 1, 90, 1, 270, 1, 135, 1, 225, 1, 180, 1, 0, 1, 180)
Tab128@global:i = ftgen(128, 0, 1024, 15, 1, 1, 0, 0, 1, 0, 1, 10, 1, 20, 1, 30, 1, 40, 1, 50, 1, 60, 1, 70, 1, 80, 1, 90)
Tab130@global:i = ftgen(130, 0, 1024, 15, 1, 1, 0, 0, 1, 0, 4, 0, 7, 0, 2, 0, 3, 0, 1, 90, 10, 0, 6, 0, 1, 0)

instr 1                                           // simple oscillator to demonstrate different wave shapes
  // soundin at A440   p4=function table number

  env:k = linseg:k(0, 0.05, 20000, p3 - 0.1, 15000, 0.05, 0) // envelope
  a1:a = oscil:a(env, 86, p4)
  outall a1 / 42010
endin

instr 2                                           // simple oscillator that uses GEN 11 (pulse trains) to get foldover
  // as the harmonics rise above the nyquist frequency

  sweep:k = line:k(100, p3, 15000)
  env:k = linseg:k(0, 0.05, 20000, p3 - 0.1, 20000, 0.05, 0) // envelope
  a1:a = oscil:a(env, sweep, p4)
  outall a1 / 42010
endin

// instr 10  ;simple waveshaping instrument (uses GEN 3, 13-15)
// > I only really know about the ones in the K2k. These basically consist
// > of a table  containing four cycles of a  sine wave. The  input signal
// > gets multiplied by a  gain factor (which  Kurtzweil call  the  adjust
// > ammount) and the resulting number becomes the index to  look up in the
// > table to get the output value. So with a perfect saw wave with a range
// > from -1 to +1 as input, and      an adjust ammount  of 0.25 you get a sine
// > wave out. For an adjust ammount of 0.5 you'd get a sine wave an octave
// > higher etc. For intermediate values (and inputs other than saw waves)
// > you   get interestingly distorted  waveforms.  When  you modulate the
// > adjust ammount you get wierd sweeping effects which sort of sound like
// > alien filter      sweeps. If  you set things  up right  you can get PPGish
// > sounds like bowing  noises etc. Have you  heard `Wind Power' by Thomas
// > Dolby? Not done with waveshapers but a very similar sound.
// Heres a .orc and .sco that do the stuff, not EXACTLY as described above, but ;near enough:

instr 15                                          // p4=PCH p5-6=sweepstart-end
  freq:i = cpspch(p4)
  ia:i = p5                                       // sweep start
  ib:i = p6                                       // sweep end
  mpenv:a = linen:a(20000, 0.01, p3, 0.02)        // click preventing env

  // sweep "adjust" function this is a bit extreme, more subtle variations would
  // probably make more gently varying sounds

  sweep:a = expseg:a(ia, p3 / 2, ib, p3 / 2, ia)  // OR TRY ASWEEP LINE ia,p3,ib
  ain:a = oscil:a(1, freq, 2)                     // signal input to shaper
  sig:a = tablei:a((ain * sweep), 1, 1, 0.5)      // lookup output
  outall (sig * mpenv) / 42010
endin

// f1 0 1024 10 0 0 0 1                       ; four sinewaves
// f2  0   257   7   0   256   1              ; saw input note only 0 to 1, not as described in text
// i15       0     2  9.05   .4    .99
// e

instr 16                                          // waveshaping with chebyshevs p4=PCH p5=amp p6=chebyfn#
  i1:i = cpspch(p4)
  k1:k = line:k(0, p3, 0.5)
  a1:a = oscili:a(k1, i1, 1)
  a2:a = tablei:a(a1, p6, 1, 0.5)                 // tables a1 to Fn13, others normalize
  a3:a = balance(a2, a1)                          // this balances a2'S amp to the amp level of a1
  k10:k = expseg:k(0.0001, p3 / 20, p5, 0.85 * p3, p5 * 0.8, p3 / 10, 0.0001) // amp env
  a1 = a3 * k10
  outall a1 / 42010
endin

instr 19                                          // phase quadrature instrument p4=PCH p5=amp p6=chebyfn#

  i1:i = cpspch(p4)
  i2:i = p6 + 1
  k1:k = line:k(0, p3, 0.5)
  a1:a = oscili:a(k1, i1, 2)                      // f2=cosine wave
  a2:a = tablei:a(a1, p6, 1, 0.5)                 // tables a1 to GEN 13, others normalize
  a3:a = tablei:a(a1, i2, 1, 0.5)                 // tables a1 to GEN 14, others normalize
  a4:a = oscili:a(k1, i1, 1)                      // f1=sine wave
  a5:a = a3 * a4
  a6:a = a5 + a2
  k10:k = expseg:k(0.0001, p3 / 20, p5, 0.85 * p3, p5 * 0.8, p3 / 10, 0.0001) // amp env
  final:a = a6 * k10
  outall final / 42010
endin

// instr 20            ; FM (USES GEN 12 BESSEL FUNCTIONS)

instr 30                                          // phasor/table to attempt to read GEN 1 files without loscil
  // p4=soundfile length (in samples)Ñuse sndinfo to calculate
  // p5=desired amp (can use since GEN 1 normalizes the file
  // to a range -1 to +1)

  dur:i = p4 / sr
  phcps:i = (1 / dur) * dur / p3
  // samp length/sr=dur of samp, 1/dur=CPS at no transposition
  // idur/p3 (DESIRED DURATION)=FACTOR TO MULTIPLY WITH
  aph:a = phasor:a(phcps)                         // phases 0-1 at desired rate
  aph = aph * p4                                  // now counts 0-ilen at desired rate
  a1:a = tablei:a(aph, 30)                        // can only table power-of-two size tables
  // cannot use GEN 1 table length 0Ñwon't be able to table
  env:k = linseg:k(0, 0.05, p5, p3 - 0.1, p5, 0.05, 0)
  a2:a = a1 * env
  outall a2 / 42010
endin

instr 31                                          // phasor/table to attempt to read GEN 1 files without loscil
  // p4=soundfile length (in seconds)
  // p5=desired amp (can use since GEN 1 normalizes the file
  // to a range -1 to +1)

  len:i = p4 * 44100
  a1:a = line:a(len, p3, 1)                       // 1 TO ilen=FORWARD, ilen TO 1=BACKWARD
  // try adding an oscillator to the line!
  a2:a = tablei:a(a1, 30)                         // can only table power-of-two size tables
  // cannot use GEN 1 table length 0Ñwon't be able to table
  env:k = linseg:k(0, 0.05, p5, p3 - 0.1, p5, 0.05, 0)
  a3:a = a2 * env
  outall a3 / 42010
endin

instr 32                                          // phasor/table to attempt to read GEN 1 files without loscil
  // p4=soundfile length (in seconds)
  // p5=desired amp (can use since GEN 1 normalizes the file
  // to a range -1 to +1)

  len:i = p4 * 44100
  env1:k = linseg:k(0, 0.05, 1, p3 - 0.1, 1, 0.05, 0)
  a1:a = line:a(len, p3, 1)                       // 1 TO ilen=FORWARD, ilen TO 1=BACKWARD
  add:a = oscili:a(10, 5, 1)                      // can do FM with a soundin nowñan
  // alternative to doing FM by adding an oscil to the kcps of loscil!!
  a1 = a1 + (add * env1)
  a2:a = tablei:a(a1, 30)                         // can only table power-of-two size tables
  // cannot use GEN 1 table length 0Ñwon't be able to table
  env:k = linseg:k(0, 0.05, p5, p3 - 0.1, p5, 0.05, 0)
  a3:a = a2 * env
  outall a3 / 42010
endin
</CsInstruments>
<CsScore>
// square waveÑodd harmonics (through 19th) at a strength of 1/harmonic#

// sawtooth waveÑall harmonics (through 20th) at a strength of 1/harmonic#

// triangle waveÑodd harmonics at a strength of 1/harmonic#squared with
// alternating phases of 0 180 0 180. . .

// makes it relatively smooth at the end

i 30 0 10 154350 9000
i 30 1 9  154350 9000
i 30 2 8  154350 9000
i 30 3 7  154350 9000
i 30 4 6  154350 9000
i 30 5 5  154350 9000
i 30 6 4  154350 9000
i 30 7 3  154350 9000
i 30 8 2  154350 9000
i 30 9 1  154350 9000
s
i 31 0   11   3.5 5000
i 31 .5  10.5 3.5 5000
i 31 1   10   3.5 5000
i 31 1.5 9.5  3.5 5000
i 31 2   9    3.5 5000
i 31 2.5 8.5  3.5 5000
i 31 3   8    3.5 5000
i 31 3.5 7.5  3.5 5000
i 31 4   7    3.5 5000
i 31 4.5 6.5  3.5 5000
i 31 5   6    3.5 5000
i 31 5.5 5.5  3.5 5000
i 31 6   5    3.5 5000
i 31 6.5 4.5  3.5 5000
i 31 7   4    3.5 5000
i 31 7.5 3.5  3.5 5000
i 31 8   3    3.5 5000
i 31 8.5 2.5  3.5 5000
i 31 9   2    3.5 5000
i 31 9.5 1.5  3.5 5000
s
i 32 0 11 3.5 5000
s
i 32 0 10.5 3.5 5000
s
i 32 0 10 3.5 5000
s
i 32 0 9.5 3.5 5000
s
i 32 0 9 3.5 5000
s
i 32 0 8.5 3.5 5000
s
i 32 0 8 3.5 5000
s
i 32 0 7.5 3.5 5000
s
i 32 0 7 3.5 5000
s
i 32 0 6.5 3.5 5000
s
i 32 0 6 3.5 5000
s
i 32 0 5.5 3.5 5000
s
i 32 0 5 3.5 5000
s
i 32 0 4.5 3.5 5000
s
i 32 0 4 3.5 5000
s
i 32 0 3.5 3.5 5000
s
i 32 0 3 3.5 5000
s
i 32 0 2.5 3.5 5000
s
i 32 0 2 3.5 5000
s
i 32 0 1.5 3.5 5000

TEST MORE GEN 13s WITH +,+,-,+,+,+,-,+ +,+,+,-,+,+,+,-,+,+,+,-,+,+,+,-,
AND +,+,-,-,+,+,-,-,+,+,-,-,+,+,-,-, (last one is signification)

// when the values are all in phase the second table is flat

i 16 0 5 7.00 20000 65
i 16 + 5 7.00 20000 66
i 16 + 5 7.00 20000 67
s
i 1 0 2 6
i 1 2 2 7
i 1 4 2 8

i 2 2  5 20  // spikey, nice peaks in the + domain with o.k. curves
i 2 7  5 21  // gradually get less spikey, more bottom (- side), gentler slope
i 2 12 5 22
i 2 17 5 23
i 2 22 5 24
i 2 27 5 25
</CsScore>
</CsoundSynthesizer>
