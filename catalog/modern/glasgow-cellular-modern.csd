<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// glasgow-cellular-modern.csd: Cellular
// Mark Newton. From The Csound Catalog: University of Glasgow, students of Eduardo Miranda. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// Centre for Music Technology - Glasgow University
// Software Synthesis and Composition Systems
// Tutor: Dr Miranda
// Student Name: Mark Newton
// Instrument: cellular.orc
instr 1

  i1a:i = p6                                              // get inital values for the cells
  i1b:i = p7                                              // from p-fields p6,p7,p8,p9,p10,
  i1c:i = p8                                              // p11,p12 and p13
  i1d:i = p9
  i1e:i = p10
  i1f:i = p11
  i1g:i = p12
  i1h:i = p13

  i2a:i = 1 - sqrt(abs(i1h + i1b - 1))                    // derive values for next set of cells
  i2b:i = 1 - sqrt(abs(i1a + i1c - 1))
  i2c:i = 1 - sqrt(abs(i1b + i1d - 1))
  i2d:i = 1 - sqrt(abs(i1c + i1e-1))
  i2e:i = 1 - sqrt(abs(i1d + i1f - 1))
  i2f:i = 1 - sqrt(abs(i1e + i1g - 1))
  i2g:i = 1 - sqrt(abs(i1f + i1h - 1))
  i2h:i = 1 - sqrt(abs(i1g + i1a - 1))

  i3a:i = 1 - sqrt(abs(i2h + i2b - 1))                    // derive values for next set of cells
  i3b:i = 1 - sqrt(abs(i2a + i2c - 1))
  i3c:i = 1 - sqrt(abs(i2b + i2d - 1))
  i3d:i = 1 - sqrt(abs(i2c + i2e-1))
  i3e:i = 1 - sqrt(abs(i2d + i2f - 1))
  i3f:i = 1 - sqrt(abs(i2e + i2g - 1))
  i3g:i = 1 - sqrt(abs(i2f + i2h - 1))
  i3h:i = 1 - sqrt(abs(i2g + i2a - 1))

  i4a:i = 1 - sqrt(abs(i3h + i3b - 1))                    // derive values for next set of cells
  i4b:i = 1 - sqrt(abs(i3a + i3c - 1))
  i4c:i = 1 - sqrt(abs(i3b + i3d - 1))
  i4d:i = 1 - sqrt(abs(i3c + i3e-1))
  i4e:i = 1 - sqrt(abs(i3d + i3f - 1))
  i4f:i = 1 - sqrt(abs(i3e + i3g - 1))
  i4g:i = 1 - sqrt(abs(i3f + i3h - 1))
  i4h:i = 1 - sqrt(abs(i3g + i3a - 1))

  i5a:i = 1 - sqrt(abs(i4h + i4b - 1))                    // derive values for next set of cells
  i5b:i = 1 - sqrt(abs(i4a + i4c - 1))
  i5c:i = 1 - sqrt(abs(i4b + i4d - 1))
  i5d:i = 1 - sqrt(abs(i4c + i4e-1))
  i5e:i = 1 - sqrt(abs(i4d + i4f - 1))
  i5f:i = 1 - sqrt(abs(i4e + i4g - 1))
  i5g:i = 1 - sqrt(abs(i4f + i4h - 1))
  i5h:i = 1 - sqrt(abs(i4g + i4a - 1))

  i1tot:i = (i1a + i1b + i1c + i1d + i1e + i1f + i1g + i1h) / 8 // calculate average sums of
  i2tot:i = (i2a + i2b + i2c + i2d + i2e + i2f + i2g + i2h) / 8 // all the cells at each
  i3tot:i = (i3a + i3b + i3c + i3d + i3e + i3f + i3g + i3h) / 8 // stage in the evolution
  i4tot:i = (i4a + i4b + i4c + i4d + i4e + i4f + i4g + i4h) / 8 // process
  i5tot:i = (i5a + i5b + i5c + i5d + i5e + i5f + i5g + i5h) / 8

  env1:k = linseg:k(0, p3 * 0.2, i1tot, p3 * 0.2, i2tot, p3 * 0.1, i3tot, p3 * 0.2, i4tot, p3 * 0.2, i5tot, p3 * 0.1, 0)

  // the envelope for the index of modulation is derived from the average sums of the cells at each stage

  amp1:k = linseg:k(0, p3 * 0.2, i1a, p3 * 0.1, i2a, p3 * 0.2, i3a, p3 * 0.2, i4a, p3 * 0.1, i5a, p3 * 0.2, 0)
  amp2:k = linseg:k(0, p3 * 0.2, i1b, p3 * 0.1, i2b, p3 * 0.2, i3b, p3 * 0.2, i4b, p3 * 0.1, i5b, p3 * 0.2, 0)
  amp3:k = linseg:k(0, p3 * 0.2, i1c, p3 * 0.1, i2c, p3 * 0.2, i3c, p3 * 0.2, i4c, p3 * 0.1, i5c, p3 * 0.2, 0)
  amp4:k = linseg:k(0, p3 * 0.2, i1d, p3 * 0.1, i2d, p3 * 0.2, i3d, p3 * 0.2, i4d, p3 * 0.1, i5d, p3 * 0.2, 0)
  amp5:k = linseg:k(0, p3 * 0.2, i1e, p3 * 0.1, i2e, p3 * 0.2, i3e, p3 * 0.2, i4e, p3 * 0.1, i5e, p3 * 0.2, 0)
  amp6:k = linseg:k(0, p3 * 0.2, i1f, p3 * 0.1, i2f, p3 * 0.2, i3f, p3 * 0.2, i4f, p3 * 0.1, i5f, p3 * 0.2, 0)
  amp7:k = linseg:k(0, p3 * 0.2, i1g, p3 * 0.1, i2g, p3 * 0.2, i3g, p3 * 0.2, i4g, p3 * 0.1, i5g, p3 * 0.2, 0)
  amp8:k = linseg:k(0, p3 * 0.2, i1h, p3 * 0.1, i2h, p3 * 0.2, i3h, p3 * 0.2, i4h, p3 * 0.1, i5h, p3 * 0.2, 0)

  // envelopes for the amplitudes and modulation frequencies of the foscil generators

  aa:a = foscil(p4 * amp3, p5, amp1, amp2 * 0.5, env1, 1)
  ab:a = foscil(p4 * amp4, p5, amp2, amp3 * 0.6, env1, 1)
  ac:a = foscil(p4 * amp5, p5, amp3, amp4 * 0.7, env1, 1)
  ad:a = foscil(p4 * amp6, p5, amp4, amp5 * 0.8, env1, 1)
  ae:a = foscil(p4 * amp7, p5, amp5, amp6 * 0.9, env1, 1)
  af:a = foscil(p4 * amp8, p5, amp6, amp7 * 1.0, env1, 1)
  ag:a = foscil(p4 * amp1, p5, amp7, amp8 * 1.1, env1, 1)
  ah:a = foscil(p4 * amp2, p5, amp8, amp1 * 1.2, env1, 1)

  outall (aa + ab + ac + ad + ae + af + ag + ah) / 8      // output sum of all oscillators

endin
</CsInstruments>
<CsScore>
// Centre for music technology - glasgow university
// Software synthesis and composition systems
// TUTOR: DR MIRANDA
// STUDENT NAME: MARK NEWTON
// SCORE FOR: CELLULAR.ORC
// pfields:
// p4 = amplitude
// p5 = frequency
// p6 = cell1
// p7 = cell2
// p8 = cell3
// p9 = cell4
// p10 = cell5
// p11 = cell6
// p12 = cell7
// p13 = cell8
i 1 0 20 .488 332 1 0 0 1 0 1 0 1
e
</CsScore>
</CsoundSynthesizer>
