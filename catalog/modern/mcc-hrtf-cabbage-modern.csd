<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-hrtf-cabbage-modern.csd: Azimuth and Elevation
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Author: Iain McCurdy (2012)

instr 1
  kAz:k init 0                           // Az
  Elev:k init 0                          // Elevation
  type:k init 2                          // Type, 1 to 2: hrtfmove | hrtfmove2
  L_R_In:k init 0                        // L R in, 0 to 1
  koverlap:k init 3                      // Overlap, 1 to 7: 1 | 2 | 4 | 8 | 16 | 32 | 64
  radius:k init 9                        // Radius, 1 to 30

  TestSound:k init 1                     // Test sound
  if TestSound=1 then                    // generate a test sound...
  aL:a = pinkish(0.3)                    // generate some pink noise
  oct:k = rspline:k(8, 12, 0.3, 1)       // randomly moving pitch (oct format)
  aL = reson(aL, cpsoct(oct), cpsoct(oct) * 0.2, 1) // reson filter it
  aR:a = aL                              // right channel same as the left
  else
  aL = diskin2:a("fox.wav", 1, 0, 1)     // the live input
  aR = aL
  endif

  src:a = ntrpol:a(aL, aR, L_R_In)
  porttime:k = linseg:k(0, 0.001, 0.02)  // portamento time rises up quickly from zero to a held value
  // kAz  portk  kAz,kporttime  ;SMOOTH RT CHANGES OF AZIMUTH
  // kElev  portk  kElev,kporttime  ;SMOOTH RT CHANGES OF ELEVATION
  kswitch:k = changed(koverlap, radius)  // if 'overlap' or 'radius' change, generate a trigger
  if kswitch == 1 then                   // if a change trigger has been generated...
  reinit update                          // REINITIALISE FROM LABEL 'update'
  endif                                  // end of conditional branch
update:                                  // a label. reinitialisation begins from here
  ioverlap:i = 2^(i(koverlap) - 1)       // DERIVE OVERLAP VALUE (1,2,4,8 etc.) FROM COMBOBOX INDEX VALUES (1,2,3,4 etc.)
  if type == 1 then                      // IF 'hrtfmove' SELECTED USING COMBOBOX...
  left:a, right:a hrtfmove src, kAz, Elev, "hrtf-44100-left.dat", "hrtf-44100-right.dat", ioverlap, i(radius) // , isr] ;APPLY hrtfmove2 OPCODE TO AUDIO SOURCE FROM INSTR 1
  else                                   // IF 'hrtfmove2' SELECTED USING COMBOBOX...
  left, right hrtfmove2 src, kAz, Elev, "hrtf-44100-left.dat", "hrtf-44100-right.dat", ioverlap, i(radius) // , isr] ;APPLY hrtfmove2 OPCODE TO AUDIO SOURCE FROM INSTR 1
  endif                                  // end of conditional branch
  rireturn
  outs left * 15, right * 15             // send audio to outputs
endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
