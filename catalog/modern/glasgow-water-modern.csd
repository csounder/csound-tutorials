<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// glasgow-water-modern.csd: Water
// Mark Newton. From The Csound Catalog: University of Glasgow, students of Eduardo Miranda. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // SINEWAVE
Tab2@global:i = ftgen(2, 0, 32, -2, 0, -6, -7, -8, -22, 0, -14, -12, -14, -20, 0, -15, -18, -20, -30, 0, -10, -12, -12, -26, 0, -20, -17, -14, -26)  // VOLUME IN DB FOR FORMANTS
Tab3@global:i = ftgen(3, 0, 32, -2, 650, 1080, 2650, 2900, 3250, 400, 1700, 2600, 3200, 3580, 290, 1870, 2800, 3250, 3540, 400, 800, 2600, 2800, 3000, 350, 600, 2700, 2900, 3300)  // CENTRE FREQUENCIES OF FORMANTS
Tab4@global:i = ftgen(4, 0, 32, -2, 80, 90, 120, 130, 140, 70, 80, 100, 120, 120, 40, 90, 100, 120, 120, 40, 80, 100, 120, 120, 40, 60, 100, 120, 120)  // BANDWIDTHS OF FORMANTS
Tab5@global:i = ftgen(5, 0, 8, -2, 0.006, 0.009, 0.012, 0.0001, 0.0001)  // VALUES FOR ENVELOPES WHICH ARE USED TO CONTROL VARIOUS PARAMETERS IN THE
Tab6@global:i = ftgen(6, 0, 8, -2, 0.003, 0.003, 0.003, 0.003, 0.003)  // FOF OPCODE - SEE THE ORCHESTRA FILE FOR MORE DETAILS
Tab7@global:i = ftgen(7, 0, 8, -2, 0.004, 0.005, 0.002, 0.0001, 0.002)
Tab8@global:i = ftgen(8, 0, 8, -2, 0.001, 0.002, 0.003, 0.0001, 0.004)
Tab9@global:i = ftgen(9, 0, 8, -2, 0.003, 0.003, 0.003, 0.003, 0.003)
Tab19@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)  // F-TABLE USED BY FOF OPCODE FOR THE IFNB PARAMETER

// centre for music technology - glasgow university
// software synthesis and composition systems
// tutor: dr miranda
// student name: mark newton
// instrument: water.orc
instr 1

  tab1:i = table:i((p11 * 4) - 4, 10)                     // retrieve set of numbers from f-table 10. these determine the f-tables which
  tab2:i = table:i((p11 * 4) - 3, 10)                     // will be used to provide the numbers to create envelope functions to control
  tab3:i = table:i((p11 * 4) - 2, 10)                     // the kris parameter.
  tab4:i = table:i((p11 * 4) - 1, 10)

  vowel:i = (p3 * 0.2) - p10                              // set time to keep each vowel sound unaltered, between transitions, in seconds
  idb:i = dbamp(p18)                                      // convert the amplitude given in p18 into db

  index:i = 5

table:
  id1:i = table:i((p5 * 5) - index, 2)                    // retrieve the correct sets of amplitudes, centre frequencies and bandwidths
  if1:i = table:i((p5 * 5) - index, 3)                    // from f-tables 2 to 4 for the vowels a,e,i,o,u whose order is specified
  ib1:i = table:i((p5 * 5) - index, 4)                    // in p-fields p5,p6,p7,p8 and p9.
  ir1:i = table:i((p10 * 5) - index, tab1)
  id2:i = table:i((p6 * 5) - index, 2)
  if2:i = table:i((p6 * 5) - index, 3)
  ib2:i = table:i((p6 * 5) - index, 4)
  ir2:i = table:i((p10 * 5) - index, tab2)
  id3:i = table:i((p7 * 5) - index, 2)
  if3:i = table:i((p7 * 5) - index, 3)
  ib3:i = table:i((p7 * 5) - index, 4)
  ir3:i = table:i((p10 * 5) - index, tab3)
  id4:i = table:i((p8 * 5) - index, 2)
  if4:i = table:i((p8 * 5) - index, 3)
  ib4:i = table:i((p8 * 5) - index, 4)
  ir4:i = table:i((p10 * 5) - index, tab4)
  id5:i = table:i((p9 * 5) - index, 2)
  if5:i = table:i((p9 * 5) - index, 3)
  ib5:i = table:i((p9 * 5) - index, 4)

  ia1:i = ampdb(idb + id1)                                // scale amplitudes of formant frequencies by the amplitude given in p18
  ia2:i = ampdb(idb + id2)
  ia3:i = ampdb(idb + id3)
  ia4:i = ampdb(idb + id4)
  ia5:i = ampdb(idb + id5)

  if index != 5 igoto amp2
  amp1:a = linseg:a(ia1, vowel, ia1, p10, ia2, vowel, ia2, p10, ia3, vowel, ia3, p10, ia4, vowel, ia4, p10, ia5, (p3 * 0.2), ia5) // create envelopes
  form1:a = linseg:a(if1, vowel, if1, p10, if2, vowel, if2, p10, if3, vowel, if3, p10, if4, vowel, if4, p10, if5, (p3 * 0.2), if5) // for morphing of
  band1:k = linseg:k(ib1, vowel, ib1, p10, ib2, vowel, ib2, p10, ib3, vowel, ib3, p10, ib4, vowel, ib4, p10, ib5, (p3 * 0.2), ib5) // the first formant
  ris1:k = expseg:k(ir1, p3 * 0.3, ir2, p3 * 0.3, ir3, p3 * 0.4, ir4)
  index = 4
  igoto table

amp2:
  if index != 4 igoto amp3
  aamp2:a = linseg:a(ia1, vowel, ia1, p10, ia2, vowel, ia2, p10, ia3, vowel, ia3, p10, ia4, vowel, ia4, p10, ia5, (p3 * 0.2), ia5) // create envelopes
  form2:a = linseg:a(if1, vowel, if1, p10, if2, vowel, if2, p10, if3, vowel, if3, p10, if4, vowel, if4, p10, if5, (p3 * 0.2), if5) // for morphing of
  band2:k = linseg:k(ib1, vowel, ib1, p10, ib2, vowel, ib2, p10, ib3, vowel, ib3, p10, ib4, vowel, ib4, p10, ib5, (p3 * 0.2), ib5) // the second formant
  ris2:k = expseg:k(ir1, p3 * 0.2, ir2, p3 * 0.4, ir3, p3 * 0.4, ir4)
  index = 3
  igoto table

amp3:
  if index != 3 igoto amp4
  aamp3:a = linseg:a(ia1, vowel, ia1, p10, ia2, vowel, ia2, p10, ia3, vowel, ia3, p10, ia4, vowel, ia4, p10, ia5, (p3 * 0.2), ia5) // create envelopes
  form3:a = linseg:a(if1, vowel, if1, p10, if2, vowel, if2, p10, if3, vowel, if3, p10, if4, vowel, if4, p10, if5, (p3 * 0.2), if5) // for morphing of
  band3:k = linseg:k(ib1, vowel, ib1, p10, ib2, vowel, ib2, p10, ib3, vowel, ib3, p10, ib4, vowel, ib4, p10, ib5, (p3 * 0.2), ib5) // the third formant
  ris3:k = expseg:k(ir1, p3 * 0.4, ir2, p3 * 0.1, ir3, p3 * 0.5, ir4)
  index = 2
  igoto table

amp4:
  if index != 2 igoto amp5
  aamp4:a = linseg:a(ia1, vowel, ia1, p10, ia2, vowel, ia2, p10, ia3, vowel, ia3, p10, ia4, vowel, ia4, p10, ia5, (p3 * 0.2), ia5) // create envelopes
  form4:a = linseg:a(if1, vowel, if1, p10, if2, vowel, if2, p10, if3, vowel, if3, p10, if4, vowel, if4, p10, if5, (p3 * 0.2), if5) // for morphing of
  band4:k = linseg:k(ib1, vowel, ib1, p10, ib2, vowel, ib2, p10, ib3, vowel, ib3, p10, ib4, vowel, ib4, p10, ib5, (p3 * 0.2), ib5) // the fourth formant
  ris4:k = expseg:k(ir1, p3 * 0.5, ir2, p3 * 0.2, ir3, p3 * 0.3, ir4)
  index = 1
  igoto table

amp5:
  aamp5:a = linseg:a(ia1, vowel, ia1, p10, ia2, vowel, ia2, p10, ia3, vowel, ia3, p10, ia4, vowel, ia4, p10, ia5, (p3 * 0.2), ia5) // create envelopes
  form5:a = linseg:a(if1, vowel, if1, p10, if2, vowel, if2, p10, if3, vowel, if3, p10, if4, vowel, if4, p10, if5, (p3 * 0.2), if5) // for morphing of
  band5:k = linseg:k(ib1, vowel, ib1, p10, ib2, vowel, ib2, p10, ib3, vowel, ib3, p10, ib4, vowel, ib4, p10, ib5, (p3 * 0.2), ib5) // the fifth formant
  ris5:k = expseg:k(ir1, p3 * 0.5, ir2, p3 * 0.1, ir3, p3 * 0.4, ir4)

  lin:k = linseg:k(1, p3 * 0.250, 6, p3 * 0.250, 6, p3 * 0.125, 2, p3 * 0.375, 2) // envlelope to change frequency of vibrato oscillator
  if p17 == 1 goto env                                    // do we want to use the vibrato frequency envelope?
  vib:k = oscil:k(p16, p15, 1)                            // if not then make a normal oscillator with frequency p15

  goto fof
env:
  vib = oscil:k(p16, lin, 1)                              // if yes then make an oscillator with the frequency envelope

fof:
  a1:a = fof(amp1, p4 - (15000 * ris1 * p13) + (vib * p14), form1, ris1 * 1000 * p12, band1, ris1, 0.017, 0.007, 50, 1, 19, p3)
  a2:a = fof(aamp2, p4 - (15000 * ris2 * p13) + (vib * p14), form2, ris1 * 1000 * p12, band2, ris2, 0.017, 0.007, 50, 1, 19, p3)
  a3:a = fof(aamp3, p4 - (15000 * ris3 * p13) + (vib * p14), form3, ris1 * 1000 * p12, band3, ris3, 0.017, 0.007, 50, 1, 19, p3)
  a4:a = fof(aamp4, p4 - (15000 * ris4 * p13) + (vib * p14), form4, ris1 * 1000 * p12, band4, ris4, 0.017, 0.007, 50, 1, 19, p3)
  a5:a = fof(aamp5, p4 - (15000 * ris5 * p13) + (vib * p14), form5, ris1 * 1000 * p12, band5, ris5, 0.017, 0.007, 50, 1, 19, p3)

  amp:k = expseg:k(0.7, p3 * 0.5, 0.7, p3 * 0.2, 1, p3 * 0.3, 0.001) // amplitude envelope for the output sound
  outall (amp * (a1 + a2 + a3 + a4 + a5) / 5) / 32768     // output all formants scaled by the amplitude envelope kamp

endin
</CsInstruments>
<CsScore>
// Centre for music technology - glasgow university
// Software synthesis and composition systems
// TUTOR: DR MIRANDA
// STUDENT NAME: MARK NEWTON
// SCORE FOR: WATER.ORC
f 10 0 32 -2 9 9 9 9 5 6 7 8 5 6 8 7 5 7 8 6 5 7 6 8 5 8 6 7 5 8 7 6 6 5 7 8 6 5 8 7 6 7 8 5 6 7 5 8
    6 8 7 5 6 8 5 7 7 5 6 8 7 5 8 6 7 6 5 8 7 6 8 5 7 8 5 6 7 8 6 5 8 5 6 7 8 5 7 6 8 6 5 7 8 6 7 5
    8 7 6 5 8 7 5 6  // PERMUTATIONS OF THE NUMBERS 5,6,7,8,9 WHICH DETERMINE
// The order of f-tables 5,6,7,8 and 9 to create envelope functions

// pfields:
// p4 = ifq
// p5 = vowel 1
// p6 = vowel 2
// p7 = vowel 3
// p8 = vowel 4
// p9 = vowel 5
// p10 = transition time between vowels in seconds
// p11 = kris-pattern (1-25)
// p12 = koct-change (0=Off 1=On)
// p13 = xfund-change (0=Off 1=On)
// p14 = kvib (0=Off 1=On)
// p15 = kvibrate
// p16 = kvibamp
// p17 = kvibenv (0=Off 1=On)
// p18 = amplitude
i 1 0 11.5 200 1 2 1 4 1 1 2 1 1 0 0.5 150 1 10760
i 1 0 11.5 200 1 2 1 4 1 1 3 1 1 0 0.5 150 1 6800
i 1 0 11.5 200 1 2 1 4 1 1 4 1 1 1 0.5 150 1 8000
i 1 0 11.5 200 1 2 1 4 1 1 5 1 1 1 0.5 150 1 10980
e
</CsScore>
</CsoundSynthesizer>
