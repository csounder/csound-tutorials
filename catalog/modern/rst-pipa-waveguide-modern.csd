<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-pipa-waveguide-modern.csd: A Waveguide Pipa
// Ningxin Zhang. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// excitation recording
gPipa@global:i = ftgen(0, 0, 262144, 1, "pipa-G4-recorded.wav", 0, 0, 0)
// body IR
giIr@global:i = ftgen(1, 0, 16384, 1, "pipa-Body-IR.wav", 0, 0, 0)

// M zeros and N poles
// string-damping filter (Hd(z))
opcode Damping(sig:a, freq:i):a
  // damping variation/gain compensation of damping filter
  wgdec:i = 3                                  // attenuation in dB
  ig:i = cos(3.1415927 * freq / sr)
  igf:i = pow:i(10, -wgdec / (20 * freq))

  // coefficients are different for different frequency ranges
  // if ifreq > 220, b0 = 0.9015, b1 = 0.1275, a1 = 0.0331
  // if ifreq <= 220, b0 = 0.6502, a1 = -0.3412
  if (freq > 440) then
  igc:i = ig / igf
  damp:a = filter2:a(sig, 2, 1, 0.9015 * igc, 0.1275 * igc, 0.0331)
  elseif (freq <= 440) then
  igc = igf / ig
  damp = filter2:a(sig, 1, 1, 0.6502 * igc, -0.3412)
  endif
  xout damp
endop

// string-tuning allpass filter (HÏ(z))
opcode Tuning(sig:a, freq:i, dlts:i):a
  // fractional delay
  dltf:i = sr / freq - (dlts + 0.5)
  // allpass tuning filter coefficient
  coe1:i = (1 - dltf) / (1 + dltf)
  tuning:a = filter2:a(sig, 2, 1, coe1, 1, coe1)
  xout tuning
endop

// string-stiffnesss allpass filter (Hs(z))
opcode Stiffness(sig:a, freq:i):a
  // just noticeable coefficient of inharmonicity of stringed instrument
  // iB = exp(2.54*log(ifreq)-24.6)
  // inharmonicity coefficient equation: Ï^3 * Q * d^4 / 64 * l^2 * Ts
  // approximate Young's modulus for different materials: steel A36 200 Gpa/29 Mpsi, Nylon 66 2.93 Gpa/0.425 Mpsi
  // diameters of string: steel string (79.5Î¼m), nylon string (94.67Î¼m, 101.0Î¼m, 120.67Î¼m)
  // length of string: 72.5 cm, 28.5 inch
  il:i = 28.5

  if (freq > 220) then                         // higher than D3
  // polynomial coefficients
  ik1:i = -0.0026580
  ik2:i = -0.014811
  ik3:i = -2.9018
  // straight line coefficients
  iC1:i = 0.071089
  iC2:i = 2.1074
  if (freq >= 440) then                        // A3
  iQ:i = 29
  id:i = 0.00313
  gauge:i = 0.00001085
  elseif (freq < 440) && (freq > 220) then     // E3, D3
  iQ = 0.425
  id = 0.00373
  gauge = 0.0002826
  endif
  elseif (freq <= 220) then                    // A2
  // polynomial coefficients
  ik1 = -0.00050469
  ik2 = -0.0064264
  ik3 = -2.8743
  // straight line coefficients
  iC1 = 0.069618
  iC2 = 2.0427

  iQ = 0.425
  id = 0.00475
  gauge = 0.0002826
  endif

  // string tension: T = (f * 2 * L) Â² * Î¼ / g
  ig:i = 386.08858
  iT:i = ((freq * 2 * il)^2 * gauge) / ig
  // inharmonicity coefficient B
  iB:i = (3.1415927^3 * iQ * id^4) / (64 * il^2 * iT)

  // logarithmic representation of the desired fundamental frequency
  // 12â2 â 1.059, log(1.059)27.5 â 57.813, log(1.059)1.059 = 1
  // ikey â log(1.059)ifreq - 57.813
  // log(a)b = log(c)b/log(c)a
  key:i = log(freq) / log(1.059) - 57.813

  kdB:i = 2.7182818^(ik1 * (log10(iB)^2) + ik2 * (log10(iB)) + ik3)
  cdB:i = 2.7182818^(iC1 * (log10(iB)) + iC2)
  iD:i = 2.7182818^(cdB - key * kdB)
  coe2:i = (1 - iD) / (1 + iD)

  if (freq <= 220) then
  stiff:a = filter2:a(sig, 2, 1, coe2, 1, coe2) // using 4 cascaded filters for low frequencies
  stiff = filter2:a(stiff, 2, 1, coe2, 1, coe2)
  stiff = filter2:a(stiff, 2, 1, coe2, 1, coe2)
  stiff = filter2:a(stiff, 2, 1, coe2, 1, coe2)
  elseif (freq > 220) then
  stiff = filter2:a(sig, 2, 1, coe2, 1, coe2)  // using a single filter for high frequencies
  endif
  xout stiff
endop

// body filter (Hb(z))
opcode Body(sig:a):a
  // 4 cascaded body filters
  // low-shelf
  filt1:a = biquad(sig, 0.2485, -0.4937, 0.2453, 1, -1.9747, 0.9755)
  // peak-notch
  filt2:a = biquad(filt1, 0.5888, -0.4687, -0.1190, 1, -1.8746, 0.8794)
  // peak-notch
  filt3:a = biquad(filt2, 0.7701, -0.1817, -0.4351, 1, -0.7269, 0.3400)
  // high-shelf
  filt4:a = biquad(filt3, 0.1753, -0.1708, 0.0743, 1, -1.1763, 0.4913)
  xout filt4
endop

// waveguide pipa
opcode WaveguidePipa(freq:i, ipluck:i, amp:i, dlt:i, dlts:i, att:i):a
  setksmps 1

  kcount:k init dlts
  wgout:a init 0

  if kcount < 0 goto resume

  // excitation signal
initialise:
  knoise1:k = oscil1i(0, 1, ftlen(gPipa) / sr, gPipa)
  anoise1:a = upsamp(knoise1)
  knoise2:k = oscil1i(0, 1, ftlen(giIr) / sr, giIr)
  anoise2:a = upsamp(knoise2)

  // pick direction lowpass filter (Hp(z))
  anoise1 = butterlp(anoise1, amp * amp * sr / 2)
  anoise2 = butterlp(anoise2, amp * amp * sr / 2)

  // pick position comb filter (HÎ²(z))
  comb1:a = delay(anoise1, ipluck * freq)
  comb2:a = delay(anoise2, ipluck * freq)
  noize1:a = anoise1 - comb1
  noize2:a = anoise2 - comb2
  noize:a = noize1 + noize2 * 0.45

  // delay line
resume:
  del:a delayr dlt
  input:a = noize + del

  // string model, 3 filters
  damp:a = Damping(input, freq)
  stiff:a = Stiffness(damp, freq)
  tuning:a = Tuning(stiff, freq, dlts)

  wgout = att * tuning

  delayw wgout

  noize = 0
  kcount -= 1

  xout wgout
endop

gRvbL@global:a, gRvbR@global:a init 0

turnon 99
instr 1999                                     // the end
  event_i "e", 0, 11
endin

instr 1
  // Start clock #1.

  // fundamental frequency
  freq:i = cpsmidinn(p4)
  amp:i = 1 * p5 / 127

  freq += 7

  // attenuation gain
  att:i = 0.996

  // pluck point (0-1)
  ipluck:i = 0.5 * (1.65 - amp)

  // add some release
  rel:k = linsegr:k(1, 10, 1, 0.04, 0)
  kgain:k = 0.9
  verb:k = 0.6

  // delay time in samps
  dlts:i = int(sr / freq - 0.5)
  // delay time in sec
  dlt:i = dlts / sr

  wgout:a = WaveguidePipa(freq, ipluck, amp, dlt, dlts, att)
  wgout = dcblock2(wgout)
  // extra body filter
  body:a = Body(wgout)
  // resonant filter to add color
  aout:a = reson(body, 3000, 900)

  aout *= amp * kgain * rel

  vincr gRvbL, aout * verb
  vincr gRvbR, aout * verb

  outs aout, aout

  // Stop clock #1.

  // Print the time accumulated in clock #1.
  i1:i = readclock(1)

endin

// Reverb
instr 99
  denorm gRvbL, gRvbR
  fblvl:k = 0.7
  fco:k = 20000
  depth:k = 0.6
  aL:a, aR:a reverbsc gRvbL, gRvbR, fblvl, fco, sr, i(depth), 1
  outs aL, aR
  clear gRvbL, gRvbR
endin
</CsInstruments>
<CsScore>
i 1999 0 11  // stops after 11 seconds
// pipa range (A2-E6), freq 110-1318.51, midi 25-68(half is 46)

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
