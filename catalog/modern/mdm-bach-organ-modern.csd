<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-bach-organ-modern.csd: Voices and Organ for Bach
// Keisler. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 4096, 10, .5, .7, .3, .9)
Tab3@global:i = ftgen(3, 0, 16, -2, 800, 1150, 2900, 3900, 4950, 80, 90, 120, 130, 140, 0, -6, -32, -20, -50, 0)  // SOP [A]
Tab4@global:i = ftgen(4, 0, 4096, 10, 0, 0, .4, 0, 0, .2, 0, .1, .2, .3, .4, .5, .6, .7, .8, .9)
Tab5@global:i = ftgen(5, 0, 129, 9, .5, 1, 0)
Tab6@global:i = ftgen(6, 0, 129, 7, .4, 50, .4, 50, .15, 29, .1)
Tab7@global:i = ftgen(7, 0, 129, 7, 0, 129, 1)
Tab8@global:i = ftgen(8, 0, 129, 9, .4, 1, 0)
Tab9@global:i = ftgen(9, 0, 4096, 10, 1, .1, .4, .1, .2, .3, .4, .3, .2, .1)
Tab100@global:i = ftgen(100, 0, 128, 7, 0, 128, 1)

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

instr 1

  cps:i = cpsmidinn(p4)
  amp:i = 10000 * p5 / 127
  aeg:a = linenr:a(amp, 0.2, 1, 0.01)
  a1:a = oscil:a(aeg, cps, 1)
  outs a1 / 32768, a1 / 32768

endin

instr 2

  cps:i = cpsmidinn(p4)
  amp:i = 9000 * p5 / 127
  a2:a = linenr:a(amp, 0.2, 2, 0.01)
  k1:k = oscil:k(cps * 0.017, 6, 1)
  a1:a = oscil:a(a2, cps + k1, 2)
  outs a1 / 32768, a1 / 32768

endin

instr 3

  itab:i = 3
  attack:i = 0.4
  irelease:i = 0.2
  atdec:i = 0.01
  fund:i = cpsmidinn(p4)
  amp:i = 1000 * p5 / 127
  numh:i = sr / 2 / fund                 // creates a bandlimited pulse
  fun:i = 1
  cutoff:i = fund
  dur:i = 1
  vibrate:k = randh:k(1, 1)              // randomize rate from 4 to 6 HZ
  iv1:i = fund * 0.03
  iv2:i = fund * 0.04
  iv3:i = fund * 0.05
  iv4:i = fund * 0.06

  vibf:k = linseg:k(0, dur / 4, iv1, dur / 4, iv2, dur / 4, iv3, dur / 4, iv4)
  vib:k = oscil:k(vibf, (vibrate + 5), 1)

  cfreqf1:i = table:i(0, itab)
  cfreqf2:i = table:i(1, itab)
  cfreqf3:i = table:i(2, itab)
  cfreqf4:i = table:i(3, itab)

  bwf1:i = table:i(5, itab)
  bwf2:i = table:i(6, itab)
  bwf3:i = table:i(7, itab)
  bwf4:i = table:i(8, itab)

  iampf1:i = table:i(10, itab)
  iampf2:i = table:i(11, itab)
  iampf3:i = table:i(12, itab)
  iampf4:i = table:i(13, itab)

  iampf1 = iampf1 + dbamp(amp)
  iampf2 = iampf2 + dbamp(amp)
  iampf3 = iampf3 + dbamp(amp)
  iampf4 = iampf4 + dbamp(amp)

  iampf1 = ampdb(iampf1) + amp
  iampf2 = ampdb(iampf2) + amp
  iampf3 = ampdb(iampf3) + amp
  iampf4 = ampdb(iampf4) + amp

  abuzz:a = buzz(1, fund + vib, numh, fun)

  kampf1:k = linenr:k(iampf1, attack, irelease, atdec)
  sigf1:a = reson(abuzz, cfreqf1, bwf1)
  sigf1 = tone(sigf1, cutoff)
  sigf1 = kampf1 * sigf1

  kampf2:k = linenr:k(iampf2, attack, irelease, atdec)
  sigf2:a = reson(abuzz, cfreqf2, bwf2)
  sigf2 = tone(sigf2, cutoff)
  sigf2 = kampf2 * sigf2

  kampf3:k = linenr:k(iampf3, attack, irelease, atdec)
  sigf3:a = reson(abuzz, cfreqf3, bwf3)
  sigf3 = tone(sigf3, cutoff)
  sigf3 = kampf3 * sigf3

  kampf4:k = linenr:k(iampf4, attack, irelease, atdec)
  sigf4:a = reson(abuzz, cfreqf4, bwf4)
  sigf4 = tone(sigf4, cutoff)
  sigf4 = kampf4 * sigf4

  sig:a = sigf1 + sigf2 + sigf3 + sigf4
  outs sig / 32768, sig / 32768

endin

instr 4

  famp:i = 0.4                           // rel amp: attack transient
  vibamp:i = (1 - 0.4) / 2               // rel amp: phasing component
  amp:i = vibamp                         // rel amp: fund timbre
  freq:i = cpsmidinn(p4)
  func:i = 9                             // fundamental timbre func
  arand:i = 0.1
  frqrnd:i = 15
  frqvib:i = 0.1
  frise:i = 0.02                         // attack transient speed
  iat:i = 0.01                           // fundamental attack speed
  dec:i = 6
  delt:i = 0.1                           // delay time
  fazamp:i = 0.002                       // phasing amplitude
  atten:i = 1
  ifazvib:i = 0.09                       // phasing speed

  gate:k = envlpx:k(3000, iat, 10, dec, 8, atten, 0.01)
  fgate:k = oscil1i(0, famp, frise, 5)   // attack envelope

  fac:i = table:i(freq, 6)               // vibrato scaling
  krand:k = randi:k(arand, frqrnd, -1)   // vibrato random factor
  vib:k = oscil:k(krand + fac, frqvib + krand, 1) // "beating" vibrato
  afazvib:a = oscili:a(fazamp, ifazvib, 1) // "phasing" vibrato

  form:a = oscili:a(fgate, freq, 4)      // 3 phasing components
  vibsig:a = oscili:a(vibamp, freq + vib, func)
  sig:a = oscili:a(amp, freq, func)

  trango:k = oscil1i(0, 1, 10 * 0.2, 7)  // transient removal gate...
  delin:a = (sig + vibsig) * trango      // ...for the delayed signal
  delsig:a delayr delt                   // delay for phase filtering
  phasig:a = deltapi(delt - fazamp + afazvib - 0.0001) // scaled within defined...
  delayw delin                           // ...limits

  imax:i = 1 * p5 / 127
  k2gate:k = linenr:k(imax, 0, 1, 0.001)
  outs ((vibsig + sig + form) * gate * 2 * k2gate) / 32768, (phasig * gate * 2 * k2gate) / 32768

endin
</CsInstruments>
<CsScore>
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

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 8.8  0.66 48 100
i 2 9.4  0.66 55 80
i 2 10   0.66 60 90
i 2 10.6 0.66 63 85
i 2 11.2 0.66 67 95
i 2 11.8 0.66 72 110
i 2 12.4 0.66 70 90
i 2 13   1.32 67 80
i 2 14.2 3    48 85
i 2 14.2 3    60 85
i 2 14.2 3    63 85
i 2 14.2 3    67 85

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 17.6 0.66 48 100
i 3 18.2 0.66 55 80
i 3 18.8 0.66 60 90
i 3 19.4 0.66 63 85
i 3 20   0.66 67 95
i 3 20.6 0.66 72 110
i 3 21.2 0.66 70 90
i 3 21.8 1.32 67 80
i 3 23   3    48 85
i 3 23   3    60 85
i 3 23   3    63 85
i 3 23   3    67 85

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 4 26.4 0.66 48 100
i 4 27   0.66 55 80
i 4 27.6 0.66 60 90
i 4 28.2 0.66 63 85
i 4 28.8 0.66 67 95
i 4 29.4 0.66 72 110
i 4 30   0.66 70 90
i 4 30.6 1.32 67 80
i 4 31.8 3    48 85
i 4 31.8 3    60 85
i 4 31.8 3    63 85
i 4 31.8 3    67 85
</CsScore>
</CsoundSynthesizer>
