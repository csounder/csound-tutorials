<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-misty-modern.csd: Misty
// Paris Smaragdis. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 16, -2, 800, 1150, 2900, 3900, 4950, 80, 90, 120, 130, 140, 0, -6, -32, -20, -50, 0)  // Sop [a]
Tab3@global:i = ftgen(3, 0, 16, -2, 350, 2000, 2800, 3600, 4950, 60, 100, 120, 150, 200, 0, -20, -15, -40, -56, 0)  // Sop [e]
Tab4@global:i = ftgen(4, 0, 16, -2, 270, 2140, 2950, 3900, 4950, 60, 90, 100, 120, 120, 0, -12, -26, -26, -44, 0)  // Sop [i]
Tab5@global:i = ftgen(5, 0, 16, -2, 450, 800, 2830, 3800, 4950, 70, 80, 100, 130, 135, 0, -11, -22, -22, -50, 0)  // Sop [o]
Tab6@global:i = ftgen(6, 0, 16, -2, 325, 700, 2700, 3800, 4950, 50, 60, 170, 180, 200, 0, -16, -35, -40, -60, 0)  // Sop [u]
Tab7@global:i = ftgen(7, 0, 16, -2, 800, 1150, 2800, 3500, 4950, 80, 90, 120, 130, 140, 0, -4, -20, -36, -60, 0)  // Alt [a]
Tab8@global:i = ftgen(8, 0, 16, -2, 400, 1600, 2700, 3300, 4950, 60, 80, 120, 150, 200, 0, -24, -30, -35, -60, 0)  // Alt [e]
Tab9@global:i = ftgen(9, 0, 16, -2, 350, 1700, 2700, 3700, 4950, 50, 100, 120, 150, 200, 0, -20, -30, -36, -60, 0)  // Alt [i]
Tab10@global:i = ftgen(10, 0, 16, -2, 450, 800, 2830, 3500, 4950, 70, 80, 100, 130, 135, 0, -9, -16, -28, -55, 0)  // Alt [o]
Tab11@global:i = ftgen(11, 0, 16, -2, 325, 700, 2530, 3500, 4950, 50, 60, 170, 180, 200, 0, -12, -30, -40, -64, 0)  // Alt [u]
Tab12@global:i = ftgen(12, 0, 16, -2, 660, 1120, 2750, 3000, 3350, 80, 90, 120, 130, 140, 0, -6, -23, -24, -38, 0)  // Cntn [a]
Tab13@global:i = ftgen(13, 0, 16, -2, 440, 1800, 2700, 3000, 3300, 70, 80, 100, 120, 120, 0, -14, -18, -20, -20, 0)  // Cntn [a]
Tab14@global:i = ftgen(14, 0, 16, -2, 270, 1850, 2900, 3350, 3590, 40, 90, 100, 120, 120, 0, -24, -24, -36, -36, 0)  // Cntn [a]
Tab15@global:i = ftgen(15, 0, 16, -2, 430, 820, 2700, 3000, 3300, 40, 80, 100, 120, 120, 0, -10, -26, -22, -34, 0)  // Cntn [a]
Tab16@global:i = ftgen(16, 0, 16, -2, 370, 630, 2750, 3000, 3400, 40, 60, 100, 120, 120, 0, -20, -23, -30, -34, 0)  // Cntn [a]
Tab17@global:i = ftgen(17, 0, 16, -2, 650, 1080, 2650, 2900, 3250, 80, 90, 120, 130, 140, 0, -6, -7, -8, -22, 0)  // Tnr [a]
Tab18@global:i = ftgen(18, 0, 16, -2, 400, 1700, 2600, 3200, 3580, 70, 80, 100, 120, 120, 0, -14, -12, -14, -20, 0)  // Tnr [e]
Tab19@global:i = ftgen(19, 0, 16, -2, 290, 1870, 2800, 3250, 3540, 40, 90, 100, 120, 120, 0, -15, -18, -20, -30, 0)  // Tnr [i]
Tab20@global:i = ftgen(20, 0, 16, -2, 400, 800, 2600, 2800, 3000, 40, 80, 100, 120, 120, 0, -10, -12, -12, -26, 0)  // Tnr [o]
Tab21@global:i = ftgen(21, 0, 16, -2, 350, 600, 2700, 2900, 3300, 40, 60, 100, 120, 120, 0, -20, -17, -14, -26, 0)  // Tnr [u]
Tab22@global:i = ftgen(22, 0, 16, -2, 600, 1040, 2250, 2450, 2750, 60, 70, 110, 120, 130, 0, -7, -9, -9, -20, 0)  // Bas [a]
Tab23@global:i = ftgen(23, 0, 16, -2, 400, 1620, 2400, 2800, 3100, 40, 80, 100, 120, 120, 0, -12, -9, -12, -18, 0)  // Bas [e]
Tab24@global:i = ftgen(24, 0, 16, -2, 250, 1750, 2600, 3050, 3340, 60, 90, 100, 120, 120, 0, -30, -16, -22, -28, 0)  // Bas [i]
Tab25@global:i = ftgen(25, 0, 16, -2, 400, 750, 2400, 2600, 2900, 40, 80, 100, 120, 120, 0, -11, -21, -20, -40, 0)  // Bas [o]
Tab26@global:i = ftgen(26, 0, 16, -2, 350, 600, 2400, 2675, 2950, 40, 80, 100, 120, 120, 0, -20, -32, -28, -36, 0)  // Bas [u]
Tab27@global:i = ftgen(27, 0, 128, 5, 1, 128, 8)  // FOR VELOC TO NON-LINEAR AMP
Tab28@global:i = ftgen(28, 0, 513, 7, -1, 200, 1, 100, 0, 212, 0)

instr 1                                      // soprano
  itab:i = 2                                 // saprano table values
  attack:i = 0.4
  irelease:i = 0.2
  atdec:i = 0.01
  fund:i = cpsmidinn(p4)
  iamp:i = 4000 * p5 / 127
  numh:i = sr / 2 / fund                     // creates a bandlimited pulse
  fun:i = 1
  cutoff:i = fund
  // borrowed vibrato
  // compute vibrato parameters:
  log2pch:i = log(fund) / log(2)
  ivibwth:i = 0.002 * log2pch                // relate width to fund PCH
  vibhz:i = 5                                // from 5 to 6.5 HZ average
  randhz:i = 125                             // from morrill trumpet design
  portdev:i = 0.05                           // " " " "
  portfn:i = 2
  // performance...
  // vibrato
  krand:k = randi:k(ivibwth, randhz)
  kvibwth:k = linenr:k(ivibwth, 0.6, 0.1, 0.01) // gate vibrato width
  kport:k = oscil1(0, portdev, 0.2, portfn)  // initial portamento
  kv:k = oscili:k(kvibwth, vibhz, 1)         // FN1 = sine
  vib:k = 1 + kv + kport + krand             // vibrato factor always ca 1
  // vibrato-    **i know this still needs work!
  // idur         =         2
  // kvibrate      randh        1,1                   ;RANDOMIZE RATE FROM 4 TO 6 HZ
  // iv1           =         ifund*.03
  // iv2           =         ifund*.04
  // iv3           =         ifund*.05
  // iv4           =         ifund*.06
  // kvibf        linseg    0,idur/4,iv1,idur/4,iv2,idur/4,iv3,idur/4,iv4
  // kvib        oscil      kvibf,    (kvibrate + 5), 1

  // table access
  cfreqf1:i = table:i(0, itab)
  cfreqf2:i = table:i(1, itab)
  cfreqf3:i = table:i(2, itab)
  cfreqf4:i = table:i(3, itab)
  cfreqf5:i = table:i(4, itab)

  bwf1:i = table:i(5, itab)
  bwf2:i = table:i(6, itab)
  bwf3:i = table:i(7, itab)
  bwf4:i = table:i(8, itab)
  bwf5:i = table:i(9, itab)

  ampf1:i = table:i(10, itab)
  ampf2:i = table:i(11, itab)
  ampf3:i = table:i(12, itab)
  ampf4:i = table:i(13, itab)
  ampf5:i = table:i(14, itab)

  // print    iampf1, iampf2,iampf3, iampf4, iampf5

  ampf1 = ampf1 + dbamp(iamp)
  ampf2 = ampf2 + dbamp(iamp)
  ampf3 = ampf3 + dbamp(iamp)
  ampf4 = ampf4 + dbamp(iamp)
  ampf5 = ampf5 + dbamp(iamp)

  // print    iampf1, iampf2, iampf3, iampf4, iampf5

  ampf1 = ampdb(ampf1) + iamp
  ampf2 = ampdb(ampf2) + iamp
  ampf3 = ampdb(ampf3) + iamp
  ampf4 = ampdb(ampf4) + iamp
  ampf5 = ampdb(ampf5) + iamp

  // print    icfreqf1,icfreqf2, icfreqf3, icfreqf4, icfreqf5

  // print   ibwf1, ibwf2, ibwf3, ibwf4, ibwf5

  kamp:k = linenr:k(ampf1, attack, irelease, atdec)
  sig:a = buzz(1, fund + vib, numh, fun)
  sig2:a = reson(sig, cfreqf1, bwf1)
  fltsigout:a = tone(sig2, cutoff)
  sigf1:a = kamp * fltsigout
  kamp = linenr:k(ampf1, attack, irelease, atdec)
  sig = buzz(1, fund + vib, numh, fun)
  sig2 = reson(sig, cfreqf2, bwf2)
  fltsigout = tone(sig2, cutoff)
  sigf2:a = kamp * fltsigout
  kamp = linenr:k(ampf1, attack, irelease, atdec)
  sig = buzz(1, fund + vib, numh, fun)
  sig2 = reson(sig, cfreqf3, bwf3)
  fltsigout = tone(sig2, cutoff)
  sigf3:a = kamp * fltsigout
  kamp = linenr:k(ampf1, attack, irelease, atdec)
  sig = buzz(1, fund + vib, numh, fun)
  sig2 = reson(sig, cfreqf4, bwf4)
  fltsigout = tone(sig2, cutoff)
  sigf4:a = kamp * fltsigout
  kamp = linenr:k(ampf1, attack, irelease, atdec)
  sig = buzz(1, fund + vib, numh, fun)
  sig2 = reson(sig, cfreqf5, bwf5)
  fltsigout = tone(sig2, cutoff)
  sigf5:a = kamp * fltsigout

  sigt:a = sigf1 + sigf2 + sigf3 + sigf4 + sigf5

  outall sigt / 84021

endin
</CsInstruments>
<CsScore>
// SOPRANO VOICES
// ALTO VOICES
// COUNTERTENOR VOICES
// TENOR VOICES
// BASS VOICES

// PORTAMENTO FUNCTION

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
e
</CsScore>
</CsoundSynthesizer>
