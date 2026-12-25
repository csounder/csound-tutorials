<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lst-cube-of-waves-modern.csd: Cube of 27 Waves
// Jeanette C. From The Csound Catalog: Last Finds. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 3456, -23, "angel_cube1.ftable")
Tab3@global:i = ftgen(3, 0, 64, -23, "cube_pos.ftable")
Tab100@global:i = ftgen(100, 0, 128, -2, -1)
Tab101@global:i = ftgen(101, 0, 256, 16, 0, 256, 0, 1)
Tab102@global:i = ftgen(102, 0, 256, 16, 0, 256, 1, 1)
Tab103@global:i = ftgen(103, 0, 256, 16, 0, 256, 1.125, 1)
Tab104@global:i = ftgen(104, 0, 256, 16, 0, 256, 1.25, 1)
Tab105@global:i = ftgen(105, 0, 256, 16, 0, 256, 1.375, 1)
Tab106@global:i = ftgen(106, 0, 256, 16, 0, 256, 1.5, 1)
Tab107@global:i = ftgen(107, 0, 256, 16, 0, 256, 1.625, 1)
Tab108@global:i = ftgen(108, 0, 256, 16, 0, 256, 1.75, 1)
Tab109@global:i = ftgen(109, 0, 256, 16, 0, 256, 1.875, 1)
Tab110@global:i = ftgen(110, 0, 256, 16, 0, 256, 2, 1)
Tab111@global:i = ftgen(111, 0, 256, 16, 0, 256, 2.125, 1)
Tab112@global:i = ftgen(112, 0, 256, 16, 0, 256, 2.25, 1)
Tab113@global:i = ftgen(113, 0, 256, 16, 0, 256, 2.375, 1)
Tab114@global:i = ftgen(114, 0, 256, 16, 0, 256, 2.5, 1)
Tab115@global:i = ftgen(115, 0, 256, 16, 0, 256, 2.625, 1)
Tab116@global:i = ftgen(116, 0, 256, 16, 0, 256, 2.75, 1)
Tab117@global:i = ftgen(117, 0, 256, 16, 0, 256, 2.875, 1)
Tab118@global:i = ftgen(118, 0, 256, 16, 0, 256, 3, 1)
Tab119@global:i = ftgen(119, 0, 256, 16, 0, 256, 3.125, 1)
Tab120@global:i = ftgen(120, 0, 256, 16, 0, 256, 3.25, 1)
Tab121@global:i = ftgen(121, 0, 256, 16, 0, 256, 3.375, 1)
Tab122@global:i = ftgen(122, 0, 256, 16, 0, 256, 3.5, 1)
Tab123@global:i = ftgen(123, 0, 256, 16, 0, 256, 3.625, 1)
Tab124@global:i = ftgen(124, 0, 256, 16, 0, 256, 3.75, 1)
Tab125@global:i = ftgen(125, 0, 256, 16, 0, 256, 3.875, 1)
Tab126@global:i = ftgen(126, 0, 256, 16, 0, 256, 4, 1)
Tab127@global:i = ftgen(127, 0, 256, 16, 0, 256, 4.125, 1)
Tab128@global:i = ftgen(128, 0, 256, 16, 0, 256, 4.25, 1)
Tab129@global:i = ftgen(129, 0, 256, 16, 0, 256, 4.375, 1)
Tab130@global:i = ftgen(130, 0, 256, 16, 0, 256, 4.5, 1)
Tab131@global:i = ftgen(131, 0, 256, 16, 0, 256, 4.625, 1)
Tab132@global:i = ftgen(132, 0, 256, 16, 0, 256, 4.75, 1)
Tab133@global:i = ftgen(133, 0, 256, 16, 0, 256, 4.875, 1)
Tab134@global:i = ftgen(134, 0, 256, 16, 0, 256, 5, 1)
Tab135@global:i = ftgen(135, 0, 256, 16, 0, 256, 5.125, 1)
Tab136@global:i = ftgen(136, 0, 256, 16, 0, 256, 5.25, 1)
Tab137@global:i = ftgen(137, 0, 256, 16, 0, 256, 5.375, 1)
Tab138@global:i = ftgen(138, 0, 256, 16, 0, 256, 5.5, 1)
Tab139@global:i = ftgen(139, 0, 256, 16, 0, 256, 5.625, 1)
Tab140@global:i = ftgen(140, 0, 256, 16, 0, 256, 5.75, 1)
Tab141@global:i = ftgen(141, 0, 256, 16, 0, 256, 5.875, 1)
Tab142@global:i = ftgen(142, 0, 256, 16, 0, 256, 6, 1)
Tab143@global:i = ftgen(143, 0, 256, 16, 0, 256, 6.125, 1)
Tab144@global:i = ftgen(144, 0, 256, 16, 0, 256, 6.25, 1)
Tab145@global:i = ftgen(145, 0, 256, 16, 0, 256, 6.375, 1)
Tab146@global:i = ftgen(146, 0, 256, 16, 0, 256, 6.5, 1)
Tab147@global:i = ftgen(147, 0, 256, 16, 0, 256, 6.625, 1)
Tab148@global:i = ftgen(148, 0, 256, 16, 0, 256, 6.75, 1)
Tab149@global:i = ftgen(149, 0, 256, 16, 0, 256, 6.875, 1)
Tab150@global:i = ftgen(150, 0, 256, 16, 0, 256, 7, 1)
Tab151@global:i = ftgen(151, 0, 256, 16, 0, 256, 7.125, 1)
Tab152@global:i = ftgen(152, 0, 256, 16, 0, 256, 7.25, 1)
Tab153@global:i = ftgen(153, 0, 256, 16, 0, 256, 7.375, 1)
Tab154@global:i = ftgen(154, 0, 256, 16, 0, 256, 7.5, 1)
Tab155@global:i = ftgen(155, 0, 256, 16, 0, 256, 7.625, 1)
Tab156@global:i = ftgen(156, 0, 256, 16, 0, 256, 7.75, 1)
Tab157@global:i = ftgen(157, 0, 256, 16, 0, 256, 7.875, 1)
Tab158@global:i = ftgen(158, 0, 256, 16, 0, 256, 8, 1)
Tab159@global:i = ftgen(159, 0, 256, 16, 0, 256, 8.125, 1)
Tab160@global:i = ftgen(160, 0, 256, 16, 0, 256, 8.25, 1)
Tab161@global:i = ftgen(161, 0, 256, 16, 0, 256, 8.375, 1)
Tab162@global:i = ftgen(162, 0, 256, 16, 0, 256, 8.5, 1)
Tab163@global:i = ftgen(163, 0, 256, 16, 0, 256, 8.625, 1)
Tab164@global:i = ftgen(164, 0, 256, 16, 0, 256, 8.75, 1)
Tab165@global:i = ftgen(165, 0, 256, 16, 0, 256, 8.875, 1)
Tab166@global:i = ftgen(166, 0, 256, 16, 0, 256, 9, 1)
Tab167@global:i = ftgen(167, 0, 256, 16, 0, 256, 9.125, 1)
Tab168@global:i = ftgen(168, 0, 256, 16, 0, 256, 9.25, 1)
Tab169@global:i = ftgen(169, 0, 256, 16, 0, 256, 9.375, 1)
Tab170@global:i = ftgen(170, 0, 256, 16, 0, 256, 9.5, 1)
Tab171@global:i = ftgen(171, 0, 256, 16, 0, 256, 9.625, 1)
Tab172@global:i = ftgen(172, 0, 256, 16, 0, 256, 9.75, 1)
Tab173@global:i = ftgen(173, 0, 256, 16, 0, 256, 9.875, 1)
Tab174@global:i = ftgen(174, 0, 256, 16, 0, 256, 10, 1)
Tab175@global:i = ftgen(175, 0, 256, 16, 0, 256, 10.125, 1)
Tab176@global:i = ftgen(176, 0, 256, 16, 0, 256, 10.25, 1)
Tab177@global:i = ftgen(177, 0, 256, 16, 0, 256, 10.375, 1)
Tab178@global:i = ftgen(178, 0, 256, 16, 0, 256, 10.5, 1)
Tab179@global:i = ftgen(179, 0, 256, 16, 0, 256, 10.625, 1)
Tab180@global:i = ftgen(180, 0, 256, 16, 0, 256, 10.75, 1)
Tab181@global:i = ftgen(181, 0, 256, 16, 0, 256, 10.875, 1)
Tab182@global:i = ftgen(182, 0, 256, 16, 0, 256, 11, 1)
Tab183@global:i = ftgen(183, 0, 256, 16, 0, 256, 11.125, 1)
Tab184@global:i = ftgen(184, 0, 256, 16, 0, 256, 11.25, 1)
Tab185@global:i = ftgen(185, 0, 256, 16, 0, 256, 11.375, 1)
Tab186@global:i = ftgen(186, 0, 256, 16, 0, 256, 11.5, 1)
Tab187@global:i = ftgen(187, 0, 256, 16, 0, 256, 11.625, 1)
Tab188@global:i = ftgen(188, 0, 256, 16, 0, 256, 11.75, 1)
Tab189@global:i = ftgen(189, 0, 256, 16, 0, 256, 11.875, 1)
Tab190@global:i = ftgen(190, 0, 256, 16, 0, 256, 12, 1)
Tab191@global:i = ftgen(191, 0, 256, 16, 0, 256, 12.125, 1)
Tab192@global:i = ftgen(192, 0, 256, 16, 0, 256, 12.25, 1)
Tab193@global:i = ftgen(193, 0, 256, 16, 0, 256, 12.375, 1)
Tab194@global:i = ftgen(194, 0, 256, 16, 0, 256, 12.5, 1)
Tab195@global:i = ftgen(195, 0, 256, 16, 0, 256, 12.625, 1)
Tab196@global:i = ftgen(196, 0, 256, 16, 0, 256, 12.75, 1)
Tab197@global:i = ftgen(197, 0, 256, 16, 0, 256, 12.875, 1)
Tab198@global:i = ftgen(198, 0, 256, 16, 0, 256, 13, 1)
Tab199@global:i = ftgen(199, 0, 256, 16, 0, 256, 13.125, 1)
Tab200@global:i = ftgen(200, 0, 256, 16, 0, 256, 13.25, 1)
Tab201@global:i = ftgen(201, 0, 256, 16, 0, 256, 13.375, 1)
Tab202@global:i = ftgen(202, 0, 256, 16, 0, 256, 13.5, 1)
Tab203@global:i = ftgen(203, 0, 256, 16, 0, 256, 13.625, 1)
Tab204@global:i = ftgen(204, 0, 256, 16, 0, 256, 13.75, 1)
Tab205@global:i = ftgen(205, 0, 256, 16, 0, 256, 13.875, 1)
Tab206@global:i = ftgen(206, 0, 256, 16, 0, 256, 14, 1)
Tab207@global:i = ftgen(207, 0, 256, 16, 0, 256, 14.125, 1)
Tab208@global:i = ftgen(208, 0, 256, 16, 0, 256, 14.25, 1)
Tab209@global:i = ftgen(209, 0, 256, 16, 0, 256, 14.375, 1)
Tab210@global:i = ftgen(210, 0, 256, 16, 0, 256, 14.5, 1)
Tab211@global:i = ftgen(211, 0, 256, 16, 0, 256, 14.625, 1)
Tab212@global:i = ftgen(212, 0, 256, 16, 0, 256, 14.75, 1)
Tab213@global:i = ftgen(213, 0, 256, 16, 0, 256, 14.875, 1)
Tab214@global:i = ftgen(214, 0, 256, 16, 0, 256, 15, 1)
Tab215@global:i = ftgen(215, 0, 256, 16, 0, 256, 15.125, 1)
Tab216@global:i = ftgen(216, 0, 256, 16, 0, 256, 15.25, 1)
Tab217@global:i = ftgen(217, 0, 256, 16, 0, 256, 15.375, 1)
Tab218@global:i = ftgen(218, 0, 256, 16, 0, 256, 15.5, 1)
Tab219@global:i = ftgen(219, 0, 256, 16, 0, 256, 15.625, 1)
Tab220@global:i = ftgen(220, 0, 256, 16, 0, 256, 15.75, 1)
Tab221@global:i = ftgen(221, 0, 256, 16, 0, 256, 15.875, 1)
Tab222@global:i = ftgen(222, 0, 256, 16, 0, 256, 16, 1)
Tab223@global:i = ftgen(223, 0, 256, 16, 0, 256, 16.125, 1)
Tab224@global:i = ftgen(224, 0, 256, 16, 0, 256, 16.25, 1)
Tab225@global:i = ftgen(225, 0, 256, 16, 0, 256, 16.375, 1)
Tab226@global:i = ftgen(226, 0, 256, 16, 0, 256, 16.5, 1)
Tab227@global:i = ftgen(227, 0, 256, 16, 0, 256, 16.625, 1)
Tab228@global:i = ftgen(228, 0, 256, 16, 0, 256, 16.75, 1)

opcode m_cubicon(kpitch:k, mx0:k, my0:k, mz0:k, morph:k, snaptab:i, postab:i, conftab:i, quality:i):a
  kmx:k = mx0
  kmy:k = my0
  kmz:k = mz0

  aout:a init 0
  if morph == 0 then                      // step the control signals using only whole numbers
  kmx = int(kmx)
  kmy = int(kmy)
  kmz = int(kmz)
  endif

  // Wrap the signals to fit the range 0 to 3
  kmx = wrap:k(kmx, 0, 3)
  kmy = wrap:k(kmy, 0, 3)
  kmz = wrap:k(kmz, 0, 3)

  // Finally divide the signals to fit hvs' 0-1 range
  kmx = kmx / 3
  kmy = kmy / 3
  kmz = kmz / 3

  // Initialise some HVS variables and necessary ftables
  numparams:i = 128                       // Number of harmonics (elements/params for HVS)
  numpointsx:i = 4                        // Number of points along the x-axis
  numpointsy:i = 4                        // Number of points along the y-axis
  numpointsz:i = 4                        // number of points along tye z-axis
  outtab:i = ftgentmp(0, 0, 128, -2, 0)   // Output table for harmonic amplitudes
  freqs:i = ftgenonce(0, 0, 128, -7, 1, 128, 129) // Table holding harmonic freqs
  sine:i = ftgenonce(0, 0, 32768, 10, 1)  // A sine wave for additive synthesis

  // Morph the parameters/spectra in the cube
  hvs3 kmx, kmy, kmz, numparams, numpointsx, numpointsy, numpointsz, outtab, postab, snaptab, conftab

  if quality == 0 then                    // use adsynt for synthesis
  aout = adsynt(0.5, kpitch, sine, freqs, outtab, 128)
  else                                    // use adsynt2 for synthesis
  aout = adsynt(0.5, kpitch, sine, freqs, outtab, 128)
  endif
  xout aout
endop

instr 2
  step:k = line:k(1, p3, 4)
  step = int(step)
  kpitch:k = step * p4
  kmx:k = line:k(0, p3, 9)
  kmy:k = line:k(0, p3, 9)
  kmz:k = line:k(0, p3, 9)
  morph:k init 0
  aout:a = m_cubicon(kpitch, kmx, kmy, kmz, morph, 1, 3, 0, 0)
  a0:a init 0
  outs aout * 2.3, a0 * 2.3
endin

instr 1
  step:k = line:k(1, p3, 4)
  step = int(step)
  kpitch:k = step * p4
  kmx:k = line:k(27, p3, 0)
  kmy:k = line:k(0, p3, 9)
  kmz:k = line:k(2, p3, 0)
  morph:k init 1
  aout:a = m_cubicon(kpitch, kmx, kmy, kmz, morph, 1, 3, 0, 0)
  a0:a init 0
  outs a0 * 2.3, aout * 2.3
endin
</CsInstruments>
<CsScore>
i 1 0  9 55
i 2 0  9 55.1
i 1 9  . 110
i 2 9  . 110.2
i 1 18 . 220
i 2 18 . 220.4
i 1 27 . 330
i 2 27 . 330.6
e
</CsScore>
</CsoundSynthesizer>
