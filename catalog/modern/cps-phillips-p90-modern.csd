<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-phillips-p90-modern.csd: P90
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
Tab107@global:i = ftgen(107, 0, 8192, 7, 0, 2457, 1, 5735, 0.0, 0, 0)  // env Amp
Tab108@global:i = ftgen(108, 0, 8192, 7, 0, 2457, 1, 5735, 0.0, 0, 0)  // env filter
Tab109@global:i = ftgen(109, 0, 16, -2, 0.0, 0.01, 0.03, 0.06, 0.1, 0.09, 0.03, 0.08, 0.04, 0.07, 0.05, 0.06, 0, 0, 0, 0)
Tab110@global:i = ftgen(110, 0, 8192, 7, 0, 2457, 1, 5735, 0.0, 0, 0)  // env Amp
Tab111@global:i = ftgen(111, 0, 8192, 7, 0, 2457, 1, 5735, 0.0, 0, 0)  // env filter
Tab112@global:i = ftgen(112, 0, 16, -2, 0.0, 0.01, 0.03, 0.02, 0.09, 0.05, 0.04, 0.1, 0.11, 0.08, 0.06, 0.07, 0, 0, 0, 0)
Tab113@global:i = ftgen(113, 0, 8192, 7, 0, 2457, 1, 5735, 0.0, 0, 0)  // env Amp
Tab114@global:i = ftgen(114, 0, 8192, 7, 0, 2457, 1, 5735, 0.0, 0, 0)  // env filter
Tab115@global:i = ftgen(115, 0, 16, -2, 0.08, 0.01, 0.03, 0.03, 0.09, 0.1, 0.0, 0.1, 0.11, 0.07, 0.06, 0.08, 0, 0, 0, 0)
Tab116@global:i = ftgen(116, 0, 8192, 7, 0, 2457, 1, 5735, 0.0, 0, 0)  // env Amp
Tab117@global:i = ftgen(117, 0, 8192, 7, 0, 2457, 1, 5735, 0.0, 0, 0)  // env filter
Tab119@global:i = ftgen(119, 0, 8192, 7, 0, 2457, 1, 5735, 0.0, 0, 0)  // env Amp
Tab120@global:i = ftgen(120, 0, 8192, 7, 0, 2457, 1, 5735, 0.0, 0, 0)  // env filter
Tab122@global:i = ftgen(122, 0, 8192, 7, 0, 2457, 1, 5735, 0.0, 0, 0)  // env Amp
Tab123@global:i = ftgen(123, 0, 8192, 7, 0, 2457, 1, 5735, 0.0, 0, 0)  // env filter
Tab125@global:i = ftgen(125, 0, 8192, 7, 0, 2457, 1, 5735, 0.0, 0, 0)  // env Amp
Tab126@global:i = ftgen(126, 0, 8192, 7, 0, 2457, 1, 5735, 0.0, 0, 0)  // env filter

zakinit 10, 1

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
gchLayer313@global:k init 0
gchLayer313 = chnexport:k("chLayer313", 2)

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

gchrms312@global:k = chnexport:k("CHRMS312", 2)  // RMS
gch312_1@global:k = chnexport:k("CH312_1", 2)
gch312_2@global:k = chnexport:k("CH312_2", 2)
gch312_3@global:k = chnexport:k("CH312_3", 2)
gch312_4@global:k = chnexport:k("CH312_4", 2)
gch312_5@global:k = chnexport:k("CH312_5", 2)
gch312_6@global:k = chnexport:k("CH312_6", 2)
gch312_7@global:k = chnexport:k("CH312_7", 2)
gch312_8@global:k = chnexport:k("CH312_8", 2)

gchvol313@global:k = chnexport:k("CHVOL313", 2)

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

opcode filterBank, a, akkkiip
  sig:a, low:k, range:k, res:k, ifn:i, num:i, icount:i xin
  if icount > num goto out
  ain:a = filterBank(sig, low, range, res, ifn, num, icount + 1)
out:
  kcf:k = low + ((range / num) * (icount - 1))
  kscale:k = table:k(icount - 1, ifn)
  abp:a = butterbp(sig, kcf, kcf * res)
  aout:a = ain + abp * kscale
  xout aout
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
  gch300_1 = randomh:k(0, 1, 1.0)
  gch300_2 = randomi:k(0, 1, 0.2)
  gch300_3 = randomh:k(0, 1, 0.1)
  gch300_4 = randomi:k(0, 1, 0.05)
  gch300_5 = randomh:k(0, 1, 0.03333333333333333)
  gch300_6 = randomi:k(0, 1, 0.025)
  gch300_7 = randomh:k(0, 1, 0.02)
  gch300_8 = randomi:k(0, 1, 0.016666666666666666)
  gchLayer301 = linseg:k(0.0, 5.0, 1.0, 35.0, 0.0, 20.0, 1.0, 20.0, 0.0, 35.0, 1.0, 20.0, 0.0, 25.0, 1.0, 35.0, 0.0, 15.0, 1.0, 50.0, 0.0, 5.0, 1.0, 20.0, 0.0, 15.0, 0)

endin

instr 301
  var5:k = gch300_7 * 2.0 + 8.0
  var6:k = gch300_3 * 10.0 + 24.0
  var7:k = gch300_5 * 2.0 + 6.0
  var8:k = gch300_5 * 16.0 + 17.0
  var9:k = gch300_3 * 3.0 + 5.0
  var10:k = gch300_7 * 15.0 + 32.0
  fseq:k = randomi:k(gMasterClock, 1.0 * gMasterClock, 0.31)
  aenv:a = poscil3:a(1, fseq, 107)
  aenvf:a = poscil3:a(1, fseq, 108)
  kenv:k = downsamp(aenv)
  kenvf:k = downsamp(aenvf)
  gate:k = metro(fseq)
  cycle:k = 1 / var6
  Upper:k = loopseg(cycle, 0, 0.0, 0.0, 100.0, 9.089500427246094, 180.0, 2.918100118637085, 270.0, 9.775199890136719, 310.0, 0.0)
  Lower:k = loopseg(cycle, 0, 0.0, 6.118100166320801, 10.0, 6.118100166320801, 20.0, 3.984800100326538, 30.0, 5.965700149536133, 40.0, 1.3942999839782715, 50.0, 1.3942999839782715, 60.0, 9.546699523925781, 70.0, 9.546699523925781, 100.0, 2.765700101852417, 120.0, 6.194300174713135, 130.0, 8.251399993896484, 140.0, 8.251399993896484, 270.0, 1.7752000093460083, 310.0, 6.346700191497803)
  baser:k = int(var5)
  base:k = samphold:k(baser, gate)
  rindex:k = randomh:k(Lower, Upper, fseq)
  NoteIndex:k = samphold:k(rindex, gate)
  Note:k = table:k(int(NoteIndex), 109, 0, 0, 1)
  pitchA:k = cpspch(base + Note)
  cycle = 1 / var8
  Upper = loopseg(cycle, 0, 0.0, 0.0, 10.0, 7.984799861907959, 20.0, 6.99429988861084, 40.0, 6.232399940490723, 50.0, 1.7371000051498413, 60.0, 7.832399845123291, 70.0, 6.841899871826172, 80.0, 2.1942999362945557, 130.0, 7.679999828338623, 170.0, 2.72760009765625, 220.0, 7.298999786376953, 290.0, 4.251399993896484, 300.0, 3.184799909591675, 310.0, 0.0)
  Lower = loopseg(cycle, 0, 0.0, 0.0, 40.0, 9.965700149536133, 60.0, 2.1942999362945557, 70.0, 1.2799999713897705, 80.0, 8.137100219726562, 130.0, 3.184799909591675, 140.0, 3.184799909591675, 220.0, 9.203800201416016, 230.0, 4.55620002746582, 240.0, 9.051400184631348, 310.0, 0.0)
  baser = int(var7)
  base = samphold:k(baser, gate)
  rindex = randomh:k(Lower, Upper, fseq)
  NoteIndex = samphold:k(rindex, gate)
  Note = table:k(int(NoteIndex), 109, 0, 0, 1)
  pitchB:k = cpspch(base + Note)
  cycle = 1 / var10
  Upper = loopseg(cycle, 0, 0.0, 0.0, 50.0, 12.0, 200.0, 1.0132999420166016, 230.0, 7.413300037384033, 310.0, 0.0)
  Lower = loopseg(cycle, 0, 0.0, 0.0, 30.0, 1.9276000261306763, 40.0, 4.82289981842041, 50.0, 1.7752000093460083, 80.0, 6.194300174713135, 110.0, 3.2990000247955322, 190.0, 8.861000061035156, 230.0, 2.3085999488830566, 310.0, 0.0)
  baser = int(var9)
  base = samphold:k(baser, gate)
  rindex = randomh:k(Lower, Upper, fseq)
  NoteIndex = samphold:k(rindex, gate)
  Note = table:k(int(NoteIndex), 109, 0, 0, 1)
  pitchC:k = cpspch(base + Note)
  cycle = 1 / 20.0
  UpperAmp:k = loopseg(cycle, 0, 0.0, 0.005100000184029341, 20.0, 0.6273000240325928, 50.0, 0.2971000075340271, 90.0, 0.6908000111579895, 170.0, 0.2337000072002411, 240.0, 0.817799985408783, 310.0, 0.0)
  LowerAmp:k = loopseg(cycle, 0, 0.0, 0.005100000184029341, 50.0, 0.6018999814987183, 90.0, 0.8876000046730042, 100.0, 0.6970999836921692, 120.0, 0.27810001373291016, 170.0, 0.85589998960495, 200.0, 0.30979999899864197, 230.0, 0.49399998784065247, 240.0, 0.5764999985694885, 250.0, 0.46860000491142273, 280.0, 0.8876000046730042, 310.0, 0.0)
  ampA:k = randomh:k(LowerAmp, UpperAmp, fseq)
  ampB:k = ampA
  ampC:k = ampA
  if gchLayer301 == 0 goto noplay
  var2:k = gch300_8 * 0.15000000000000002 + 0.85
  sigel:a = a(0)
  siger:a = a(0)
  sigelsum:a = a(0)
  sigersum:a = a(0)
  var18:k = gch300_3 * 1900.0 + 300.0
  var19:k = gch300_5 * 250.0
  var20:k = gch300_4 * 1.4 + 0.1
  var17:k = hpkcEnv(1, var20, 20)
  var17 = var17 * var19 + var18
  var22:k = gch300_3 * 0.15 + 0.1
  var21:k = gch300_5 * 1900.0 + 100.0
  kfj:k = jitter(1.0, 3, 3.0)
  var13:k = gch300_8
  var14:k = gch300_7
  var15:k = gch300_6 * 0.9 + 0.1
  var12:k = randomi:k(var13, var14 + var13, var15)
  kpan:k = limit:k(var12, 0, 1)
  fenvo_1:i = ftgen(0, 0, 8192, 7, 0, 2703, 1, 2744, 0.5, 2745, 0)
  envo1:a = poscil3:a(1, fseq, fenvo_1)
  an1:a = vco2(ampA, pitchA + kfj, 0, 0.5)
  an2:a = vco2(ampB, pitchB + kfj, 0, 0.5)
  an3:a = vco2(ampC, pitchC + kfj, 0, 0.5)
  am:a = envo1 * (an1 + an2 + an3) * 0.333333333333333
  aom:a = moogladder(am, var21 + var17 * kenvf, var22)
  aom = aom * 1.0
  sigel, siger pan2 aom, kpan, 1
  sigelg:a = sigel
  sigerg:a = siger
  var25:k = gch300_8 * 0.09999999999999998 + 0.9
  sigelin:a = sigel
  sigerin:a = siger
  var27:k = gch300_7 * 5000.0 + 4000.0
  var28:k = gch300_5 * 3700.0 + 1700.0
  var29:k = gch300_6 * 3.35 + 0.1
  var26:k = randomi:k(var27, var28 + var27, var29)
  var32:k = gch300_5 * 0.42 + 0.08
  var33:k = gch300_3 * 0.35000000000000003 + 0.3
  var34:k = gch300_4 * 2.1999999999999997 + 0.1
  var31:k = randomi:k(var32, var33 + var32, var34)
  var30:k = gch300_7 * 2055.0 + 1560.0
  Cutoff:k = kenvf * var30 + var26
  var35:k = gch300_5 * 0.30000000000000004 + 0.15
  Resonance:k = kenvf * var35 + var31
  Resonance = limit:k(Resonance, 0, 0.99)
  denorm sigel, siger
  sigel = moogladder(sigel, Cutoff, Resonance)
  siger = moogladder(siger, Cutoff, Resonance)
  sigel = sigel * var25 + sigelin * (1 - var25)
  siger = siger * var25 + sigerin * (1 - var25)
  sigel = ntrpol:a(sigelg, sigel, var2)
  siger = ntrpol:a(sigerg, siger, var2)
  ampout:k = gchLayer301 * 0.8
  ampreverb:k = gchLayer301 * 0.75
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
  gchrms300 = krms / 5000.0
noplay:
endin

instr 302
  gch302_1 = randomh:k(0, 1, 1.0)
  gch302_2 = randomi:k(0, 1, 0.2)
  gch302_3 = randomh:k(0, 1, 0.1)
  gch302_4 = randomi:k(0, 1, 0.05)
  gch302_5 = randomh:k(0, 1, 0.03333333333333333)
  gch302_6 = randomi:k(0, 1, 0.025)
  gch302_7 = randomh:k(0, 1, 0.02)
  gch302_8 = randomi:k(0, 1, 0.016666666666666666)
  gchLayer303 = linseg:k(0.0, 45.0, 0.0, 14.973899841308594, 0.4902999997138977, 60.026100158691406, 0.0, 30.0, 0.0, 29.965194702148438, 0.43389999866485596, 65.03480529785156, 0.0, 20.0, 0.0, 5.339691162109375, 0.659600019454956, 19.660308837890625, 0.0, 10.0, 0)

endin

instr 303
  if gchLayer303 == 0 goto noplay
  var39:k = gch302_5 * 2.0 + 8.0
  var40:k = gch302_7 * 10.0 + 24.0
  var41:k = gch302_3 * 2.0 + 6.0
  var42:k = gch302_3 * 16.0 + 17.0
  var43:k = gch302_7 * 3.0 + 5.0
  var44:k = gch302_5 * 15.0 + 32.0
  fseq:k = randomi:k(0.01, 1.0 * 0.01, 0.31)
  aenv:a = poscil3:a(1, fseq, 110)
  aenvf:a = poscil3:a(1, fseq, 111)
  kenv:k = downsamp(aenv)
  kenvf:k = downsamp(aenvf)
  gate:k = metro(fseq)
  cycle:k = 1 / var40
  Upper:k = loopseg(cycle, 0, 0.0, 0.0, 30.0, 5.508600234985352, 40.0, 6.651400089263916, 50.0, 7.489500045776367, 60.0, 7.489500045776367, 70.0, 8.403800010681152, 80.0, 8.479999542236328, 90.0, 8.937100410461426, 100.0, 9.089500427246094, 140.0, 5.28000020980835, 150.0, 4.365699768066406, 160.0, 3.680000066757202, 170.0, 3.222899913787842, 180.0, 2.918100118637085, 190.0, 2.765700101852417, 200.0, 2.918100118637085, 210.0, 3.680000066757202, 220.0, 4.44189977645874, 230.0, 5.737100124359131, 240.0, 6.72760009765625, 250.0, 8.175200462341309, 260.0, 9.16569995880127, 270.0, 9.775199890136719, 280.0, 8.861000061035156, 290.0, 4.2133002281188965, 300.0, 1.1656999588012695, 310.0, 0.0)
  Lower:k = loopseg(cycle, 0, 0.0, 6.118100166320801, 10.0, 4.518099784851074, 20.0, 3.756200075149536, 30.0, 2.3847999572753906, 40.0, 1.3942999839782715, 50.0, 1.0132999420166016, 60.0, 0.32760000228881836, 70.0, 1.1656999588012695, 80.0, 1.5467000007629395, 90.0, 2.0037999153137207, 100.0, 2.765700101852417, 110.0, 4.1371002197265625, 120.0, 6.194300174713135, 130.0, 7.870500087738037, 140.0, 8.251399993896484, 150.0, 8.708600044250488, 160.0, 8.937100410461426, 170.0, 9.013299942016602, 180.0, 8.403800010681152, 190.0, 7.946700096130371, 200.0, 6.880000114440918, 210.0, 6.270500183105469, 220.0, 4.89900016784668, 230.0, 3.83240008354187, 240.0, 3.222899913787842, 250.0, 3.146699905395508, 260.0, 2.99429988861084, 270.0, 2.99429988861084, 280.0, 3.146699905395508, 290.0, 3.222899913787842, 300.0, 5.127600193023682, 310.0, 6.346700191497803)
  baser:k = int(var39)
  base:k = samphold:k(baser, gate)
  rindex:k = randomh:k(Lower, Upper, fseq)
  NoteIndex:k = samphold:k(rindex, gate)
  Note:k = table:k(int(NoteIndex), 112, 0, 0, 1)
  pitchA:k = cpspch(base + Note)
  cycle = 1 / var42
  Upper = loopseg(cycle, 0, 0.0, 0.0, 10.0, 7.984799861907959, 20.0, 6.99429988861084, 40.0, 6.232399940490723, 50.0, 1.7371000051498413, 60.0, 7.832399845123291, 70.0, 5.3942999839782715, 80.0, 2.1942999362945557, 100.0, 6.689499855041504, 110.0, 7.146699905395508, 120.0, 7.756199836730957, 130.0, 7.679999828338623, 140.0, 5.851399898529053, 150.0, 5.3942999839782715, 160.0, 3.260999917984009, 170.0, 2.72760009765625, 180.0, 3.641900062561035, 190.0, 4.403800010681152, 200.0, 5.698999881744385, 210.0, 6.918099880218506, 220.0, 7.298999786376953, 290.0, 4.251399993896484, 300.0, 3.184799909591675, 310.0, 0.0)
  Lower = loopseg(cycle, 0, 0.0, 0.0, 40.0, 9.965700149536133, 130.0, 3.184799909591675, 140.0, 3.337100028991699, 150.0, 4.251399993896484, 220.0, 9.203800201416016, 230.0, 4.55620002746582, 240.0, 9.051400184631348, 310.0, 0.0)
  baser = int(var41)
  base = samphold:k(baser, gate)
  rindex = randomh:k(Lower, Upper, fseq)
  NoteIndex = samphold:k(rindex, gate)
  Note = table:k(int(NoteIndex), 112, 0, 0, 1)
  pitchB:k = cpspch(base + Note)
  cycle = 1 / var44
  Upper = loopseg(cycle, 0, 0.0, 0.0, 30.0, 5.432400226593018, 50.0, 12.0, 200.0, 1.0132999420166016, 230.0, 7.413300037384033, 310.0, 0.0)
  Lower = loopseg(cycle, 0, 0.0, 0.0, 30.0, 1.9276000261306763, 50.0, 6.0, 190.0, 8.861000061035156, 230.0, 2.3085999488830566, 310.0, 0.0)
  baser = int(var43)
  base = samphold:k(baser, gate)
  rindex = randomh:k(Lower, Upper, fseq)
  NoteIndex = samphold:k(rindex, gate)
  Note = table:k(int(NoteIndex), 112, 0, 0, 1)
  pitchC:k = cpspch(base + Note)
  cycle = 1 / 20.0
  UpperAmp:k = loopseg(cycle, 0, 0.0, 0.005100000184029341, 20.0, 0.6273000240325928, 50.0, 0.2971000075340271, 60.0, 0.6527000069618225, 70.0, 0.7161999940872192, 80.0, 0.7605999708175659, 90.0, 0.6908000111579895, 100.0, 0.608299970626831, 110.0, 0.5130000114440918, 120.0, 0.5130000114440918, 130.0, 0.5321000218391418, 140.0, 0.6018999814987183, 150.0, 0.6780999898910522, 160.0, 0.741599977016449, 170.0, 0.6780999898910522, 180.0, 0.6146000027656555, 190.0, 0.5828999876976013, 200.0, 0.5256999731063843, 210.0, 0.5637999773025513, 220.0, 0.7225000262260437, 230.0, 0.7986999750137329, 240.0, 0.7986999750137329, 250.0, 0.7479000091552734, 260.0, 0.5511000156402588, 270.0, 0.3352000117301941, 280.0, 0.367000013589859, 290.0, 0.3416000008583069, 310.0, 0.0)
  LowerAmp:k = loopseg(cycle, 0, 0.0, 0.005100000184029341, 30.0, 0.6589999794960022, 40.0, 0.6399999856948853, 50.0, 0.6018999814987183, 60.0, 0.7351999878883362, 70.0, 0.8113999962806702, 80.0, 0.8686000108718872, 90.0, 0.8876000046730042, 100.0, 0.6970999836921692, 110.0, 0.32249999046325684, 120.0, 0.27810001373291016, 130.0, 0.35429999232292175, 140.0, 0.46860000491142273, 150.0, 0.5764999985694885, 160.0, 0.8748999834060669, 170.0, 0.85589998960495, 180.0, 0.7161999940872192, 190.0, 0.5637999773025513, 200.0, 0.30979999899864197, 210.0, 0.290800005197525, 220.0, 0.367000013589859, 230.0, 0.49399998784065247, 240.0, 0.5764999985694885, 250.0, 0.46860000491142273, 260.0, 0.5637999773025513, 270.0, 0.703499972820282, 280.0, 0.8876000046730042, 290.0, 0.8051000237464905, 300.0, 0.7732999920845032, 310.0, 0.0)
  ampA:k = randomh:k(LowerAmp, UpperAmp, fseq)
  ampB:k = ampA
  ampC:k = ampA
  var36:k = gch302_6 * 0.15000000000000002 + 0.85
  sigel:a = a(0)
  siger:a = a(0)
  sigelsum:a = a(0)
  sigersum:a = a(0)
  var52:k = gch302_5 * 1300.0 + 900.0
  var53:k = gch302_3 * 250.0
  var54:k = gch302_4 * 1.4 + 0.1
  var51:k = hpkcEnv(1, var54, 20)
  var51 = var51 * var53 + var52
  var56:k = gch302_5 * 0.15 + 0.1
  var55:k = gch302_7 * 1100.0 + 900.0
  kfj:k = jitter(1.0, 3, 3.0)
  var47:k = gch302_6
  var48:k = gch302_7
  var49:k = gch302_8 * 0.9 + 0.1
  var46:k = randomi:k(var47, var48 + var47, var49)
  kpan:k = limit:k(var46, 0, 1)
  fenvo_1:i = ftgen(0, 0, 8192, 7, 0, 2703, 1, 2744, 0.5, 2745, 0)
  envo1:a = poscil3:a(1, fseq, fenvo_1)
  an1:a = vco2(ampA, pitchA + kfj, 0, 0.5)
  an2:a = vco2(ampB, pitchB + kfj, 0, 0.5)
  an3:a = vco2(ampC, pitchC + kfj, 0, 0.5)
  am:a = envo1 * (an1 + an2 + an3) * 0.333333333333333
  aom:a = moogladder(am, var55 + var51 * kenvf, var56)
  aom = aom * 1.0
  sigel, siger pan2 aom, kpan, 1
  sigelg:a = sigel
  sigerg:a = siger
  var59:k = gch302_8 * 0.09999999999999998 + 0.9
  sigelin:a = sigel
  sigerin:a = siger
  var61:k = gch302_3 * 2255.0 + 1000.0
  var62:k = gch302_5 * 1270.0 + 930.0
  var63:k = gch302_3 * 6.9 + 0.1
  var60:k = randomi:k(var61, var62 + var61, var63)
  var66:k = gch302_7 * 250.0 + 50.0
  var67:k = gch302_5 * 35.0 + 30.0
  var68:k = gch302_6 * 3.9 + 0.1
  var65:k = randomi:k(var66, var67 + var66, var68)
  var64:k = gch302_7 * 0.1499999999999999 + 0.8
  sigel = wguide1(sigel, var65, var60, var64)
  siger = wguide1(siger, var65, var60, var64)
  sigel = sigel * var59 + sigelin * (1 - var59)
  siger = siger * var59 + sigerin * (1 - var59)
  sigel = ntrpol:a(sigelg, sigel, var36)
  siger = ntrpol:a(sigerg, siger, var36)
  ampout:k = gchLayer303 * 0.7174602651091502
  ampreverb:k = gchLayer303 * 0.691111062985881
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
  gchrms302 = krms / 5000.0
noplay:
endin

instr 304
  gch304_1 = randomh:k(0, 1, 1.0)
  gch304_2 = randomi:k(0, 1, 0.2)
  gch304_3 = randomh:k(0, 1, 0.1)
  gch304_4 = randomi:k(0, 1, 0.05)
  gch304_5 = randomh:k(0, 1, 0.03333333333333333)
  gch304_6 = randomi:k(0, 1, 0.025)
  gch304_7 = randomh:k(0, 1, 0.02)
  gch304_8 = randomi:k(0, 1, 0.016666666666666666)
  gchLayer305 = linseg:k(0.0, 45.0, 0.0, 90.10450744628906, 0.3474000096321106, 109.89549255371094, 0.0, 25.0, 0.0, 5.348388671875, 0.5450000166893005, 19.651611328125, 0.0, 5.0, 0)

endin

instr 305
  if gchLayer305 == 0 goto noplay
  var72:k = gch304_3 * 2.0 + 8.0
  var73:k = gch304_5 * 10.0 + 24.0
  var74:k = gch304_7 * 2.0 + 6.0
  var75:k = gch304_7 * 16.0 + 17.0
  var76:k = gch304_5 * 3.0 + 5.0
  var77:k = gch304_3 * 15.0 + 32.0
  fseq:k = randomi:k(0.01, 1.0 * 0.01, 0.31)
  aenv:a = poscil3:a(1, fseq, 113)
  aenvf:a = poscil3:a(1, fseq, 114)
  kenv:k = downsamp(aenv)
  kenvf:k = downsamp(aenvf)
  gate:k = metro(fseq)
  cycle:k = 1 / var73
  Upper:k = loopseg(cycle, 0, 0.0, 0.0, 60.0, 7.489500045776367, 160.0, 3.680000066757202, 240.0, 6.72760009765625, 290.0, 4.2133002281188965, 300.0, 1.1656999588012695, 310.0, 0.0)
  Lower:k = loopseg(cycle, 0, 0.0, 6.118100166320801, 60.0, 0.32760000228881836, 120.0, 6.194300174713135, 160.0, 8.937100410461426, 240.0, 3.222899913787842, 290.0, 3.222899913787842, 300.0, 5.127600193023682, 310.0, 6.346700191497803)
  baser:k = int(var72)
  base:k = samphold:k(baser, gate)
  rindex:k = randomh:k(Lower, Upper, fseq)
  NoteIndex:k = samphold:k(rindex, gate)
  Note:k = table:k(int(NoteIndex), 115, 0, 0, 1)
  pitchA:k = cpspch(base + Note)
  cycle = 1 / var75
  Upper = loopseg(cycle, 0, 0.0, 0.0, 20.0, 6.99429988861084, 80.0, 2.1942999362945557, 130.0, 7.756199836730957, 140.0, 7.679999828338623, 170.0, 3.946700096130371, 220.0, 7.298999786376953, 290.0, 4.251399993896484, 300.0, 3.184799909591675, 310.0, 0.0)
  Lower = loopseg(cycle, 0, 0.0, 0.0, 40.0, 9.965700149536133, 130.0, 3.184799909591675, 140.0, 3.108599901199341, 220.0, 9.203800201416016, 230.0, 4.55620002746582, 240.0, 9.051400184631348, 310.0, 0.0)
  baser = int(var74)
  base = samphold:k(baser, gate)
  rindex = randomh:k(Lower, Upper, fseq)
  NoteIndex = samphold:k(rindex, gate)
  Note = table:k(int(NoteIndex), 115, 0, 0, 1)
  pitchB:k = cpspch(base + Note)
  cycle = 1 / var77
  Upper = loopseg(cycle, 0, 0.0, 0.0, 30.0, 5.432400226593018, 200.0, 1.0132999420166016, 230.0, 7.413300037384033, 310.0, 0.0)
  Lower = loopseg(cycle, 0, 0.0, 0.0, 190.0, 8.861000061035156, 310.0, 0.0)
  baser = int(var76)
  base = samphold:k(baser, gate)
  rindex = randomh:k(Lower, Upper, fseq)
  NoteIndex = samphold:k(rindex, gate)
  Note = table:k(int(NoteIndex), 115, 0, 0, 1)
  pitchC:k = cpspch(base + Note)
  cycle = 1 / 20.0
  UpperAmp:k = loopseg(cycle, 0, 0.0, 0.005100000184029341, 20.0, 0.6273000240325928, 50.0, 0.2971000075340271, 90.0, 0.6908000111579895, 130.0, 0.5321000218391418, 160.0, 0.741599977016449, 200.0, 0.5256999731063843, 230.0, 0.7986999750137329, 270.0, 0.3352000117301941, 290.0, 0.3416000008583069, 310.0, 0.0)
  LowerAmp:k = loopseg(cycle, 0, 0.0, 0.005100000184029341, 30.0, 0.6589999794960022, 50.0, 0.6018999814987183, 90.0, 0.8876000046730042, 130.0, 0.35429999232292175, 160.0, 0.8748999834060669, 200.0, 0.30979999899864197, 280.0, 0.8876000046730042, 310.0, 0.0)
  ampA:k = randomh:k(LowerAmp, UpperAmp, fseq)
  ampB:k = ampA
  ampC:k = ampA
  var69:k = gch304_4 * 0.15000000000000002 + 0.85
  sigel:a = a(0)
  siger:a = a(0)
  sigelsum:a = a(0)
  sigersum:a = a(0)
  var85:k = gch304_7 * 1300.0 + 900.0
  var86:k = gch304_5 * 250.0
  var87:k = gch304_6 * 1.4 + 0.1
  var84:k = hpkcEnv(1, var87, 20)
  var84 = var84 * var86 + var85
  var89:k = gch304_7 * 0.15 + 0.1
  var88:k = gch304_5 * 1900.0 + 100.0
  kfj:k = jitter(1.0, 3, 3.0)
  var80:k = gch304_8
  var81:k = gch304_7
  var82:k = gch304_6 * 0.9 + 0.1
  var79:k = randomi:k(var80, var81 + var80, var82)
  kpan:k = limit:k(var79, 0, 1)
  fenvo_1:i = ftgen(0, 0, 8192, 7, 0, 2703, 1, 2744, 0.5, 2745, 0)
  envo1:a = poscil3:a(1, fseq, fenvo_1)
  an1:a = vco2(ampA, pitchA + kfj, 0, 0.5)
  an2:a = vco2(ampB, pitchB + kfj, 0, 0.5)
  an3:a = vco2(ampC, pitchC + kfj, 0, 0.5)
  am:a = envo1 * (an1 + an2 + an3) * 0.333333333333333
  aom:a = moogladder(am, var88 + var84 * kenvf, var89)
  aom = aom * 1.0
  sigel, siger pan2 aom, kpan, 1
  sigelg:a = sigel
  sigerg:a = siger
  var92:k = gch304_8 * 0.09999999999999998 + 0.9
  sigelin:a = sigel
  sigerin:a = siger
  var94:k = gch304_7 * 2255.0 + 1000.0
  var95:k = gch304_5 * 1270.0 + 930.0
  var96:k = gch304_6 * 6.9 + 0.1
  var93:k = randomi:k(var94, var95 + var94, var96)
  var99:k = gch304_3 * 230.0 + 20.0
  var100:k = gch304_5 * 35.0 + 30.0
  var101:k = gch304_4 * 3.9 + 0.1
  var98:k = randomi:k(var99, var100 + var99, var101)
  var97:k = gch304_5 * 0.1499999999999999 + 0.8
  sigel = wguide1(sigel, var98, var93, var97)
  siger = wguide1(siger, var98, var93, var97)
  sigel = sigel * var92 + sigelin * (1 - var92)
  siger = siger * var92 + sigerin * (1 - var92)
  var102:k = gch304_8 * 0.09999999999999998 + 0.9
  sigelin = sigel
  sigerin = siger
  var104:k = gch304_3 * 8900.0 + 100.0
  var105:k = gch304_5 * 3700.0 + 1700.0
  var106:k = gch304_4 * 3.35 + 0.1
  var103:k = randomi:k(var104, var105 + var104, var106)
  var109:k = gch304_5 * 0.42 + 0.08
  var110:k = gch304_7 * 0.35000000000000003 + 0.3
  var111:k = gch304_6 * 2.1999999999999997 + 0.1
  var108:k = randomi:k(var109, var110 + var109, var111)
  var107:k = gch304_7 * 3515.0 + 100.0
  Cutoff:k = kenvf * var107 + var103
  var112:k = gch304_7 * 0.30000000000000004 + 0.15
  Resonance:k = kenvf * var112 + var108
  Resonance = limit:k(Resonance, 0, 0.99)
  denorm sigel
  sigel = moogladder(sigel, Cutoff, Resonance)
  siger = sigel
  sigel = sigel * var102 + sigelin * (1 - var102)
  siger = siger * var102 + sigerin * (1 - var102)
  sigel = ntrpol:a(sigelg, sigel, var69)
  siger = ntrpol:a(sigerg, siger, var69)
  ampout:k = gchLayer305 * 0.6420634427083256
  ampreverb:k = gchLayer305 * 0.5958729715322079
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
  gch306_1 = loopseg(1.0, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0)
  gch306_2 = loopseg(0.2, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0)
  gch306_3 = loopseg(0.1, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0)
  gch306_4 = loopseg(0.05, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0)
  gch306_5 = loopseg(0.0333, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0)
  gch306_6 = loopseg(0.025, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0)
  gch306_7 = loopseg(0.02, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0)
  gch306_8 = loopseg(0.0167, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0)
  gchLayer307 = linseg:k(0.0, 9.886799812316895, 0.6279000043869019, 10.113200187683105, 1.0, 9.703800201416016, 0.571399986743927, 10.296199798583984, 0.0, 5.8188018798828125, 0.5996000170707703, 14.181198120117188, 1.0, 12.822303771972656, 0.6843000054359436, 7.177696228027344, 0.0, 4.581901550292969, 0.4867999851703644, 7.404197692871094, 0.7689999938011169, 8.013900756835938, 1.0, 15.287498474121094, 0.5996000170707703, 4.712501525878906, 0.0, 15.0, 0.0, 60.0, 0.0, 50.0, 0.0, 20.0, 1.0, 20.0, 0.0, 15.0, 0)

endin

instr 307
  gchLayer307 = linseg:k(0.0, 9.886799812316895, 0.6279000043869019, 10.113200187683105, 1.0, 9.703800201416016, 0.571399986743927, 10.296199798583984, 0.0, 5.8188018798828125, 0.5996000170707703, 14.181198120117188, 1.0, 12.822303771972656, 0.6843000054359436, 7.177696228027344, 0.0, 4.581901550292969, 0.4867999851703644, 7.404197692871094, 0.7689999938011169, 8.013900756835938, 1.0, 15.287498474121094, 0.5996000170707703, 4.712501525878906, 0.0, 15.0, 0.0, 60.0, 0.0, 50.0, 0.0, 20.0, 1.0, 20.0, 0.0, 15.0, 0)

  gchrms306 = gchLayer307
endin

instr 308
  gch308_1 = loopseg(1.0, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0)
  gch308_2 = loopseg(0.2, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0)
  gch308_3 = loopseg(0.1, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0)
  gch308_4 = loopseg(0.05, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0)
  gch308_5 = loopseg(0.0333, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0)
  gch308_6 = loopseg(0.025, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0)
  gch308_7 = loopseg(0.02, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0)
  gch308_8 = loopseg(0.0167, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0)
  gchLayer309 = linseg:k(0.0, 100.0, 0.0, 79.96519470214844, 0.6542999744415283, 85.03480529785156, 0.0, 15.0, 0.0, 5.148101806640625, 0.7390000224113464, 14.851898193359375, 0)

endin

instr 309
  gchLayer309 = linseg:k(0.0, 100.0, 0.0, 79.96519470214844, 0.6542999744415283, 85.03480529785156, 0.0, 15.0, 0.0, 5.148101806640625, 0.7390000224113464, 14.851898193359375, 0)

  gchrms308 = gchLayer309
endin

instr 310
  gch310_1 = loopseg(1.0, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0)
  gch310_2 = loopseg(0.2, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0)
  gch310_3 = loopseg(0.1, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0)
  gch310_4 = loopseg(0.05, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0)
  gch310_5 = loopseg(0.0333, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0)
  gch310_6 = loopseg(0.025, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0)
  gch310_7 = loopseg(0.02, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0)
  gch310_8 = loopseg(0.0167, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0)
  gchLayer311 = linseg:k(0.0, 60.19160079956055, 0.3986000120639801, 59.80839920043945, 0.0, 125.0, 0.0, 30.348388671875, 0.5396999716758728, 19.651611328125, 0.0, 5.0, 0)

endin

instr 311
  gchLayer311 = linseg:k(0.0, 60.19160079956055, 0.3986000120639801, 59.80839920043945, 0.0, 125.0, 0.0, 30.348388671875, 0.5396999716758728, 19.651611328125, 0.0, 5.0, 0)

  gchrms310 = gchLayer311
endin

instr 312
  gch312_1 = loopseg(1.0, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0)
  gch312_2 = loopseg(0.2, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0)
  gch312_3 = loopseg(0.1, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0)
  gch312_4 = loopseg(0.05, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0)
  gch312_5 = loopseg(0.0333, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0)
  gch312_6 = loopseg(0.025, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0)
  gch312_7 = loopseg(0.02, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0)
  gch312_8 = loopseg(0.0167, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0)
  gchLayer313 = linseg:k(0.0, 100.0, 0.0, 40.11320495605469, 0.566100001335144, 39.88679504394531, 0.0, 40.252593994140625, 0.6507999897003174, 44.747406005859375, 0.0, 10.0, 0.0, 5.357086181640625, 0.7354999780654907, 19.642913818359375, 0)

endin

instr 313
  gchLayer313 = linseg:k(0.0, 100.0, 0.0, 40.11320495605469, 0.566100001335144, 39.88679504394531, 0.0, 40.252593994140625, 0.6507999897003174, 44.747406005859375, 0.0, 10.0, 0.0, 5.357086181640625, 0.7354999780654907, 19.642913818359375, 0)

  gchrms312 = gchLayer313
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
  outs (siglo / 45511)*4, (sigro / 45511)*4
  zacl 0, 10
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
i 312 0.0 300
i 313 0.0 300
i 400 0   300
i 401 0   300
</CsScore>
</CsoundSynthesizer>
