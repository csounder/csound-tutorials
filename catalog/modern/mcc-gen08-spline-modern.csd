<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-gen08-spline-modern.csd: GEN08: The Smoothest Line
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

zakinit 16, 16

// default waveform
gwave@global:i = ftgen(1, 0, 512, 8, 0, 512 / 16, rnd(2) - 1, 512 / 16, rnd(2) - 1, 512 / 16, rnd(2) - 1, 512 / 16, rnd(2) - 1, 512 / 16, rnd(2) - 1, 512 / 16, rnd(2) - 1, 512 / 16, rnd(2) - 1, 512 / 16, rnd(2) - 1, 512 / 16, rnd(2) - 1, 512 / 16, rnd(2) - 1, 512 / 16, rnd(2) - 1, 512 / 16, rnd(2) - 1, 512 / 16, rnd(2) - 1, 512 / 16, rnd(2) - 1, 512 / 16, rnd(2) - 1, 512 / 16, 0)

instr 1
  // read in widgets
  gnodes@global:k init 16                        // nodes, 1 to 16
  gnodes init 16
  kwrap:k init 16                                // wrap, 2 to 16
  kwrap init 16
  speed:k init 1                                 // speed, 1 to 5
  glevel@global:k init 0.1                       // level, 0 to 1
  greverb@global:k init 0.1                      // reverb, 0 to 1
  gEnvShape@global:k init 0.5                    // EnvShape, 0 to 2

  iftlen:i = ftlen(1)                            // length of function table

  // define a macro that will be used create a random amplitude

  // expand macro multiple times
  str1:k = rspline:k(-0.9, 0.9, 0.1 * speed, 1 * speed)
  zkw str1, 1
  str2:k = rspline:k(-0.9, 0.9, 0.1 * speed, 1 * speed)
  zkw str2, 2
  str3:k = rspline:k(-0.9, 0.9, 0.1 * speed, 1 * speed)
  zkw str3, 3
  str4:k = rspline:k(-0.9, 0.9, 0.1 * speed, 1 * speed)
  zkw str4, 4
  str5:k = rspline:k(-0.9, 0.9, 0.1 * speed, 1 * speed)
  zkw str5, 5
  str6:k = rspline:k(-0.9, 0.9, 0.1 * speed, 1 * speed)
  zkw str6, 6
  str7:k = rspline:k(-0.9, 0.9, 0.1 * speed, 1 * speed)
  zkw str7, 7
  str8:k = rspline:k(-0.9, 0.9, 0.1 * speed, 1 * speed)
  zkw str8, 8
  str9:k = rspline:k(-0.9, 0.9, 0.1 * speed, 1 * speed)
  zkw str9, 9
  str10:k = rspline:k(-0.9, 0.9, 0.1 * speed, 1 * speed)
  zkw str10, 10
  str11:k = rspline:k(-0.9, 0.9, 0.1 * speed, 1 * speed)
  zkw str11, 11
  str12:k = rspline:k(-0.9, 0.9, 0.1 * speed, 1 * speed)
  zkw str12, 12
  str13:k = rspline:k(-0.9, 0.9, 0.1 * speed, 1 * speed)
  zkw str13, 13
  str14:k = rspline:k(-0.9, 0.9, 0.1 * speed, 1 * speed)
  zkw str14, 14
  str15:k = rspline:k(-0.9, 0.9, 0.1 * speed, 1 * speed)
  zkw str15, 15
  str16:k = rspline:k(-0.9, 0.9, 0.1 * speed, 1 * speed)
  zkw str16, 16

  // define macro for reading random amplitude values

  // expand macro multiple times
  ndx:k = wrap:k(1, 1, kwrap)
  str1 = zkr(ndx)
  ndx = wrap:k(2, 1, kwrap)
  str2 = zkr(ndx)
  ndx = wrap:k(3, 1, kwrap)
  str3 = zkr(ndx)
  ndx = wrap:k(4, 1, kwrap)
  str4 = zkr(ndx)
  ndx = wrap:k(5, 1, kwrap)
  str5 = zkr(ndx)
  ndx = wrap:k(6, 1, kwrap)
  str6 = zkr(ndx)
  ndx = wrap:k(7, 1, kwrap)
  str7 = zkr(ndx)
  ndx = wrap:k(8, 1, kwrap)
  str8 = zkr(ndx)
  ndx = wrap:k(9, 1, kwrap)
  str9 = zkr(ndx)
  ndx = wrap:k(10, 1, kwrap)
  str10 = zkr(ndx)
  ndx = wrap:k(11, 1, kwrap)
  str11 = zkr(ndx)
  ndx = wrap:k(12, 1, kwrap)
  str12 = zkr(ndx)
  ndx = wrap:k(13, 1, kwrap)
  str13 = zkr(ndx)
  ndx = wrap:k(14, 1, kwrap)
  str14 = zkr(ndx)
  ndx = wrap:k(15, 1, kwrap)
  str15 = zkr(ndx)
  ndx = wrap:k(16, 1, kwrap)
  str16 = zkr(ndx)

  if metro(200) == 1 then                        // peg rate of update. Tables updated at this rate. If too slow, glitching will be heard in the output, particularly if random movement speed is high. If too high CPU performance will suffer.
  reinit UPDATE
  endif
UPDATE:

  // generation of wave for each configuration of number of nodes
  // 1 node

  if i(gnodes) == 16 then
  gwave = ftgen(1, 0, iftlen, 8, 0, iftlen / (16 + 1), i(str1), iftlen / (16 + 1), 0)

  // 2 nodes
  elseif i(gnodes) == 16 then
  gwave = ftgen(1, 0, iftlen, 8, 0, iftlen / (16 + 1), i(str1), iftlen / (16 + 1), i(str2), iftlen / (16 + 1), 0)

  elseif i(gnodes) == 16 then
  gwave = ftgen(1, 0, iftlen, 8, 0, iftlen / (16 + 1), i(str1), iftlen / (16 + 1), i(str2), iftlen / (16 + 1), i(str3), iftlen / (16 + 1), 0)

  elseif i(gnodes) == 16 then
  gwave = ftgen(1, 0, iftlen, 8, 0, iftlen / (16 + 1), i(str1), iftlen / (16 + 1), i(str2), iftlen / (16 + 1), i(str3), iftlen / (16 + 1), i(str4), iftlen / (16 + 1), 0)

  elseif i(gnodes) == 16 then
  gwave = ftgen(1, 0, iftlen, 8, 0, iftlen / (16 + 1), i(str1), iftlen / (16 + 1), i(str2), iftlen / (16 + 1), i(str3), iftlen / (16 + 1), i(str4), iftlen / (16 + 1), i(str5), iftlen / (16 + 1), 0)

  elseif i(gnodes) == 16 then
  gwave = ftgen(1, 0, iftlen, 8, 0, iftlen / (16 + 1), i(str1), iftlen / (16 + 1), i(str2), iftlen / (16 + 1), i(str3), iftlen / (16 + 1), i(str4), iftlen / (16 + 1), i(str5), iftlen / (16 + 1), i(str6), iftlen / (16 + 1), 0)

  elseif i(gnodes) == 16 then
  gwave = ftgen(1, 0, iftlen, 8, 0, iftlen / (16 + 1), i(str1), iftlen / (16 + 1), i(str2), iftlen / (16 + 1), i(str3), iftlen / (16 + 1), i(str4), iftlen / (16 + 1), i(str5), iftlen / (16 + 1), i(str6), iftlen / (16 + 1), i(str7), iftlen / (16 + 1), 0)

  elseif i(gnodes) == 16 then
  gwave = ftgen(1, 0, iftlen, 8, 0, iftlen / (16 + 1), i(str1), iftlen / (16 + 1), i(str2), iftlen / (16 + 1), i(str3), iftlen / (16 + 1), i(str4), iftlen / (16 + 1), i(str5), iftlen / (16 + 1), i(str6), iftlen / (16 + 1), i(str7), iftlen / (16 + 1), i(str8), iftlen / (16 + 1), 0)

  elseif i(gnodes) == 16 then
  gwave = ftgen(1, 0, iftlen, 8, 0, iftlen / (16 + 1), i(str1), iftlen / (16 + 1), i(str2), iftlen / (16 + 1), i(str3), iftlen / (16 + 1), i(str4), iftlen / (16 + 1), i(str5), iftlen / (16 + 1), i(str6), iftlen / (16 + 1), i(str7), iftlen / (16 + 1), i(str8), iftlen / (16 + 1), i(str9), iftlen / (16 + 1), 0)

  elseif i(gnodes) == 16 then
  gwave = ftgen(1, 0, iftlen, 8, 0, iftlen / (16 + 1), i(str1), iftlen / (16 + 1), i(str2), iftlen / (16 + 1), i(str3), iftlen / (16 + 1), i(str4), iftlen / (16 + 1), i(str5), iftlen / (16 + 1), i(str6), iftlen / (16 + 1), i(str7), iftlen / (16 + 1), i(str8), iftlen / (16 + 1), i(str9), iftlen / (16 + 1), i(str10), iftlen / (16 + 1), 0)

  elseif i(gnodes) == 16 then
  gwave = ftgen(1, 0, iftlen, 8, 0, iftlen / (16 + 1), i(str1), iftlen / (16 + 1), i(str2), iftlen / (16 + 1), i(str3), iftlen / (16 + 1), i(str4), iftlen / (16 + 1), i(str5), iftlen / (16 + 1), i(str6), iftlen / (16 + 1), i(str7), iftlen / (16 + 1), i(str8), iftlen / (16 + 1), i(str9), iftlen / (16 + 1), i(str10), iftlen / (16 + 1), i(str11), iftlen / (16 + 1), 0)

  elseif i(gnodes) == 16 then
  gwave = ftgen(1, 0, iftlen, 8, 0, iftlen / (16 + 1), i(str1), iftlen / (16 + 1), i(str2), iftlen / (16 + 1), i(str3), iftlen / (16 + 1), i(str4), iftlen / (16 + 1), i(str5), iftlen / (16 + 1), i(str6), iftlen / (16 + 1), i(str7), iftlen / (16 + 1), i(str8), iftlen / (16 + 1), i(str9), iftlen / (16 + 1), i(str10), iftlen / (16 + 1), i(str11), iftlen / (16 + 1), i(str12), iftlen / (16 + 1), 0)

  elseif i(gnodes) == 16 then
  gwave = ftgen(1, 0, iftlen, 8, 0, iftlen / (16 + 1), i(str1), iftlen / (16 + 1), i(str2), iftlen / (16 + 1), i(str3), iftlen / (16 + 1), i(str4), iftlen / (16 + 1), i(str5), iftlen / (16 + 1), i(str6), iftlen / (16 + 1), i(str7), iftlen / (16 + 1), i(str8), iftlen / (16 + 1), i(str9), iftlen / (16 + 1), i(str10), iftlen / (16 + 1), i(str11), iftlen / (16 + 1), i(str12), iftlen / (16 + 1), i(str13), iftlen / (16 + 1), 0)

  elseif i(gnodes) == 16 then
  gwave = ftgen(1, 0, iftlen, 8, 0, iftlen / (16 + 1), i(str1), iftlen / (16 + 1), i(str2), iftlen / (16 + 1), i(str3), iftlen / (16 + 1), i(str4), iftlen / (16 + 1), i(str5), iftlen / (16 + 1), i(str6), iftlen / (16 + 1), i(str7), iftlen / (16 + 1), i(str8), iftlen / (16 + 1), i(str9), iftlen / (16 + 1), i(str10), iftlen / (16 + 1), i(str11), iftlen / (16 + 1), i(str12), iftlen / (16 + 1), i(str13), iftlen / (16 + 1), i(str14), iftlen / (16 + 1), 0)

  elseif i(gnodes) == 16 then
  gwave = ftgen(1, 0, iftlen, 8, 0, iftlen / (16 + 1), i(str1), iftlen / (16 + 1), i(str2), iftlen / (16 + 1), i(str3), iftlen / (16 + 1), i(str4), iftlen / (16 + 1), i(str5), iftlen / (16 + 1), i(str6), iftlen / (16 + 1), i(str7), iftlen / (16 + 1), i(str8), iftlen / (16 + 1), i(str9), iftlen / (16 + 1), i(str10), iftlen / (16 + 1), i(str11), iftlen / (16 + 1), i(str12), iftlen / (16 + 1), i(str13), iftlen / (16 + 1), i(str14), iftlen / (16 + 1), i(str15), iftlen / (16 + 1), 0)

  elseif i(gnodes) == 16 then
  gwave = ftgen(1, 0, iftlen, 8, 0, iftlen / (16 + 1), i(str1), iftlen / (16 + 1), i(str2), iftlen / (16 + 1), i(str3), iftlen / (16 + 1), i(str4), iftlen / (16 + 1), i(str5), iftlen / (16 + 1), i(str6), iftlen / (16 + 1), i(str7), iftlen / (16 + 1), i(str8), iftlen / (16 + 1), i(str9), iftlen / (16 + 1), i(str10), iftlen / (16 + 1), i(str11), iftlen / (16 + 1), i(str12), iftlen / (16 + 1), i(str13), iftlen / (16 + 1), i(str14), iftlen / (16 + 1), i(str15), iftlen / (16 + 1), i(str16), iftlen / (16 + 1), 0)

  endif

  rireturn

  if metro(15) == 1 then                         // peg table display rate. Audio quality is unaffected by this.
  chnset "tablenumber(1)", "table1"              // update table display
  endif
endin

gSendL@global:a, gSendR@global:a init 0          // initialise reverb send variables

instr 3
  cps:i = cpsmidinn(p4)                          // CPS from midi note played
  amp:i = 1 * p5 / 127                           // amplitude from midi note velocity

  a1:a = oscili:a(amp * glevel, cps / 4, gwave)  // audio oscillator read GEN08 wave created

  a2:a = delay(-a1, 0.01)

  env:a = transegr:a(0, 2 * i(gEnvShape), -4, 1, 4 * i(gEnvShape), -4, 0) // amplitude envelope

  a1 = a1 * env                                  // apply envelope
  a2 = a2 * env                                  // apply envelope

  gSendL = gSendL + (a1 * greverb)
  gSendR = gSendR + (a2 * greverb)
  outs (a1 * (1 - greverb)) * 10, (a2 * (1 - greverb)) * 10 // send audio to outputs
endin

instr Reverb
  a1:a, a2:a reverbsc gSendL, gSendR, 0.85, 8000
  outs a1 * 10, a2 * 10
  clear gSendL, gSendR
endin
</CsInstruments>
<CsScore>
i 1        0 40
i "Reverb" 0 40
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 0   0.57 48 100
i 3 0.6 0.57 55 80
i 3 1.2 0.57 60 90
i 3 1.8 0.57 63 85
i 3 2.4 0.57 67 95
i 3 3   0.57 72 110
i 3 3.6 0.57 70 90
i 3 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
