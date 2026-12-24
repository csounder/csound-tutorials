<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-toggle-keys-modern.csd: One Key, Three Chords
// Pedro Sodre. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Pedro Sodre - MIDI Toggle Model1b toggle from i-statement to i-statement 6 events in sequence

turnon 2
instr 1999                                // the end
  event_i "e", 0, 11
endin

instr 1
  // if you play MIDI notes 60 an impulse will be generated in a corresponding a-rate variable.

  note:i = p4
  // print inote

  if note=60 then
  res1:a = mpulse(1, kr)
  endif

  // the arate is converted into krate
  gres1@global:k = k(res1)                // this will count up

endin

instr 2

  // change this init value to 1 if the toggle should start in an "on" state
  toggle1:k init 0
  // if there is an impulse in gkres, the toggle goes to 1 and fires off a note statement

  if gres1=1 then
  toggle1 = toggle1 + 1

  if toggle1=1 then
  turnoff2 3, 8, 1
  event "i", 3, 0, -1, 0.66, 07.02, 07.05, 08.02, 08.07, 09.02, 10.02, 0.99

  elseif toggle1=2 then
  turnoff2 3, 8, 1
  event "i", 3, 0, -1, 0.66, 55, 56, 57, 58, 59, 60, 0.99

  elseif toggle1=3 then
  turnoff2 3, 8, 1
  event "i", 3, 0, -1, 0.66, 07.00, 07.07, 08.00, 08.03, 08.07, 09.00, 0.99

  elseif toggle1=4 then
  turnoff2 3, 8, 1
  event "i", 3, 0, -1, 0.66, 06.04, 06.07, 07.04, 07.09, 08.04, 09.04, 0.99

  elseif toggle1=5 then
  turnoff2 3, 8, 1
  event "i", 3, 0, -1, 0.66, 45, 56, 67, 78, 89, 90, 0.99

  elseif toggle1=6 then
  turnoff2 3, 8, 1
  event "i", 3, 0, -1, 0.66, 08.00, 08.07, 09.00, 09.03, 09.07, 10.00, 0.99

  elseif toggle1 > 6 then
  toggle1 = 1
  turnoff2 3, 8, 1
  event "i", 3, 0, -1, 0.66, 07.02, 07.05, 08.02, 08.07, 09.02, 09.02, 0.99

  else
  toggle1 = toggle1

  endif

  endif

  // printing toggle1 value every second

endin

instr 3                                   // 'Streson' resonator bank

  levl:i = p4 / 10                        // Output level (roughly scaled)

  pitch1:i = (p5 < 20 ? cpspch(p5) : p5)  // Filter 1 freq
  pitch2:i = (p6 < 20 ? cpspch(p6) : p6)  // Filter 2 freq
  pitch3:i = (p7 < 20 ? cpspch(p7) : p7)  // Filter 3 freq
  pitch4:i = (p8 < 20 ? cpspch(p8) : p8)  // Filter 4 freq
  pitch5:i = (p9 < 20 ? cpspch(p9) : p9)  // Filter 5 freq
  pitch6:i = (p10 < 20 ? cpspch(p10) : p10) // Filter 6 freq
  fdbk:i = p11                            // Filter bandwidth

  inL:a = diskin2:a("fox.wav", 1, 0, 1)   // the live input
  inR:a = inL

  res1:a = streson(inL, pitch1, fdbk)     // pitch and fb can be K-rate
  res2:a = streson(inL, pitch2, fdbk)
  res3:a = streson(inL, pitch3, fdbk)
  res4:a = streson(inL, pitch4, fdbk)
  res5:a = streson(inL, pitch5, fdbk)
  res6:a = streson(inL, pitch6, fdbk)

  aout:a = res1 + res2 + res3 + res4 + res5 + res6

  outs aout * levl, aout * levl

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
