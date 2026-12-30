<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-phillips-p38-modern.csd: P38
// Dave Phillips. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab10@global:i = ftgen(10, 0, 65536, 10, 1)
Tab11@global:i = ftgen(11, 0, 131072, 19, 1, 1, 270, 1)
Tab12@global:i = ftgen(12, 0, 4096, 6, 0, 64, 1, 448, 0)
Tab13@global:i = ftgen(13, 0, 4096, 6, 0, 128, 1, 384, 0)
Tab14@global:i = ftgen(14, 0, 8192, 5, 1, 1024, 100, 7168, 1)
Tab15@global:i = ftgen(15, 0, 8192, 5, 1, 2048, 100, 6144, 1)
Tab16@global:i = ftgen(16, 0, 8192, 5, 1, 6144, 100, 2048, 1)
Tab17@global:i = ftgen(17, 0, 8192, 5, 1, 1024, 100, 1024, 50, 6144, 1)
Tab18@global:i = ftgen(18, 0, 8192, 5, 1, 2048, 100, 1024, 50, 5120, 1)
Tab19@global:i = ftgen(19, 0, 8192, 5, 1, 3072, 100, 1024, 50, 4096, 1)
Tab20@global:i = ftgen(20, 0, 8192, 5, 1, 4096, 100, 1024, 50, 3072, 1)
Tab21@global:i = ftgen(21, 0, 8192, 19, 1, 1, 270, 1)
Tab22@global:i = ftgen(22, 0, 16384, 19, 1, 1, 260, 1)
Tab30@global:i = ftgen(30, 0, 32768, 9, 0.5, 1, 0)  // half sine wave
Tab31@global:i = ftgen(31, 0, 1024, 19, 0.5, 0.5, 270, 0.5)  // EXPONENTIAL CURVE USED TO DEFINE THE ENVELOPE SHAPE OF FOF PULSES
Tab32@global:i = ftgen(32, 0, 32768, -7, 600, 10922, 400, 10922, 250, 10924, 350)  // Freq
Tab33@global:i = ftgen(33, 0, 32768, -7, 1040, 10922, 1620, 10922, 1750, 10924, 600)
Tab34@global:i = ftgen(34, 0, 32768, -7, 2250, 10922, 2400, 10922, 2600, 10924, 2400)
Tab35@global:i = ftgen(35, 0, 32768, -7, 2450, 10922, 2800, 10922, 3050, 10924, 2675)
Tab36@global:i = ftgen(36, 0, 32768, -7, 2750, 10922, 3100, 10922, 3340, 10924, 2950)
Tab37@global:i = ftgen(37, 0, 32768, -7, 0, 10922, 0, 10922, 0, 10924, 0)  // Db
Tab38@global:i = ftgen(38, 0, 32768, -7, -7, 10922, -12, 10922, -30, 10924, -20)
Tab39@global:i = ftgen(39, 0, 32768, -7, -9, 10922, -9, 10922, -16, 10924, -32)
Tab40@global:i = ftgen(40, 0, 32768, -7, -9, 10922, -12, 10922, -22, 10924, -28)
Tab41@global:i = ftgen(41, 0, 32768, -7, -20, 10922, -18, 10922, -28, 10924, -36)
Tab42@global:i = ftgen(42, 0, 32768, -7, 60, 10922, 40, 10922, 60, 10924, 40)  // Bandwith
Tab43@global:i = ftgen(43, 0, 32768, -7, 70, 10922, 80, 10922, 90, 10924, 80)
Tab44@global:i = ftgen(44, 0, 32768, -7, 110, 10922, 100, 10922, 100, 10924, 100)
Tab45@global:i = ftgen(45, 0, 32768, -7, 120, 10922, 120, 10922, 120, 10924, 120)
Tab46@global:i = ftgen(46, 0, 32768, -7, 130, 10922, 120, 10922, 120, 10924, 120)
Tab47@global:i = ftgen(47, 0, 32768, -7, 650, 8192, 400, 8192, 290, 8192, 400, 8192, 350)  // Freq
Tab48@global:i = ftgen(48, 0, 32768, -7, 1080, 8192, 1700, 8192, 1870, 8192, 800, 8192, 600)
Tab49@global:i = ftgen(49, 0, 32768, -7, 2650, 8192, 2600, 8192, 2800, 8192, 2600, 8192, 2700)
Tab50@global:i = ftgen(50, 0, 32768, -7, 2900, 8192, 3200, 8192, 3250, 8192, 2800, 8192, 2900)
Tab51@global:i = ftgen(51, 0, 32768, -7, 3250, 8192, 3580, 8192, 3540, 8192, 3000, 8192, 3300)
Tab52@global:i = ftgen(52, 0, 32768, -7, 0, 8192, 0, 8192, 0, 8192, 0, 8192, 0)  // Db
Tab53@global:i = ftgen(53, 0, 32768, -7, -6, 8192, -14, 8192, -15, 8192, -10, 8192, -20)
Tab54@global:i = ftgen(54, 0, 32768, -7, -7, 8192, -12, 8192, -18, 8192, -12, 8192, -17)
Tab55@global:i = ftgen(55, 0, 32768, -7, -8, 8192, -14, 8192, -20, 8192, -12, 8192, -14)
Tab56@global:i = ftgen(56, 0, 32768, -7, -22, 8192, -20, 8192, -30, 8192, -26, 8192, -26)
Tab57@global:i = ftgen(57, 0, 32768, -7, 80, 8192, 70, 8192, 40, 8192, 40, 8192, 40)  // Bandwidth
Tab58@global:i = ftgen(58, 0, 32768, -7, 90, 8192, 80, 8192, 90, 8192, 80, 8192, 60)
Tab59@global:i = ftgen(59, 0, 32768, -7, 120, 8192, 100, 8192, 100, 8192, 100, 8192, 100)
Tab60@global:i = ftgen(60, 0, 32768, -7, 130, 8192, 120, 8192, 120, 8192, 120, 8192, 120)
Tab61@global:i = ftgen(61, 0, 32768, -7, 140, 8192, 120, 8192, 120, 8192, 120, 8192, 120)
Tab62@global:i = ftgen(62, 0, 32768, -7, 660, 8192, 440, 8192, 270, 8192, 430, 8192, 370)  // Freq
Tab63@global:i = ftgen(63, 0, 32768, -7, 1120, 8192, 1800, 8192, 1850, 8192, 820, 8192, 630)
Tab64@global:i = ftgen(64, 0, 32768, -7, 2750, 8192, 2700, 8192, 2900, 8192, 2700, 8192, 2750)
Tab65@global:i = ftgen(65, 0, 32768, -7, 3000, 8192, 3000, 8192, 3350, 8192, 3000, 8192, 3000)
Tab66@global:i = ftgen(66, 0, 32768, -7, 3350, 8192, 3300, 8192, 3590, 8192, 3300, 8192, 3400)
Tab67@global:i = ftgen(67, 0, 32768, -7, 0, 8192, 0, 8192, 0, 8192, 0, 8192, 0)  // Db
Tab68@global:i = ftgen(68, 0, 32768, -7, -6, 8192, -14, 8192, -24, 8192, -10, 8192, -20)
Tab69@global:i = ftgen(69, 0, 32768, -7, -23, 8192, -18, 8192, -24, 8192, -26, 8192, -23)
Tab70@global:i = ftgen(70, 0, 32768, -7, -24, 8192, -20, 8192, -36, 8192, -22, 8192, -30)
Tab71@global:i = ftgen(71, 0, 32768, -7, -38, 8192, -20, 8192, -36, 8192, -34, 8192, -30)
Tab72@global:i = ftgen(72, 0, 32768, -7, 80, 8192, 70, 8192, 40, 8192, 40, 8192, 40)  // Bandwidth
Tab73@global:i = ftgen(73, 0, 32768, -7, 90, 8192, 80, 8192, 90, 8192, 80, 8192, 60)
Tab74@global:i = ftgen(74, 0, 32768, -7, 120, 8192, 100, 8192, 100, 8192, 100, 8192, 100)
Tab75@global:i = ftgen(75, 0, 32768, -7, 130, 8192, 120, 8192, 120, 8192, 120, 8192, 120)
Tab76@global:i = ftgen(76, 0, 32768, -7, 140, 8192, 120, 8192, 120, 8192, 120, 8192, 120)
Tab77@global:i = ftgen(77, 0, 32768, -7, 800, 8192, 400, 8192, 350, 8192, 450, 8192, 325)  // Freq
Tab78@global:i = ftgen(78, 0, 32768, -7, 1150, 8192, 1600, 8192, 1700, 8192, 800, 8192, 700)
Tab79@global:i = ftgen(79, 0, 32768, -7, 2800, 8192, 2700, 8192, 2700, 8192, 2830, 8192, 2530)
Tab80@global:i = ftgen(80, 0, 32768, -7, 3500, 8192, 3300, 8192, 3700, 8192, 3500, 8192, 2500)
Tab81@global:i = ftgen(81, 0, 32768, -7, 4950, 8192, 4950, 8192, 4950, 8192, 4950, 8192, 4950)
Tab82@global:i = ftgen(82, 0, 32768, -7, 0, 8192, 0, 8192, 0, 8192, 0, 8192, 0)  // Db
Tab83@global:i = ftgen(83, 0, 32768, -7, -4, 8192, -24, 8192, -20, 8192, -9, 8192, -12)
Tab84@global:i = ftgen(84, 0, 32768, -7, -20, 8192, -30, 8192, -30, 8192, -16, 8192, -30)
Tab85@global:i = ftgen(85, 0, 32768, -7, -36, 8192, -35, 8192, -36, 8192, -28, 8192, -40)
Tab86@global:i = ftgen(86, 0, 32768, -7, -60, 8192, -60, 8192, -60, 8192, -55, 8192, -64)
Tab87@global:i = ftgen(87, 0, 32768, -7, 50, 8192, 60, 8192, 50, 8192, 70, 8192, 50)  // Bandwidth
Tab88@global:i = ftgen(88, 0, 32768, -7, 60, 8192, 80, 8192, 100, 8192, 80, 8192, 60)
Tab89@global:i = ftgen(89, 0, 32768, -7, 170, 8192, 120, 8192, 120, 8192, 100, 8192, 170)
Tab90@global:i = ftgen(90, 0, 32768, -7, 180, 8192, 150, 8192, 150, 8192, 130, 8192, 180)
Tab91@global:i = ftgen(91, 0, 32768, -7, 200, 8192, 200, 8192, 200, 8192, 135, 8192, 200)
Tab92@global:i = ftgen(92, 0, 32768, -7, 800, 8192, 350, 8192, 270, 8192, 450, 8192, 325)  // Freq
Tab93@global:i = ftgen(93, 0, 32768, -7, 1150, 8192, 2000, 8192, 2140, 8192, 800, 8192, 700)
Tab94@global:i = ftgen(94, 0, 32768, -7, 2900, 8192, 2800, 8192, 2950, 8192, 2830, 8192, 2700)
Tab95@global:i = ftgen(95, 0, 32768, -7, 3900, 8192, 3600, 8192, 3900, 8192, 3800, 8192, 3800)
Tab96@global:i = ftgen(96, 0, 32768, -7, 4950, 8192, 4950, 8192, 4950, 8192, 4950, 8192, 4950)
Tab97@global:i = ftgen(97, 0, 32768, -7, 0, 8192, 0, 8192, 0, 8192, 0, 8192, 0)
Tab98@global:i = ftgen(98, 0, 32768, -7, -6, 8192, -20, 8192, -12, 8192, -11, 8192, -16)
Tab99@global:i = ftgen(99, 0, 32768, -7, -32, 8192, -15, 8192, -26, 8192, -22, 8192, -35)
Tab100@global:i = ftgen(100, 0, 32768, -7, -20, 8192, -40, 8192, -26, 8192, -22, 8192, -40)
Tab101@global:i = ftgen(101, 0, 32768, -7, -50, 8192, -56, 8192, -44, 8192, -50, 8192, -60)
Tab102@global:i = ftgen(102, 0, 32768, -7, 80, 8192, 60, 8192, 60, 8192, 70, 8192, 50)  // Bandwidth
Tab103@global:i = ftgen(103, 0, 32768, -7, 90, 8192, 90, 8192, 90, 8192, 80, 8192, 60)
Tab104@global:i = ftgen(104, 0, 32768, -7, 120, 8192, 100, 8192, 100, 8192, 100, 8192, 170)
Tab105@global:i = ftgen(105, 0, 32768, -7, 130, 8192, 150, 8192, 120, 8192, 130, 8192, 180)
Tab106@global:i = ftgen(106, 0, 32768, -7, 140, 8192, 200, 8192, 120, 8192, 135, 8192, 200)
Tab107@global:i = ftgen(107, 0, 8192, 7, 0, 2788, 1, 1487, 0.332568788406033, 3917, 0)  // env Amp
Tab108@global:i = ftgen(108, 0, 8192, 7, 0, 3028, 1, 1480, 0.2362385161265557, 3684, 0)  // env filter
Tab116@global:i = ftgen(116, 0, 8192, 7, 0, 2788, 1, 1487, 0.332568788406033, 3917, 0)  // env Amp
Tab117@global:i = ftgen(117, 0, 8192, 7, 0, 3028, 1, 1480, 0.2362385161265557, 3684, 0)  // env filter
Tab125@global:i = ftgen(125, 0, 8192, 7, 0, 81, 1, 5677, 0.3, 2434, 0)  // env Amp
Tab126@global:i = ftgen(126, 0, 8192, 7, 0, 81, 1, 1622, 0.8, 6489, 0)  // env filter
Tab127@global:i = ftgen(127, 0, 16, -2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
Tab128@global:i = ftgen(128, 0, 16, -2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
Tab130@global:i = ftgen(130, 0, 8192, 7, 0, 81, 1, 5677, 0.3, 2434, 0)  // env Amp
Tab131@global:i = ftgen(131, 0, 8192, 7, 0, 81, 1, 1622, 0.8, 6489, 0)  // env filter
Tab132@global:i = ftgen(132, 0, 16, -2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
Tab133@global:i = ftgen(133, 0, 16, -2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
Tab134@global:i = ftgen(134, 0, 2048.0, 1, "Gong.aif", 0, 0, 0)
Tab135@global:i = ftgen(135, 0, 8192, 7, 0, 81, 1, 5677, 0.3, 2434, 0)  // env Amp
Tab136@global:i = ftgen(136, 0, 8192, 7, 0, 81, 1, 1622, 0.8, 6489, 0)  // env filter
Tab137@global:i = ftgen(137, 0, 16, -2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
Tab138@global:i = ftgen(138, 0, 16, -2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
Tab139@global:i = ftgen(139, 0, 8192, 7, 0, 4096, 1, 2867, 0.3, 1229, 0)  // env Amp
Tab140@global:i = ftgen(140, 0, 8192, 7, 0, 4096, 1, 819, 0.8, 3277, 0)  // env filter
Tab141@global:i = ftgen(141, 0, 4, -2, 0, 0, 0, 0)
Tab144@global:i = ftgen(144, 0, 4, -2, 0, 0, 0, 0)
Tab142@global:i = ftgen(142, 0, 4, -2, 0, 0, 0, 0)
Tab145@global:i = ftgen(145, 0, 4, -2, 0, 0, 0, 0)
Tab143@global:i = ftgen(143, 0, 4, -2, 0, 0, 0, 0)
Tab146@global:i = ftgen(146, 0, 4, -2, 0, 0, 0, 0)

zakinit 12, 1

gchLayer301@global:k init 0
gchLayer301 = chnexport:k("chLayer301", 2)
gchLayer303@global:k init 0
gchLayer303 = chnexport:k("chLayer303", 2)
gchLayer305@global:k init 0
gchLayer305 = chnexport:k("chLayer305", 2)
gchLayer307@global:k init 0
gchLayer307 = chnexport:k("chLayer307", 2)
gchLayer309@global:k init 0
gchLayer309 = chnexport:k("chLayer309", 2)
gchLayer311@global:k init 0
gchLayer311 = chnexport:k("chLayer311", 2)

gchrms300@global:k = chnexport:k("CHRMS300", 2)  // RMS
gch300_1@global:k = chnexport:k("CH300_1", 2)
gch300_2@global:k = chnexport:k("CH300_2", 2)
gch300_3@global:k = chnexport:k("CH300_3", 2)
gch300_4@global:k = chnexport:k("CH300_4", 2)
gch300_5@global:k = chnexport:k("CH300_5", 2)
gch300_6@global:k = chnexport:k("CH300_6", 2)
gch300_7@global:k = chnexport:k("CH300_7", 2)
gch300_8@global:k = chnexport:k("CH300_8", 2)

gchvol301@global:k = chnexport:k("CHVOL301", 2)

gchrms302@global:k = chnexport:k("CHRMS302", 2)  // RMS
gch302_1@global:k = chnexport:k("CH302_1", 2)
gch302_2@global:k = chnexport:k("CH302_2", 2)
gch302_3@global:k = chnexport:k("CH302_3", 2)
gch302_4@global:k = chnexport:k("CH302_4", 2)
gch302_5@global:k = chnexport:k("CH302_5", 2)
gch302_6@global:k = chnexport:k("CH302_6", 2)
gch302_7@global:k = chnexport:k("CH302_7", 2)
gch302_8@global:k = chnexport:k("CH302_8", 2)

gchvol303@global:k = chnexport:k("CHVOL303", 2)

gchrms304@global:k = chnexport:k("CHRMS304", 2)  // RMS
gch304_1@global:k = chnexport:k("CH304_1", 2)
gch304_2@global:k = chnexport:k("CH304_2", 2)
gch304_3@global:k = chnexport:k("CH304_3", 2)
gch304_4@global:k = chnexport:k("CH304_4", 2)
gch304_5@global:k = chnexport:k("CH304_5", 2)
gch304_6@global:k = chnexport:k("CH304_6", 2)
gch304_7@global:k = chnexport:k("CH304_7", 2)
gch304_8@global:k = chnexport:k("CH304_8", 2)

gchvol305@global:k = chnexport:k("CHVOL305", 2)

gchrms306@global:k = chnexport:k("CHRMS306", 2)  // RMS
gch306_1@global:k = chnexport:k("CH306_1", 2)
gch306_2@global:k = chnexport:k("CH306_2", 2)
gch306_3@global:k = chnexport:k("CH306_3", 2)
gch306_4@global:k = chnexport:k("CH306_4", 2)
gch306_5@global:k = chnexport:k("CH306_5", 2)
gch306_6@global:k = chnexport:k("CH306_6", 2)
gch306_7@global:k = chnexport:k("CH306_7", 2)
gch306_8@global:k = chnexport:k("CH306_8", 2)

gchvol307@global:k = chnexport:k("CHVOL307", 2)

gchrms308@global:k = chnexport:k("CHRMS308", 2)  // RMS
gch308_1@global:k = chnexport:k("CH308_1", 2)
gch308_2@global:k = chnexport:k("CH308_2", 2)
gch308_3@global:k = chnexport:k("CH308_3", 2)
gch308_4@global:k = chnexport:k("CH308_4", 2)
gch308_5@global:k = chnexport:k("CH308_5", 2)
gch308_6@global:k = chnexport:k("CH308_6", 2)
gch308_7@global:k = chnexport:k("CH308_7", 2)
gch308_8@global:k = chnexport:k("CH308_8", 2)

gchvol309@global:k = chnexport:k("CHVOL309", 2)

gchrms310@global:k = chnexport:k("CHRMS310", 2)  // RMS
gch310_1@global:k = chnexport:k("CH310_1", 2)
gch310_2@global:k = chnexport:k("CH310_2", 2)
gch310_3@global:k = chnexport:k("CH310_3", 2)
gch310_4@global:k = chnexport:k("CH310_4", 2)
gch310_5@global:k = chnexport:k("CH310_5", 2)
gch310_6@global:k = chnexport:k("CH310_6", 2)
gch310_7@global:k = chnexport:k("CH310_7", 2)
gch310_8@global:k = chnexport:k("CH310_8", 2)

gchvol311@global:k = chnexport:k("CHVOL311", 2)

gMasterClock@global:k init 0.1

opcode hpkcEnv(amp:i, length:k, ifn:i):k
  ktrigger:k = metro(length)
reset:
  if (ktrigger < 1) goto contin
  reinit reset
contin:
  env:k = poscil3:k(amp, length, ifn)
  rireturn
  xout env
endop

opcode hpkcPluck(length:k, kpitch:k, cps:i, imode:i):a
  ktrigger:k = metro(length)
reset:
  if (ktrigger < 1) goto contin
  reinit reset
contin:
  apluck:a = pluck(1, kpitch, cps, 0, imode)
  rireturn
  xout apluck
endop

opcode hpkWildGrain(sig:a, freq:k, kpitch:k, grsize:k, prate:k, fun1:i, fun2:i, env:i, olaps:i):a
  setksmps 1
  kwp:k init 0
  awp:a = kwp
  len:i = ftlen(fun1)
  crx:k = table:k(kwp, fun2)
  sig = sig * crx + sig * (crx - 1)
  tablew sig, awp, fun1
  ar:a = syncgrain(1, freq, kpitch, grsize, prate, fun1, env, olaps)
  mix:a = ar
  kwp = kwp + 1
  if kwp > len then
  kwp = 0
  endif
  xout mix
endop

opcode hpkcVosim(length:k, amp:k, kpitch:k, Form:k, PulseFactor:k):a
  ktrigger:k = metro(length)
reset:
  if (ktrigger < 1) goto contin
  reinit reset
contin:
  // Try for constant ratio burst/silence, and narrowest formant bandwidth
  PulseCount:k = (Form / kpitch)                 // init p10
  // Attempt to smooth steps between format bandwidths,
  // increasing decay before we are forced to a lower pulse count
  Decay:k = PulseCount / (Form % kpitch)
  if (Decay * PulseCount) > amp then
  Decay = amp / PulseCount
  endif
  Decay = 0.3 * Decay
  avosim:a = vosim(amp, kpitch, Form, Decay, PulseCount, PulseFactor, 30)
  rireturn
  xout avosim
endop

opcode hpkcVosimScore(amp:k, kpitch:k, Form:k, PulseFactor:k):a
  // Try for constant ratio burst/silence, and narrowest formant bandwidth
  PulseCount:k = (Form / kpitch)                 // init p10
  // Attempt to smooth steps between format bandwidths,
  // increasing decay before we are forced to a lower pulse count
  Decay:k = PulseCount / (Form % kpitch)
  if (Decay * PulseCount) > amp then
  Decay = amp / PulseCount
  endif
  Decay = 0.3 * Decay
  avosim:a = vosim(amp, kpitch, Form, Decay, PulseCount, PulseFactor, 30)
  xout avosim
endop

instr 1
endin

instr 2
  ndex:i = tableng:i(p4)
  ndex = ndex - 1                                // start from last point
loop:
  val:i = table:i(ndex, p4)
  val = val * val
  tablew val, ndex, p4
  ndex = ndex - 1
  if ndex < 0 igoto endloop
  igoto loop
endloop:
  gMasterClock = 0.1
endin

instr 300
  gch300_1 = loopseg(0.1, 0, 0.0, 0.0, 0.3575, 0.0802, 0.1425, 1.0, 0.18, 0.084, 0.32, 0.0)
  gch300_2 = randomi:k(0, 1, 0.05)
  gch300_3 = loopseg(0.0333, 0, 0.0, 0.0, 0.155, 0.9962, 0.845, 0.0)
  gch300_4 = randomi:k(0, 1, 0.025)
  gch300_5 = loopseg(0.0222, 0, 0.0, 0.0, 0.185, 0.0687, 0.315, 1.0, 0.3025, 0.1565, 0.1975, 0.0)
  gch300_6 = randomi:k(0, 1, 0.02)
  gch300_7 = loopseg(0.0182, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0)
  gch300_8 = randomi:k(0, 1, 0.016666666666666666)
  gchLayer301 = linseg:k(0.0, 40.0, 1.0, 20.0, 0.0, 10.0, 1.0, 10.0, 0.0, 10.0, 1.0, 30.0, 0.0, 10.0, 0.0, 20.0, 1.0, 20.0, 0.0, 10.0, 1.0, 20.0, 0.0, 30.0, 1.0, 10.0, 0.0, 10.0, 1.0, 40.0, 0.0, 10.0, 0)

endin

instr 301
  gchLayer301 = linseg:k(0.0, 40.0, 1.0, 20.0, 0.0, 10.0, 1.0, 10.0, 0.0, 10.0, 1.0, 30.0, 0.0, 10.0, 0.0, 20.0, 1.0, 20.0, 0.0, 10.0, 1.0, 20.0, 0.0, 30.0, 1.0, 10.0, 0.0, 10.0, 1.0, 40.0, 0.0, 10.0, 0)

  gchrms300 = gchLayer301
endin

instr 302
  gch302_1 = randomi:k(0, 1, 0.1)
  gch302_2 = loopseg(0.05, 0, 0.0, 0.0, 0.3575, 0.0802, 0.1425, 1.0, 0.18, 0.084, 0.32, 0.0)
  gch302_3 = randomi:k(0, 1, 0.03333333333333333)
  gch302_4 = loopseg(0.025, 0, 0.0, 0.0, 0.155, 0.9962, 0.845, 0.0)
  gch302_5 = randomi:k(0, 1, 0.022222222222222223)
  gch302_6 = loopseg(0.02, 0, 0.0, 0.0, 0.185, 0.0687, 0.315, 1.0, 0.3025, 0.1565, 0.1975, 0.0)
  gch302_7 = randomi:k(0, 1, 0.01818181818181818)
  gch302_8 = loopseg(0.0167, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0)
  gchLayer303 = linseg:k(0.0, 10.0, 0.0, 20.0, 1.0, 20.0, 0.0, 10.0, 1.0, 20.0, 0.0, 30.0, 1.0, 10.0, 0.0, 10.0, 1.0, 20.0, 0.0, 10.0, 1.0, 20.0, 0.0, 10.0, 1.0, 10.0, 0.0, 10.0, 1.0, 30.0, 0.0, 10.0, 1.0, 40.0, 0.0, 10.0, 0)

endin

instr 303
  gchLayer303 = linseg:k(0.0, 10.0, 0.0, 20.0, 1.0, 20.0, 0.0, 10.0, 1.0, 20.0, 0.0, 30.0, 1.0, 10.0, 0.0, 10.0, 1.0, 20.0, 0.0, 10.0, 1.0, 20.0, 0.0, 10.0, 1.0, 10.0, 0.0, 10.0, 1.0, 30.0, 0.0, 10.0, 1.0, 40.0, 0.0, 10.0, 0)

  gchrms302 = gchLayer303
endin

instr 304
  gch304_1 = randomi:k(0, 1, 1.0)
  gch304_2 = randomh:k(0, 1, 0.2)
  gch304_3 = randomi:k(0, 1, 0.1)
  gch304_4 = randomh:k(0, 1, 0.05)
  gch304_5 = randomi:k(0, 1, 0.03333333333333333)
  gch304_6 = randomh:k(0, 1, 0.025)
  gch304_7 = randomi:k(0, 1, 0.02)
  gch304_8 = randomh:k(0, 1, 0.016666666666666666)
  gchLayer305 = linseg:k(0.0, 49.799800872802734, 0.3849000036716461, 15.200199127197266, 0.0, 44.64689636230469, 0.6216999888420105, 15.353103637695312, 0.0, 20.0, 0.0, 5.0, 0.0, 5.0, 0.0, 40.049102783203125, 0.5921000242233276, 24.950897216796875, 0.0, 34.89630126953125, 0.41449999809265137, 20.10369873046875, 0.0, 5.0, 0.0, 5.0, 0.0, 5.0, 0.0, 10.0, 0)

endin

instr 305
  if gchLayer305 == 0 goto noplay
  var87:k = gch304_6 * 2.0 + 5.0
  var88:k = gch304_4 * 2.0 + 6.0
  var89:k = gch304_2 * 2.0 + 7.0
  var92:k = gch304_6 * 5.0 + 7.0
  var97:k = gch304_4 * 24.0
  var98:k = gch304_4
  var115:k = gch304_2 * 24.0
  var116:k = gch304_2
  fseq:k = randomi:k(8.5, 1.0 * 8.5, 0.31)
  aenv:a = poscil3:a(1, fseq, 125)
  aenvf:a = poscil3:a(1, fseq, 126)
  kenv:k = downsamp(aenv)
  kenvf:k = downsamp(aenvf)
  basea:k = int(var87)
  baseb:k = int(var88)
  basec:k = int(var89)
  step:k = int(var92)
  tablew basea + int(0.7) * 0.01, 0, 127
  tablew 0.75, 0, 128
  tablew baseb + int(12.0) * 0.01, 1, 127
  tablew 0.85, 1, 128
  tablew basec + int(var97) * 0.01, 2, 127
  tablew var98, 2, 128
  tablew basea + int(7.0) * 0.01, 3, 127
  tablew 0.7, 3, 128
  tablew baseb + int(12.0) * 0.01, 4, 127
  tablew 0.6, 4, 128
  tablew basec + int(14.0) * 0.01, 5, 127
  tablew 0.65, 5, 128
  tablew basea + int(12.0) * 0.01, 6, 127
  tablew 0.75, 6, 128
  tablew baseb + int(7.0) * 0.01, 7, 127
  tablew 0.8, 7, 128
  tablew basec + int(0.0) * 0.01, 8, 127
  tablew 0.85, 8, 128
  tablew basea + int(12.0) * 0.01, 9, 127
  tablew 0.85, 9, 128
  tablew baseb + int(12.0) * 0.01, 10, 127
  tablew 0.9, 10, 128
  tablew basec + int(var115) * 0.01, 11, 127
  tablew var116, 11, 128
  tablew basea + int(1.0) * 0.01, 12, 127
  tablew 1.0, 12, 128
  tablew baseb + int(1.0) * 0.01, 13, 127
  tablew 1.0, 13, 128
  tablew basec + int(1.0) * 0.01, 14, 127
  tablew 1.0, 14, 128
  tablew basea + int(1.0) * 0.01, 15, 127
  tablew 1.0, 15, 128
  clock:k = phasor:k((fseq / step))
  val:k = table:k(clock * step, 127, 0, 0, 1)
  pitchA:k = cpspch(val)
  ampA:k = table:k(clock * step, 128, 0, 0, 1)
  var84:k = gch304_8 * 0.15000000000000002 + 0.85
  sigel:a = a(0)
  siger:a = a(0)
  sigelsum:a = a(0)
  sigersum:a = a(0)
  sigelg:a = sigel
  sigerg:a = siger
  var136:k = gch304_7 * 0.09999999999999998 + 0.9
  sigelin:a = sigel
  sigerin:a = siger
  var138:k = gch304_4 * 7400.0 + 100.0
  var139:k = gch304_6 * 5000.0
  var140:k = gch304_5 * 2.4 + 0.1
  var137:k = randomi:k(var138, var139 + var138, var140)
  var143:k = gch304_6 * 0.39999999999999997 + 0.3
  var144:k = gch304_4 * 0.19999999999999996 + 0.4
  var145:k = gch304_5 * 1.9 + 0.1
  var142:k = randomi:k(var143, var144 + var143, var145)
  var141:k = gch304_8 * 600.0 + 100.0
  Cutoff:k = kenvf * var141 + var137
  var146:k = gch304_8 * 0.35
  Resonance:k = kenvf * var146 + var142
  Resonance = limit:k(Resonance, 0, 0.99)
  denorm sigel
  sigel = moogladder(sigel, Cutoff, Resonance)
  siger = sigel
  sigel = sigel * var136 + sigelin * (1 - var136)
  siger = siger * var136 + sigerin * (1 - var136)
  sigel = ntrpol:a(sigelg, sigel, var84)
  siger = ntrpol:a(sigerg, siger, var84)
  ampout:k = gchLayer305 * 0.8
  ampreverb:k = gchLayer305 * 0.7
  sigMixL:a = sigel * ampout
  sigMixR:a = siger * ampout
  sigMixLReverb:a = sigel * ampreverb
  sigMixRReverb:a = siger * ampreverb
  zawm sigMixLReverb, 1
  zawm sigMixRReverb, 2
  zawm sigMixL, 3
  zawm sigMixR, 4
  krms:k = rms((sigMixL + sigMixLReverb + sigMixR + sigMixRReverb) * 20000.0)
  krms = portk(krms, 0.5)
  gchrms304 = krms / 5000.0
noplay:
endin

instr 306
  gch306_1 = randomi:k(0, 1, 1.0)
  gch306_2 = randomh:k(0, 1, 0.2)
  gch306_3 = randomi:k(0, 1, 0.1)
  gch306_4 = randomh:k(0, 1, 0.05)
  gch306_5 = randomi:k(0, 1, 0.03333333333333333)
  gch306_6 = randomh:k(0, 1, 0.025)
  gch306_7 = randomi:k(0, 1, 0.02)
  gch306_8 = randomh:k(0, 1, 0.016666666666666666)
  gchLayer307 = linseg:k(0.0, 29.268299102783203, 0.4675999879837036, 35.7317008972168, 0.0, 24.33380126953125, 0.5564000010490417, 35.66619873046875, 0.0, 25.0, 0.0, 5.0, 0.0, 29.346603393554688, 0.6155999898910522, 35.65339660644531, 0.0, 24.412094116210938, 0.3492000102996826, 35.58790588378906, 0.0, 5.0, 0.0, 5.0, 0.0, 10.0, 0)

endin

instr 307
  if gchLayer307 == 0 goto noplay
  var150:k = gch306_4 * 2.0 + 5.0
  var151:k = gch306_2 * 2.0 + 6.0
  var152:k = gch306_6 * 2.0 + 7.0
  var155:k = gch306_4 * 5.0 + 7.0
  var160:k = gch306_2 * 24.0
  var161:k = gch306_2
  var178:k = gch306_4 * 24.0
  var179:k = gch306_4
  fseq:k = randomi:k(8.5, 1.0 * 8.5, 0.31)
  aenv:a = poscil3:a(1, fseq, 130)
  aenvf:a = poscil3:a(1, fseq, 131)
  kenv:k = downsamp(aenv)
  kenvf:k = downsamp(aenvf)
  basea:k = int(var150)
  baseb:k = int(var151)
  basec:k = int(var152)
  step:k = int(var155)
  tablew basea + int(0.7) * 0.01, 0, 132
  tablew 0.75, 0, 133
  tablew baseb + int(12.0) * 0.01, 1, 132
  tablew 0.85, 1, 133
  tablew basec + int(var160) * 0.01, 2, 132
  tablew var161, 2, 133
  tablew basea + int(7.0) * 0.01, 3, 132
  tablew 0.7, 3, 133
  tablew baseb + int(12.0) * 0.01, 4, 132
  tablew 0.6, 4, 133
  tablew basec + int(14.0) * 0.01, 5, 132
  tablew 0.65, 5, 133
  tablew basea + int(12.0) * 0.01, 6, 132
  tablew 0.75, 6, 133
  tablew baseb + int(7.0) * 0.01, 7, 132
  tablew 0.8, 7, 133
  tablew basec + int(0.0) * 0.01, 8, 132
  tablew 0.85, 8, 133
  tablew basea + int(12.0) * 0.01, 9, 132
  tablew 0.85, 9, 133
  tablew baseb + int(12.0) * 0.01, 10, 132
  tablew 0.9, 10, 133
  tablew basec + int(var178) * 0.01, 11, 132
  tablew var179, 11, 133
  tablew basea + int(1.0) * 0.01, 12, 132
  tablew 1.0, 12, 133
  tablew baseb + int(1.0) * 0.01, 13, 132
  tablew 1.0, 13, 133
  tablew basec + int(1.0) * 0.01, 14, 132
  tablew 1.0, 14, 133
  tablew basea + int(1.0) * 0.01, 15, 132
  tablew 1.0, 15, 133
  clock:k = phasor:k((fseq / step))
  val:k = table:k(clock * step, 132, 0, 0, 1)
  pitchA:k = cpspch(val)
  ampA:k = table:k(clock * step, 133, 0, 0, 1)
  var147:k = gch306_8 * 0.15000000000000002 + 0.85
  sigel:a = a(0)
  siger:a = a(0)
  sigelsum:a = a(0)
  sigersum:a = a(0)
  var196:k = gch306_6 * 100.0
  var197:k = gch306_4 * 50.0
  var198:k = gch306_5 * 2.9 + 0.1
  var195:k = randomi:k(var196, var197 + var196, var198)
  kfj:k = jitter(0.0, 3, 1.0)
  var189:k = gch306_3
  var190:k = gch306_5
  var191:k = gch306_7 * 1.9 + 0.1
  var188:k = randomi:k(var189, var190 + var189, var191)
  kpan:k = limit:k(var188, 0, 1)
  lwave:i = tableng:i(134)
  aphasor:a = phasor:a(pitchA + kfj + var195)
  scaled:a = aphasor * lwave
  atable:a = table3:a(scaled, 134)
  aom:a = aenv * atable * ampA
  aom = aom * 1.0
  sigel, siger pan2 aom, kpan, 1
  sigelg:a = sigel
  sigerg:a = siger
  var199:k = gch306_7 * 0.09999999999999998 + 0.9
  sigelin:a = sigel
  sigerin:a = siger
  var201:k = gch306_6 * 7400.0 + 100.0
  var202:k = gch306_4 * 5000.0
  var203:k = gch306_5 * 2.4 + 0.1
  var200:k = randomi:k(var201, var202 + var201, var203)
  var206:k = gch306_4 * 0.39999999999999997 + 0.3
  var207:k = gch306_6 * 0.19999999999999996 + 0.4
  var208:k = gch306_5 * 1.9 + 0.1
  var205:k = randomi:k(var206, var207 + var206, var208)
  var204:k = gch306_8 * 600.0 + 100.0
  Cutoff:k = kenvf * var204 + var200
  var209:k = gch306_8 * 0.35
  Resonance:k = kenvf * var209 + var205
  Resonance = limit:k(Resonance, 0, 0.99)
  denorm sigel
  sigel = moogladder(sigel, Cutoff, Resonance)
  siger = sigel
  sigel = sigel * var199 + sigelin * (1 - var199)
  siger = siger * var199 + sigerin * (1 - var199)
  sigel = ntrpol:a(sigelg, sigel, var147)
  siger = ntrpol:a(sigerg, siger, var147)
  ampout:k = gchLayer307 * 0.8
  ampreverb:k = gchLayer307 * 0.7
  sigMixL:a = sigel * ampout
  sigMixR:a = siger * ampout
  sigMixLReverb:a = sigel * ampreverb
  sigMixRReverb:a = siger * ampreverb
  zawm sigMixLReverb, 1
  zawm sigMixRReverb, 2
  zawm sigMixL, 3
  zawm sigMixR, 4
  krms:k = rms((sigMixL + sigMixLReverb + sigMixR + sigMixRReverb) * 20000.0)
  krms = portk(krms, 0.5)
  gchrms306 = krms / 5000.0
noplay:
endin

instr 308
  gch308_1 = randomi:k(0, 1, 1.0)
  gch308_2 = randomh:k(0, 1, 0.2)
  gch308_3 = randomi:k(0, 1, 0.1)
  gch308_4 = randomh:k(0, 1, 0.05)
  gch308_5 = randomi:k(0, 1, 0.03333333333333333)
  gch308_6 = randomh:k(0, 1, 0.025)
  gch308_7 = randomi:k(0, 1, 0.02)
  gch308_8 = randomh:k(0, 1, 0.016666666666666666)
  gchLayer309 = linseg:k(0.0, 64.87079620361328, 0.5206999778747559, 60.12920379638672, 0.0, 15.0, 0.0, 5.0, 0.0, 74.73060607910156, 0.609499990940094, 65.26939392089844, 0.0, 5.0, 0.0, 10.0, 0)

endin

instr 309
  if gchLayer309 == 0 goto noplay
  var213:k = gch308_2 * 2.0 + 5.0
  var214:k = gch308_6 * 2.0 + 6.0
  var215:k = gch308_4 * 2.0 + 7.0
  var218:k = gch308_8 * 5.0 + 7.0
  var227:k = gch308_4 * 24.0
  var228:k = gch308_4
  var237:k = gch308_2 * 24.0
  var238:k = gch308_2
  fseq:k = randomi:k(8.5, 1.0 * 8.5, 0.31)
  aenv:a = poscil3:a(1, fseq, 135)
  aenvf:a = poscil3:a(1, fseq, 136)
  kenv:k = downsamp(aenv)
  kenvf:k = downsamp(aenvf)
  basea:k = int(var213)
  baseb:k = int(var214)
  basec:k = int(var215)
  step:k = int(var218)
  tablew basea + int(0.7) * 0.01, 0, 137
  tablew 0.75, 0, 138
  tablew baseb + int(12.0) * 0.01, 1, 137
  tablew 0.85, 1, 138
  tablew basec + int(12.0) * 0.01, 2, 137
  tablew 0.8, 2, 138
  tablew basea + int(0.0) * 0.01, 3, 137
  tablew 0.7, 3, 138
  tablew baseb + int(var227) * 0.01, 4, 137
  tablew var228, 4, 138
  tablew basec + int(12.0) * 0.01, 5, 137
  tablew 0.65, 5, 138
  tablew basea + int(12.0) * 0.01, 6, 137
  tablew 0.75, 6, 138
  tablew baseb + int(0.0) * 0.01, 7, 137
  tablew 0.8, 7, 138
  tablew basec + int(12.0) * 0.01, 8, 137
  tablew 0.85, 8, 138
  tablew basea + int(var237) * 0.01, 9, 137
  tablew var238, 9, 138
  tablew baseb + int(0.0) * 0.01, 10, 137
  tablew 0.9, 10, 138
  tablew basec + int(12.0) * 0.01, 11, 137
  tablew 0.8, 11, 138
  tablew basea + int(1.0) * 0.01, 12, 137
  tablew 1.0, 12, 138
  tablew baseb + int(1.0) * 0.01, 13, 137
  tablew 1.0, 13, 138
  tablew basec + int(1.0) * 0.01, 14, 137
  tablew 1.0, 14, 138
  tablew basea + int(1.0) * 0.01, 15, 137
  tablew 1.0, 15, 138
  clock:k = phasor:k((fseq / step))
  val:k = table:k(clock * step, 137, 0, 0, 1)
  pitchA:k = cpspch(val)
  ampA:k = table:k(clock * step, 138, 0, 0, 1)
  var210:k = gch308_8 * 0.15000000000000002 + 0.85
  sigel:a = a(0)
  siger:a = a(0)
  sigelsum:a = a(0)
  sigersum:a = a(0)
  var257:k = gch308_4 * 1300.0 + 900.0
  var258:k = gch308_6 * 650.0 + 450.0
  var259:k = gch308_5 * 1.4 + 0.1
  var256:k = randomi:k(var257, var258 + var257, var259)
  var261:k = gch308_8 * 0.1 + 0.1
  var260:k = gch308_8 * 1100.0 + 900.0
  kfj:k = jitter(1.0, 3, 3.0)
  var252:k = gch308_7
  var253:k = gch308_5
  var254:k = gch308_3 * 0.9 + 0.1
  var251:k = randomi:k(var252, var253 + var252, var254)
  kpan:k = limit:k(var251, 0, 1)
  am:a = vco2(ampA, pitchA + kfj, 0, 0.5)
  am = aenv * am
  aom:a = moogladder(am, var260 + var256 * kenvf, var261)
  aom = aom * 1.0
  sigel, siger pan2 aom, kpan, 1
  sigelg:a = sigel
  sigerg:a = siger
  var264:k = gch308_7 * 0.0899048305693122 + 0.9100951694306878
  sigelin:a = sigel
  sigerin:a = siger
  var266:k = gch308_4 * 7200.0 + 300.0
  var267:k = gch308_6 * 4900.0 + 100.0
  var268:k = gch308_5 * 2.0 + 0.5
  var265:k = randomi:k(var266, var267 + var266, var268)
  var271:k = gch308_6 * 0.39999999999999997 + 0.3
  var272:k = gch308_4 * 0.19999999999999996 + 0.4
  var273:k = gch308_5 * 1.9 + 0.1
  var270:k = randomi:k(var271, var272 + var271, var273)
  var269:k = gch308_8 * 400.0 + 300.0
  Cutoff:k = kenvf * var269 + var265
  var274:k = gch308_8 * 0.35
  Resonance:k = kenvf * var274 + var270
  Resonance = limit:k(Resonance, 0, 0.99)
  denorm sigel, siger
  sigel = moogladder(sigel, Cutoff, Resonance)
  siger = moogladder(siger, Cutoff, Resonance)
  sigel = sigel * var264 + sigelin * (1 - var264)
  siger = siger * var264 + sigerin * (1 - var264)
  sigel = ntrpol:a(sigelg, sigel, var210)
  siger = ntrpol:a(sigerg, siger, var210)
  ampout:k = gchLayer309 * 0.8
  ampreverb:k = gchLayer309 * 0.7
  sigMixL:a = sigel * ampout
  sigMixR:a = siger * ampout
  sigMixLReverb:a = sigel * ampreverb
  sigMixRReverb:a = siger * ampreverb
  zawm sigMixLReverb, 1
  zawm sigMixRReverb, 2
  zawm sigMixL, 3
  zawm sigMixR, 4
  krms:k = rms((sigMixL + sigMixLReverb + sigMixR + sigMixRReverb) * 20000.0)
  krms = portk(krms, 0.5)
  gchrms308 = krms / 5000.0
noplay:
endin

instr 310
  gch310_1 = randomi:k(0, 1, 1.0)
  gch310_2 = randomh:k(0, 1, 0.2)
  gch310_3 = randomi:k(0, 1, 0.1)
  gch310_4 = randomh:k(0, 1, 0.05)
  gch310_5 = randomi:k(0, 1, 0.03333333333333333)
  gch310_6 = randomh:k(0, 1, 0.025)
  gch310_7 = randomi:k(0, 1, 0.02)
  gch310_8 = randomh:k(0, 1, 0.016666666666666666)
  gchLayer311 = linseg:k(0.0, 110.0, 1.0, 90.0, 0.0, 59.701507568359375, 0.6330000162124634, 40.298492431640625, 0)

endin

instr 311
  if gchLayer311 == 0 goto noplay
  var278:k = gch310_6 * 2.0 + 5.0
  var279:k = gch310_4 * 2.0 + 6.0
  var280:k = gch310_2 * 2.0 + 7.0
  var290:k = gch310_4 * 24.0
  var291:k = gch310_4
  var304:k = gch310_2 * 24.0
  var305:k = gch310_2
  fseq:k = randomi:k(0.01, 1.0 * 0.01, 0.31)
  aenv:a = poscil3:a(1, fseq, 139)
  aenvf:a = poscil3:a(1, fseq, 140)
  kenv:k = downsamp(aenv)
  kenvf:k = downsamp(aenvf)
  basea:k = int(var278)
  baseb:k = int(var279)
  basec:k = int(var280)
  tablew basea + int(0.7) * 0.01, 0, 141
  tablew 0.75, 0, 144
  tablew baseb + int(12.0) * 0.01, 0, 142
  tablew 0.85, 0, 145
  tablew basec + int(5.0) * 0.01, 0, 143
  tablew 0.8, 0, 146
  tablew basea + int(var290) * 0.01, 1, 141
  tablew var291, 1, 144
  tablew baseb + int(7.0) * 0.01, 1, 142
  tablew 0.6, 1, 145
  tablew basec + int(12.0) * 0.01, 1, 143
  tablew 0.65, 1, 146
  tablew basea + int(7.0) * 0.01, 2, 141
  tablew 0.75, 2, 144
  tablew baseb + int(14.0) * 0.01, 2, 142
  tablew 0.8, 2, 145
  tablew basec + int(5.0) * 0.01, 2, 143
  tablew 0.85, 2, 146
  tablew basea + int(14.0) * 0.01, 3, 141
  tablew 0.85, 3, 144
  tablew baseb + int(var304) * 0.01, 3, 142
  tablew var305, 3, 145
  tablew basec + int(7.0) * 0.01, 3, 143
  tablew 0.8, 3, 146
  clock:k = phasor:k((fseq / 4))
  clock = clock * 4
  val:k = table:k(clock, 141, 0, 0, 1)
  pitchA:k = cpspch(val)
  ampA:k = table:k(clock, 144, 0, 0, 1)
  val = table:k(clock, 142, 0, 0, 1)
  pitchB:k = cpspch(val)
  ampB:k = table:k(clock, 145, 0, 0, 1)
  val = table:k(clock, 143, 0, 0, 1)
  pitchC:k = cpspch(val)
  ampC:k = table:k(clock, 146, 0, 0, 1)
  var275:k = gch310_8 * 0.15000000000000002 + 0.85
  sigel:a = a(0)
  siger:a = a(0)
  sigelsum:a = a(0)
  sigersum:a = a(0)
  var322:k = gch310_4 * 1300.0 + 900.0
  var323:k = gch310_6 * 550.0 + 450.0
  var324:k = gch310_5 * 1.4 + 0.1
  var321:k = randomi:k(var322, var323 + var322, var324)
  var326:k = gch310_8 * 0.15 + 0.1
  var325:k = gch310_8 * 1100.0 + 900.0
  kfj:k = jitter(1.0, 3, 3.0)
  var317:k = gch310_7
  var318:k = gch310_5
  var319:k = gch310_3 * 0.9 + 0.1
  var316:k = randomi:k(var317, var318 + var317, var319)
  kpan:k = limit:k(var316, 0, 1)
  fenvo_1:i = ftgen(0, 0, 8192, 7, 0, 4141, 1, 2025, 0.5, 2026, 0)
  envo1:a = poscil3:a(1, fseq, fenvo_1)
  an1:a = vco2(ampA, pitchA + kfj, 0, 0.5)
  an2:a = vco2(ampB, pitchB + kfj, 0, 0.5)
  an3:a = vco2(ampC, pitchC + kfj, 0, 0.5)
  am:a = envo1 * (an1 + an2 + an3) * 0.333333333333333
  aom:a = moogladder(am, var325 + var321 * kenvf, var326)
  aom = aom * 1.0
  sigel, siger pan2 aom, kpan, 1
  sigelg:a = sigel
  sigerg:a = siger
  var329:k = gch310_7 * 0.0899048305693122 + 0.9100951694306878
  sigelin:a = sigel
  sigerin:a = siger
  var331:k = gch310_4 * 7400.0 + 100.0
  var332:k = gch310_6 * 5000.0
  var333:k = gch310_5 * 2.4 + 0.1
  var330:k = randomi:k(var331, var332 + var331, var333)
  var336:k = gch310_6 * 0.7
  var337:k = gch310_4 * 0.6
  var338:k = gch310_5 * 1.9 + 0.1
  var335:k = randomi:k(var336, var337 + var336, var338)
  var334:k = gch310_8 * 600.0 + 100.0
  Cutoff:k = kenvf * var334 + var330
  var339:k = gch310_8 * 0.10057135990687804
  Resonance:k = kenvf * var339 + var335
  Resonance = limit:k(Resonance, 0, 0.99)
  denorm sigel, siger
  sigel = moogladder(sigel, Cutoff, Resonance)
  siger = moogladder(siger, Cutoff, Resonance)
  sigel = sigel * var329 + sigelin * (1 - var329)
  siger = siger * var329 + sigerin * (1 - var329)
  sigel = ntrpol:a(sigelg, sigel, var275)
  siger = ntrpol:a(sigerg, siger, var275)
  ampout:k = gchLayer311 * 0.8
  ampreverb:k = gchLayer311 * 0.7
  sigMixL:a = sigel * ampout
  sigMixR:a = siger * ampout
  sigMixLReverb:a = sigel * ampreverb
  sigMixRReverb:a = siger * ampreverb
  zawm sigMixLReverb, 1
  zawm sigMixRReverb, 2
  zawm sigMixL, 3
  zawm sigMixR, 4
  krms:k = rms((sigMixL + sigMixLReverb + sigMixR + sigMixRReverb) * 20000.0)
  krms = portk(krms, 0.5)
  gchrms310 = krms / 5000.0
noplay:
endin

instr 400
  sigl:a = zar(1)
  sigr:a = zar(2)
  denorm sigl, sigr
  ao1:a, ao2:a reverbsc sigl, sigr, 0.9, 8000
  zawm ao1, 3
  zawm ao2, 4
endin

instr 401
  sigl:a = zar(3)
  sigr:a = zar(4)
  sigld:a = dcblock(sigl)
  sigrd:a = dcblock(sigr)
  sigl = sigld * 20000.0
  sigr = sigrd * 20000.0
  siglo:a = clip(sigl, 2, 32000)
  sigro:a = clip(sigr, 2, 32000)
  outs (siglo / 4749)*0.716, (sigro / 4749)*0.716
  zacl 0, 12
endin
</CsInstruments>
<CsScore>
// Bass
// Tenor
// Counter Tenor
// Alto
// Soprano
i 2   0   300 30
i 300 0.0 300
i 301 0.0 300
i 302 0.0 300
i 303 0.0 300
i 304 0.0 300
i 305 0.0 300
i 306 0.0 300
i 307 0.0 300
i 308 0.0 300
i 309 0.0 300
i 310 0.0 300
i 311 0.0 300
i 400 0   300
i 401 0   300
</CsScore>
</CsoundSynthesizer>
