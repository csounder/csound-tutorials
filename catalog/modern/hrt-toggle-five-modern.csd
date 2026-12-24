<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-toggle-five-modern.csd: Five Toggles for a Performance
// Pedro Sodre. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Pedro Sodre - MIDI Toggle Model1a

// turnon 1
turnon 2
instr 1999                                                // the end
  event_i "e", 0, 11
endin

instr 1
  // if you play MIDI notes 60 or 62 an impulse will be generated in a corresponding a-rate variable.

  note:i = p4
  // print inote

  if note=60 then
  res1:a = mpulse(1, kr)
  elseif note=62 then
  res2:a = mpulse(1, kr)
  elseif note=64 then
  res3:a = mpulse(1, kr)
  elseif note=65 then
  res4:a = mpulse(1, kr)
  elseif note=67 then
  res5:a = mpulse(1, kr)
  endif

  // the arate is converted into krate
  gres1@global:k = k(res1)
  gres2@global:k = k(res2)
  gres3@global:k = k(res3)
  gres4@global:k = k(res4)
  gres5@global:k = k(res5)

endin

instr 2

  // change this init value to 1 if the toggle should start in an "on" state
  toggle1:k init 0
  // if there is an impulse in gkres, the toggle goes to 1. If another impulse happens, the toggle goes back to 0
  if gres1=1 then
  event "i", 3, 0, -1, 0.002, 220, 342, 489, 868, 1110, 1920, 20 // Large tube
  toggle1 = toggle1 + 1
  elseif toggle1=2 then
  toggle1 = 0
  event "i", 3, 0, 0, 0.002, 220, 342, 489, 868, 1110, 1920, 20
  else
  toggle1 = toggle1
  endif

  // second toggle. same logic
  toggle2:k init 0
  if gres2=1 then
  event "i", 3, 0, -1, 0.1, 2000, 2840, 4290, 5833, 8256, 13500, 20 // Ceramic plate
  toggle2 = toggle2 + 1
  elseif toggle2=2 then
  toggle2 = 0
  event "i", 3, 0, 0, 0.1, 2000, 2840, 4290, 5833, 8256, 13500, 20
  else
  toggle2 = toggle2
  endif

  // third toggle. same logic
  toggle3:k init 0
  if gres3=1 then
  event "i", 3, 0, -1, 0.1, 1600, 2468, 3866, 4384, 8500, 14056, 20 // Another Plate
  toggle3 = toggle3 + 1
  elseif toggle3=2 then
  toggle3 = 0
  event "i", 3, 0, 0, 0.1, 1600, 2468, 3866, 4384, 8500, 14056, 20
  else
  toggle3 = toggle3
  endif

  // fourth toggle. same logic
  toggle4:k init 0
  if gres4=1 then
  event "i", 3, 0, -1, 0.005, 08.00, 08.07, 09.00, 09.03, 09.07, 10.00, 10 // C minor
  toggle4 = toggle4 + 1
  elseif toggle4=2 then
  toggle4 = 0
  event "i", 3, 0, 0, 0.005, 08.00, 08.07, 09.00, 09.03, 09.07, 10.00, 10
  else
  toggle4 = toggle4
  endif

  // fifth toggle. same logic
  toggle5:k init 0
  if gres5=1 then
  event "i", 3, 0, -1, 0.005, 08.00, 08.07, 09.00, 09.04, 09.09, 10.00, 10 // C major6
  toggle5 = toggle5 + 1
  elseif toggle5=2 then
  toggle5 = 0
  event "i", 3, 0, 0, 0.005, 08.00, 08.07, 09.00, 09.04, 09.09, 10.00, 10
  else
  toggle5 = toggle5
  endif

  // global variables so it can be used in the code

  // printing the toggle values at k-rate
  // printk 0, gktoggle1, 0, 1
  // printk 0, gktoggle2, 0, 1

  // printing toggle1 and toggle2 values every second
  // printks "toggle1 = %d, toggle2 = %d\\n", 1, gktoggle1, gktoggle2

endin

instr 3                                                   // 'Reson' filter bank - Based on the 'FilterBank' plug-in by
  // Michael Norris for SoundEffects/SoundMaker.

  pitch1:i = (p5 < 20 ? cpspch(p5) : p5)                  // Filter 1 freq
  pitch2:i = (p6 < 20 ? cpspch(p6) : p6)                  // Filter 2 freq
  pitch3:i = (p7 < 20 ? cpspch(p7) : p7)                  // Filter 3 freq
  pitch4:i = (p8 < 20 ? cpspch(p8) : p8)                  // Filter 4 freq
  pitch5:i = (p9 < 20 ? cpspch(p9) : p9)                  // Filter 5 freq
  pitch6:i = (p10 < 20 ? cpspch(p10) : p10)               // Filter 6 freq
  band:i = p11                                            // Filter bandwidth

  inL:a = diskin2:a("fox.wav", 1, 0, 1)                   // the live input
  inR:a = inL

  level:i = p4

  res1:a = reson(inL, pitch1, band)
  res2:a = reson(inL, pitch2, band)
  res3:a = reson(inL, pitch3, band)
  res4:a = reson(inL, pitch4, band)
  res5:a = reson(inL, pitch5, band)
  res6:a = reson(inL, pitch6, band)

  aout:a = (res1 + res2 + res3 + res4 + res5 + res6) / 6

  outs (aout * level) * 0.56, (aout * level) * 0.56

endin
</CsInstruments>
<CsScore>
i 1999 0 11  // stops after 11 seconds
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
