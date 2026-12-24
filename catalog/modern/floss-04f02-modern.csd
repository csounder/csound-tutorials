<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04f02-modern.csd: Vowels from FOF
// Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, -7, 600, 10922, 400, 10922, 250, 10924, 350)  // FREQ
Tab2@global:i = ftgen(2, 0, 32768, -7, 1040, 10922, 1620, 10922, 1750, 10924, 600)  // FREQ
Tab3@global:i = ftgen(3, 0, 32768, -7, 2250, 10922, 2400, 10922, 2600, 10924, 2400)  // FREQ
Tab4@global:i = ftgen(4, 0, 32768, -7, 2450, 10922, 2800, 10922, 3050, 10924, 2675)  // FREQ
Tab5@global:i = ftgen(5, 0, 32768, -7, 2750, 10922, 3100, 10922, 3340, 10924, 2950)  // FREQ
Tab6@global:i = ftgen(6, 0, 32768, -7, 0, 10922, 0, 10922, 0, 10924, 0)  // dB
Tab7@global:i = ftgen(7, 0, 32768, -7, -7, 10922, -12, 10922, -30, 10924, -20)  // dB
Tab8@global:i = ftgen(8, 0, 32768, -7, -9, 10922, -9, 10922, -16, 10924, -32)  // dB
Tab9@global:i = ftgen(9, 0, 32768, -7, -9, 10922, -12, 10922, -22, 10924, -28)  // dB
Tab10@global:i = ftgen(10, 0, 32768, -7, -20, 10922, -18, 10922, -28, 10924, -36)  // dB
Tab11@global:i = ftgen(11, 0, 32768, -7, 60, 10922, 40, 10922, 60, 10924, 40)  // BAND WIDTH
Tab12@global:i = ftgen(12, 0, 32768, -7, 70, 10922, 80, 10922, 90, 10924, 80)  // BAND WIDTH
Tab13@global:i = ftgen(13, 0, 32768, -7, 110, 10922, 100, 10922, 100, 10924, 100)  // BAND WIDTH
Tab14@global:i = ftgen(14, 0, 32768, -7, 120, 10922, 120, 10922, 120, 10924, 120)  // BAND WIDTH
Tab15@global:i = ftgen(15, 0, 32768, -7, 130, 10922, 120, 10922, 120, 10924, 120)  // BAND WIDTH
Tab16@global:i = ftgen(16, 0, 32768, -7, 650, 8192, 400, 8192, 290, 8192, 400, 8192, 350)  // FREQ
Tab17@global:i = ftgen(17, 0, 32768, -7, 1080, 8192, 1700, 8192, 1870, 8192, 800, 8192, 600)  // FREQ
Tab18@global:i = ftgen(18, 0, 32768, -7, 2650, 8192, 2600, 8192, 2800, 8192, 2600, 8192, 2700)  // FREQ
Tab19@global:i = ftgen(19, 0, 32768, -7, 2900, 8192, 3200, 8192, 3250, 8192, 2800, 8192, 2900)  // FREQ
Tab20@global:i = ftgen(20, 0, 32768, -7, 3250, 8192, 3580, 8192, 3540, 8192, 3000, 8192, 3300)  // FREQ
Tab21@global:i = ftgen(21, 0, 32768, -7, 0, 8192, 0, 8192, 0, 8192, 0, 8192, 0)  // dB
Tab22@global:i = ftgen(22, 0, 32768, -7, -6, 8192, -14, 8192, -15, 8192, -10, 8192, -20)  // dB
Tab23@global:i = ftgen(23, 0, 32768, -7, -7, 8192, -12, 8192, -18, 8192, -12, 8192, -17)  // dB
Tab24@global:i = ftgen(24, 0, 32768, -7, -8, 8192, -14, 8192, -20, 8192, -12, 8192, -14)  // dB
Tab25@global:i = ftgen(25, 0, 32768, -7, -22, 8192, -20, 8192, -30, 8192, -26, 8192, -26)  // dB
Tab26@global:i = ftgen(26, 0, 32768, -7, 80, 8192, 70, 8192, 40, 8192, 40, 8192, 40)  // BAND WIDTH
Tab27@global:i = ftgen(27, 0, 32768, -7, 90, 8192, 80, 8192, 90, 8192, 80, 8192, 60)  // BAND WIDTH
Tab28@global:i = ftgen(28, 0, 32768, -7, 120, 8192, 100, 8192, 100, 8192, 100, 8192, 100)  // BAND WIDTH
Tab29@global:i = ftgen(29, 0, 32768, -7, 130, 8192, 120, 8192, 120, 8192, 120, 8192, 120)  // BAND WIDTH
Tab30@global:i = ftgen(30, 0, 32768, -7, 140, 8192, 120, 8192, 120, 8192, 120, 8192, 120)  // BAND WIDTH
Tab31@global:i = ftgen(31, 0, 32768, -7, 660, 8192, 440, 8192, 270, 8192, 430, 8192, 370)  // FREQ
Tab32@global:i = ftgen(32, 0, 32768, -7, 1120, 8192, 1800, 8192, 1850, 8192, 820, 8192, 630)  // FREQ
Tab33@global:i = ftgen(33, 0, 32768, -7, 2750, 8192, 2700, 8192, 2900, 8192, 2700, 8192, 2750)  // FREQ
Tab34@global:i = ftgen(34, 0, 32768, -7, 3000, 8192, 3000, 8192, 3350, 8192, 3000, 8192, 3000)  // FREQ
Tab35@global:i = ftgen(35, 0, 32768, -7, 3350, 8192, 3300, 8192, 3590, 8192, 3300, 8192, 3400)  // FREQ
Tab36@global:i = ftgen(36, 0, 32768, -7, 0, 8192, 0, 8192, 0, 8192, 0, 8192, 0)  // dB
Tab37@global:i = ftgen(37, 0, 32768, -7, -6, 8192, -14, 8192, -24, 8192, -10, 8192, -20)  // dB
Tab38@global:i = ftgen(38, 0, 32768, -7, -23, 8192, -18, 8192, -24, 8192, -26, 8192, -23)  // dB
Tab39@global:i = ftgen(39, 0, 32768, -7, -24, 8192, -20, 8192, -36, 8192, -22, 8192, -30)  // dB
Tab40@global:i = ftgen(40, 0, 32768, -7, -38, 8192, -20, 8192, -36, 8192, -34, 8192, -30)  // dB
Tab41@global:i = ftgen(41, 0, 32768, -7, 80, 8192, 70, 8192, 40, 8192, 40, 8192, 40)  // BAND WIDTH
Tab42@global:i = ftgen(42, 0, 32768, -7, 90, 8192, 80, 8192, 90, 8192, 80, 8192, 60)  // BAND WIDTH
Tab43@global:i = ftgen(43, 0, 32768, -7, 120, 8192, 100, 8192, 100, 8192, 100, 8192, 100)  // BAND WIDTH
Tab44@global:i = ftgen(44, 0, 32768, -7, 130, 8192, 120, 8192, 120, 8192, 120, 8192, 120)  // BAND WIDTH
Tab45@global:i = ftgen(45, 0, 32768, -7, 140, 8192, 120, 8192, 120, 8192, 120, 8192, 120)  // BAND WIDTH
Tab46@global:i = ftgen(46, 0, 32768, -7, 800, 8192, 400, 8192, 350, 8192, 450, 8192, 325)  // FREQ
Tab47@global:i = ftgen(47, 0, 32768, -7, 1150, 8192, 1600, 8192, 1700, 8192, 800, 8192, 700)  // FREQ
Tab48@global:i = ftgen(48, 0, 32768, -7, 2800, 8192, 2700, 8192, 2700, 8192, 2830, 8192, 2530)  // FREQ
Tab49@global:i = ftgen(49, 0, 32768, -7, 3500, 8192, 3300, 8192, 3700, 8192, 3500, 8192, 2500)  // FREQ
Tab50@global:i = ftgen(50, 0, 32768, -7, 4950, 8192, 4950, 8192, 4950, 8192, 4950, 8192, 4950)  // FREQ
Tab51@global:i = ftgen(51, 0, 32768, -7, 0, 8192, 0, 8192, 0, 8192, 0, 8192, 0)  // dB
Tab52@global:i = ftgen(52, 0, 32768, -7, -4, 8192, -24, 8192, -20, 8192, -9, 8192, -12)  // dB
Tab53@global:i = ftgen(53, 0, 32768, -7, -20, 8192, -30, 8192, -30, 8192, -16, 8192, -30)  // dB
Tab54@global:i = ftgen(54, 0, 32768, -7, -36, 8192, -35, 8192, -36, 8192, -28, 8192, -40)  // dB
Tab55@global:i = ftgen(55, 0, 32768, -7, -60, 8192, -60, 8192, -60, 8192, -55, 8192, -64)  // dB
Tab56@global:i = ftgen(56, 0, 32768, -7, 50, 8192, 60, 8192, 50, 8192, 70, 8192, 50)  // BAND WIDTH
Tab57@global:i = ftgen(57, 0, 32768, -7, 60, 8192, 80, 8192, 100, 8192, 80, 8192, 60)  // BAND WIDTH
Tab58@global:i = ftgen(58, 0, 32768, -7, 170, 8192, 120, 8192, 120, 8192, 100, 8192, 170)  // BAND WIDTH
Tab59@global:i = ftgen(59, 0, 32768, -7, 180, 8192, 150, 8192, 150, 8192, 130, 8192, 180)  // BAND WIDTH
Tab60@global:i = ftgen(60, 0, 32768, -7, 200, 8192, 200, 8192, 200, 8192, 135, 8192, 200)  // BAND WIDTH
Tab61@global:i = ftgen(61, 0, 32768, -7, 800, 8192, 350, 8192, 270, 8192, 450, 8192, 325)  // FREQ
Tab62@global:i = ftgen(62, 0, 32768, -7, 1150, 8192, 2000, 8192, 2140, 8192, 800, 8192, 700)  // FREQ
Tab63@global:i = ftgen(63, 0, 32768, -7, 2900, 8192, 2800, 8192, 2950, 8192, 2830, 8192, 2700)  // FREQ
Tab64@global:i = ftgen(64, 0, 32768, -7, 3900, 8192, 3600, 8192, 3900, 8192, 3800, 8192, 3800)  // FREQ
Tab65@global:i = ftgen(65, 0, 32768, -7, 4950, 8192, 4950, 8192, 4950, 8192, 4950, 8192, 4950)  // FREQ
Tab66@global:i = ftgen(66, 0, 32768, -7, 0, 8192, 0, 8192, 0, 8192, 0, 8192, 0)  // dB
Tab67@global:i = ftgen(67, 0, 32768, -7, -6, 8192, -20, 8192, -12, 8192, -11, 8192, -16)  // dB
Tab68@global:i = ftgen(68, 0, 32768, -7, -32, 8192, -15, 8192, -26, 8192, -22, 8192, -35)  // dB
Tab69@global:i = ftgen(69, 0, 32768, -7, -20, 8192, -40, 8192, -26, 8192, -22, 8192, -40)  // dB
Tab70@global:i = ftgen(70, 0, 32768, -7, -50, 8192, -56, 8192, -44, 8192, -50, 8192, -60)  // dB
Tab71@global:i = ftgen(71, 0, 32768, -7, 80, 8192, 60, 8192, 60, 8192, 70, 8192, 50)  // BAND WIDTH
Tab72@global:i = ftgen(72, 0, 32768, -7, 90, 8192, 90, 8192, 90, 8192, 80, 8192, 60)  // BAND WIDTH
Tab73@global:i = ftgen(73, 0, 32768, -7, 120, 8192, 100, 8192, 100, 8192, 100, 8192, 170)  // BAND WIDTH
Tab74@global:i = ftgen(74, 0, 32768, -7, 130, 8192, 150, 8192, 120, 8192, 130, 8192, 180)  // BAND WIDTH
Tab75@global:i = ftgen(75, 0, 32768, -7, 140, 8192, 200, 8192, 120, 8192, 135, 8192, 200)  // BAND WIDTH
Tab101@global:i = ftgen(101, 0, 4096, 10, 1)  // SINE WAVE
Tab102@global:i = ftgen(102, 0, 1024, 19, 0.5, 0.5, 270, 0.5)  // EXPONENTIAL CURVE USED TO DEFINE THE ENVELOPE SHAPE OF FOF PULSES

// example by Iain McCurdy

instr 1
  Fund:k = expon:k(p4, p3, p5)                 // fundemental
  Vow:k = line:k(p6, p3, p7)                   // vowel select
  kBW:k = line:k(p8, p3, p9)                   // bandwidth factor
  iVoice:i = p10                               // voice select

  // read formant cutoff frequenies from tables
  kForm1:k = table:k(Vow, 1 + (iVoice * 15), 1)
  kForm2:k = table:k(Vow, 2 + (iVoice * 15), 1)
  kForm3:k = table:k(Vow, 3 + (iVoice * 15), 1)
  kForm4:k = table:k(Vow, 4 + (iVoice * 15), 1)
  kForm5:k = table:k(Vow, 5 + (iVoice * 15), 1)
  // read formant intensity values from tables
  DB1:k = table:k(Vow, 6 + (iVoice * 15), 1)
  DB2:k = table:k(Vow, 7 + (iVoice * 15), 1)
  DB3:k = table:k(Vow, 8 + (iVoice * 15), 1)
  DB4:k = table:k(Vow, 9 + (iVoice * 15), 1)
  DB5:k = table:k(Vow, 10 + (iVoice * 15), 1)
  // read formant bandwidths from tables
  BW1:k = table:k(Vow, 11 + (iVoice * 15), 1)
  BW2:k = table:k(Vow, 12 + (iVoice * 15), 1)
  BW3:k = table:k(Vow, 13 + (iVoice * 15), 1)
  BW4:k = table:k(Vow, 14 + (iVoice * 15), 1)
  BW5:k = table:k(Vow, 15 + (iVoice * 15), 1)
  // create resonant formants byt filtering source sound
  oct:k = 1
  aForm1:a = fof(ampdb(DB1), Fund, kForm1, 0, BW1, 0.003, 0.02, 0.007, 1000, 101, 102, 3600)
  aForm2:a = fof(ampdb(DB2), Fund, kForm2, 0, BW2, 0.003, 0.02, 0.007, 1000, 101, 102, 3600)
  aForm3:a = fof(ampdb(DB3), Fund, kForm3, 0, BW3, 0.003, 0.02, 0.007, 1000, 101, 102, 3600)
  aForm4:a = fof(ampdb(DB4), Fund, kForm4, 0, BW4, 0.003, 0.02, 0.007, 1000, 101, 102, 3600)
  aForm5:a = fof(ampdb(DB5), Fund, kForm5, 0, BW5, 0.003, 0.02, 0.007, 1000, 101, 102, 3600)

  // formants are mixed and multiplied both by intensity values derived from tables and by the on-screen gain controls for each formant
  Mix:a = sum:a(aForm1, aForm2, aForm3, aForm4, aForm5)
  Env:k = linseg:k(0, 3, 1, p3 - 6, 1, 3, 0)   // an amplitude envelope
  outs (Mix * Env) * 0.39, (Mix * Env) * 0.39  // send audio to outputs
endin
</CsInstruments>
<CsScore>
// Function tables storing formant data for each of the five voice types represented
// BASS
// TENOR
// COUNTER TENOR
// ALTO
// SOPRANO

// p4 = fundamental begin value (c.p.s.)
// p5 = fundamental end value
// p6 = vowel begin value (0 - 1 : a e i o u)
// p7 = vowel end value
// p8 = bandwidth factor begin (suggested range 0 - 2)
// p9 = bandwidth factor end
// p10 = voice (0=bass; 1=tenor; 2=counter_tenor; 3=alto; 4=soprano)

//p1 p2 p3 p4  p5  p6 p7 p8  p9 p10
i 1  0  10 50  100 0  1  2   0  0
i 1  8  .  78  77  1  0  1   0  1
i 1  16 .  150 118 0  1  1   0  2
i 1  24 .  200 220 1  0  0.2 0  3
i 1  32 .  400 800 0  1  0.2 0  4
e
</CsScore>
</CsoundSynthesizer>
