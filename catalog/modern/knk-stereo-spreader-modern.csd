<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// knk-stereo-spreader-modern.csd: Stereo Spreader
// Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ;Luca Pavan's Stereo Enhancer (1999)
// ipan : (0 = left, .5 = center, 1 = right)
// enh : "enhancing" level (0-1) [1=maximum]
opcode spreadst(inL:a, inR:a, amp:k, enh:k):(a, a)
  setksmps 1
  // ipan   = p5  ;panning (0 = left, .5 = center, 1 = right)
  ipan:i = 0.5
  lev:i = 0.01                                     // feedback level
  id:i = 0                                         // no delay
  comp:i = 1.3                                     // amplitude compensatory factor

  // ch1
  // asig1  soundin "test.wav", 0        ;use this line for mono input
  // asig2 = asig1                        ;use this line for mono input
  // asig1, asig1a soundin "C:/Audio/bryan/editg.wav", 0  ;use this line for stereo input
  sig1:a = inL
  sig1a:a = inR

  fil1:a = butterbp(sig1, 50, 60)
  del1:a = alpass(fil1, id, lev)
  fil2:a = butterbp(sig1, 200, 240)
  fil3:a = butterbp(sig1, 800, 960)
  del3:a = alpass(fil3, id, lev)
  fil4:a = butterbp(sig1, 3200, 3840)
  fil5:a = butterbp(sig1, 12800, 15360)
  del5:a = alpass(fil5, id, lev)
  // ch2
  // asig2a, asig2 soundin "C:/Audio/bryan/editg.wav", 0  ;use this line for stereo input
  sig2a:a = inL
  sig2:a = inR

  fil1a:a = butterbp(sig2, 50, 60)
  fil2a:a = butterbp(sig2, 200, 240)
  del2a:a = alpass(fil2a, id, lev)
  fil3a:a = butterbp(sig2, 800, 960)
  fil4a:a = butterbp(sig2, 3200, 3840)
  del4a:a = alpass(fil4a, id, lev)
  fil5a:a = butterbp(sig2, 12800, 15360)
  outch1:a = del1 + fil2 + del3 + fil4 + del5
  outch2:a = fil1a + del2a + fil3a + del4a + fil5a
  outch1m:a = (sig1 * (1 - enh)) + (outch1 * enh)
  // aoutch2m = (asig1 * (1 - kenh)) + (aoutch2 * kenh) ;use this line for mono Input
  outch2m:a = (sig2 * (1 - enh)) + (outch2 * enh)  // use this line for stereo in
  outL:a = outch1m * sqrt(ipan) * amp * comp
  outR:a = outch2m * sqrt(1 - ipan) * amp * comp

  xout outL, outR
endop

opcode spreadst(ain:a, amp:k, enh:k):(a, a)
  setksmps 1

  // ilev  = .01          ;feedback level
  lev:i = 0.01                                     // feedback level
  ipan:i = 0.5
  id:i = 0                                         // no delay
  comp:i = 1.3                                     // amplitude compensatory factor

  sig1:a = ain
  sig2:a = sig1                                    // use this line for mono input

  fil1:a = butterbp(sig1, 50, 60)
  del1:a = alpass(fil1, id, lev)
  fil2:a = butterbp(sig1, 200, 240)
  fil3:a = butterbp(sig1, 800, 960)
  del3:a = alpass(fil3, id, lev)
  fil4:a = butterbp(sig1, 3200, 3840)
  fil5:a = butterbp(sig1, 12800, 15360)
  del5:a = alpass(fil5, id, lev)
  // ch2
  // asig2a, asig2 soundin "C:/Audio/bryan/editg.wav", 0  ;use this line for stereo input
  fil1a:a = butterbp(sig2, 50, 60)
  fil2a:a = butterbp(sig2, 200, 240)
  del2a:a = alpass(fil2a, id, lev)
  fil3a:a = butterbp(sig2, 800, 960)
  fil4a:a = butterbp(sig2, 3200, 3840)
  del4a:a = alpass(fil4a, id, lev)
  fil5a:a = butterbp(sig2, 12800, 15360)
  outch1:a = del1 + fil2 + del3 + fil4 + del5
  outch2:a = fil1a + del2a + fil3a + del4a + fil5a
  outch1m:a = (sig1 * (1 - enh)) + (outch1 * enh)
  outch2m:a = (sig1 * (1 - enh)) + (outch2 * enh)  // use this line for mono Input
  // aoutch2m = (asig2 * (1 - kenh)) + (aoutch2 * kenh) ;use this line for stereo in
  outL:a = outch1m * sqrt(ipan) * amp * comp
  outR:a = outch2m * sqrt(1 - ipan) * amp * comp

  xout outL, outR
endop

instr 1
  wide:k init 0.8                                  // Width, 0 to 1
  ain:a = diskin2:a("celloop1.wav", 1, 0, 1)
  aL:a, aR:a spreadst ain, 0.9, wide
  outs aL, aR
endin
</CsInstruments>
<CsScore>
i 1 0 24
e
</CsScore>
</CsoundSynthesizer>
