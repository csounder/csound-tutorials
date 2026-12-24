<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-cookfmsynth-modern.csd: Four Operators and a Table of Connections
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1025, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 1025, 10, 1, 0, .33, 0, .2, 0, .14, 0, .11)  // Odd harmonics
Tab3@global:i = ftgen(3, 0, 1025, 10, 1, .5, .33, .25, .2, .16, .14, .125, .11)  // All harmonics
Tab4@global:i = ftgen(4, 0, 1025, -9, .5, 1, 0)  // 1/2 Sine
Tab5@global:i = ftgen(5, 0, 1025, 10, 1, 1)  // 1st + 2nd
Tab6@global:i = ftgen(6, 0, 1025, 10, 1, 0, 0, 0, .125, .25, .5, 1, .5, .25, .125)  // Harmonic peak
Tab10@global:i = ftgen(10, 0, 4097, 7, 1, 4096, 0)  // Lin decay
Tab11@global:i = ftgen(11, 0, 4097, 5, 1, 4096, .0001)  // Exp decay
Tab12@global:i = ftgen(12, 0, 4097, -7, 1, 4096, 1)  // Constant 1
Tab13@global:i = ftgen(13, 0, 4097, 7, 0, 4096, 1)  // Lin attack
Tab50@global:i = ftgen(50, 0, 32, -2, 1.00, 0.00, 1, 0.00, 10, 0.00, 2.00, 0.00, 1, 0.00, 11, 0.00, 4.00, 0.00, 6, 0.50, 11, 0.00, 8.50, 0.00, 2, 0.125, 11, 0.00)

instr 1                                  // 4-Operator FM
  setksmps 1

  a1:a init 0                            // Operator 1
  a2:a init 0                            // Operator 2
  a3:a init 0                            // Operator 3
  a4:a init 0                            // Operator 4
  aout:a init 0                          // Output

  ipitch:i = cpspch(p4)                  // Pitch
  level:i = p5                           // Operator levels

  ratio1:i = table:i(0, 50)              // Ratio 1
  det1:i = table:i(1, 50)                // Detune 1
  wave1:i = table:i(2, 50)               // Waveform 1
  time1:i = table:i(3, 50)               // Env time 1
  tabl1:i = table:i(4, 50)               // Env shape 1
  sens1:i = table:i(5, 50)               // Env level sensitivity
  ratio2:i = table:i(6, 50)              // Ratio 2
  det2:i = table:i(7, 50)                // Detune 2
  wave2:i = table:i(8, 50)               // Waveform 2
  time2:i = table:i(9, 50)               // Env time 2
  tabl2:i = table:i(10, 50)              // Env shape 2
  sens2:i = table:i(11, 50)              // Env level sensitivity
  ratio3:i = table:i(12, 50)             // Ratio 3
  det3:i = table:i(13, 50)               // Detune 3
  wave3:i = table:i(14, 50)              // Waveform 3
  time3:i = table:i(15, 50)              // Env time 3
  tabl3:i = table:i(16, 50)              // Env shape 3
  sens3:i = table:i(17, 50)              // Env level sensitivity
  ratio4:i = table:i(18, 50)             // Ratio 4
  det4:i = table:i(19, 50)               // Detune 4
  wave4:i = table:i(20, 50)              // Waveform 4
  time4:i = table:i(21, 50)              // Env time 4
  tabl4:i = table:i(22, 50)              // Env shape 4
  sens4:i = table:i(23, 50)              // Env level sensitivity

  i01:i = table:i(0, 60)
  i02:i = table:i(1, 60)
  i03:i = table:i(2, 60)
  i04:i = table:i(3, 60)
  i05:i = table:i(4, 60)
  i06:i = table:i(5, 60)
  i07:i = table:i(6, 60)
  i08:i = table:i(7, 60)
  i09:i = table:i(8, 60)
  i10:i = table:i(9, 60)
  i11:i = table:i(10, 60)
  i12:i = table:i(11, 60)
  i13:i = table:i(12, 60)
  i14:i = table:i(13, 60)
  i15:i = table:i(14, 60)
  i16:i = table:i(15, 60)
  i17:i = table:i(16, 60)
  i18:i = table:i(17, 60)
  i19:i = table:i(18, 60)
  i20:i = table:i(19, 60)

  time1 = (time1=0 ? p3 : time1)         // Env time p3 or fixed
  time2 = (time2=0 ? p3 : time2)         // Env time p3 or fixed
  time3 = (time3=0 ? p3 : time3)         // Env time p3 or fixed
  time4 = (time4=0 ? p3 : time4)         // Env time p3 or fixed

  ind1:k = line:k(0, time1, 1)           // Time line 1
  ind2:k = line:k(0, time2, 1)           // Time line 2
  ind3:k = line:k(0, time3, 1)           // Time line 3
  ind4:k = line:k(0, time4, 1)           // Time line 4

  env1:k = table:k(ind1, tabl1, 1)       // Env 1
  env2:k = table:k(ind2, tabl2, 1)       // Env 1
  env3:k = table:k(ind3, tabl3, 1)       // Env 1
  env4:k = table:k(ind4, tabl4, 1)       // Env 1

  freq1:a = ipitch * ratio1 + a1 + det1  // Calculate FM 1
  freq2:a = ipitch * ratio2 + a2 + det2  // Calculate FM 2
  freq3:a = ipitch * ratio3 + a3 + det3  // Calculate FM 3
  freq4:a = ipitch * ratio4 + a4 + det4  // Calculate FM 4

  levl1:i = 1 - (1 - level) * sens1      // Calculate level sensitivity
  levl2:i = 1 - (1 - level) * sens2      // Calculate level sensitivity
  levl3:i = 1 - (1 - level) * sens3      // Calculate level sensitivity
  levl4:i = 1 - (1 - level) * sens4      // Calculate level sensitivity

  op1:a = oscil:a(env1 * levl1, freq1, wave1) // Oscillator 1
  op2:a = oscil:a(env2 * levl2, freq2, wave2) // Oscillator 2
  op3:a = oscil:a(env3 * levl3, freq3, wave3) // Oscillator 3
  op4:a = oscil:a(env4 * levl4, freq4, wave4) // Oscillator 4

  a1 = op1 * i01 + op2 * i06 + op3 * i11 + op4 * i16 // Op-1
  a2 = op1 * i02 + op2 * i07 + op3 * i12 + op4 * i17 // Op-2
  a3 = op1 * i03 + op2 * i08 + op3 * i13 + op4 * i18 // Op-3
  a4 = op1 * i04 + op2 * i09 + op3 * i14 + op4 * i19 // Op-4
  aout = op1 * i05 + op2 * i10 + op3 * i15 + op4 * i20 // Output

  outall aout / 32768

endin
</CsInstruments>
<CsScore>
// Operators      Ratio  Detune Wave   Time   Table  V.Sens
// Algorithm      Op-1   Op-2   Op-3   Op-4   Out
f 60 0 32 -2 500 0.00 0.00 0.00 32000 0.00 0.00 0.00 0.00 0 0.00 0.00 0.00 0.00 0 0.00
    0.00     // Op-1
    0.00     // Op-2
    0.00     // Op-3
    0        // Op-4
//  Strt Leng Pitch Vel.
i 1 0.00 1.00 08.00 1.00
e
</CsScore>
</CsoundSynthesizer>
