<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-snareblock-modern.csd: Snare Block
// Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)

// ;  SnareBlock
// ; Adapted for CsoundForLive by Colman O'Reilly
// ; www.csoundforlive.com

gswitch@global:k init 0     // Switch, 0 to 2
gspton@global:k init 1.001  // Spring tone, 0.001 to 10.001
gspq@global:k init 0.251    // Spring resonance, 0.001 to 4.001
gspdec@global:k init 1.501  // Splash, 0.001 to 4.001
gphil@global:k init 0.1     // Phil collins, 0.1 to 1
gkbw@global:k init 1550     // Bandwidth, 0.001 to 5000
gcenttmp@global:k init 0    // Cents, 0 to 100
gsemi@global:k init 0       // Semitones, 0 to 12
gatt@global:k init 0.001    // Attack, 0.001 to 0.1
gdec@global:k init 0.04     // Decay, 0.001 to 0.1
gsus@global:k init 0.009449 // Sustain, 0 to 0.1
grel@global:k init 0.1      // Release, 0.001 to 0.1
seed 0

instr 2

  if gswitch == 0 then

  fqc:i = cpsmidinn(p4)

  fqc = (fqc * 0.01) + abs(i(gsemi) + (i(gcenttmp) * 0.01))

  spton:k = gspton * 0.1
  spq:k = max(gspq, 0.001)
  spdec:k = gspdec
  phil:k = gphil
  dur:i = 0.25
  iamp:i = 0.5
  panl:i = sqrt(0.5)
  panr:i = sqrt(1 - 0.5)
  rez:i = 0.9 + 1.3 * 0.1
  spmix:i = 1

  dclk:k = linseg:k(1, dur - 0.002, 1, 0.002, 0)
  aamp:a = linseg:a(1, 0.2 / fqc, 1, 0.2 / fqc, 0, dur - 0.002, 0)
  ampr:a = expseg:a(0.1, 0.002, 1, 0.2 * fqc, 0.005)

  arnd:a = rand:a(1, 0.5, 1)
  arnd = (arnd - 0.5) * 2 * ampr

  hp1:a = rezzy(arnd, 2700 * spton * fqc, 5 * spq, 1)
  hp2:a = butterbp(arnd, 2000 * spton * fqc, 500 / spq)
  hp3:a = butterbp(arnd, 5400 * spton * fqc, 500 / spq)
  ahp:a = pareq(hp1 + hp2 * 0.7 + hp3 * 0.3, 15000, 0.1, 0.707, 2)

  osc1:a = vco(1, 400, 2, 0.999, 1, 1)
  osc:a = -osc1 * aamp
  osc2:a = butterlp(osc, 12000)

  sig1:a = moogvcf(osc, fqc, 0.9 * rez)
  sig2:a = moogvcf(osc * 0.5, fqc * 2.1, 0.75 * rez)

  aout:a = (sig1 + sig2 + osc2 * 0.1 + ahp * spmix) * iamp * dclk * 2
  aout = aout * iamp

  revL:a, revR:a reverbsc aout, aout, phil, 12000

  outL:a = ((aout - phil) + revL) * dclk
  outR:a = ((aout - phil) + revR) * dclk

  outL = butterhp(outL, 500)
  outR = butterhp(outR, 500)

  outs outL * 0.23, outR * 0.23

  elseif gswitch == 1 then

  midinn:i = p4
  kcent:k = gcenttmp * 0.01
  kcf:k = cpsmidinn(midinn + gsemi + kcent)

  ampenv:k = madsr:k(i(gatt), i(gdec), i(gsus), i(grel))
  sig:a = rand:a(ampenv)
  filt:a = reson(sig, kcf, gkbw)
  aout = balance(filt, sig)

  outs (aout * 0.8) * 0.23, (aout * 0.8) * 0.23

  endif
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.66 48 100
i 2 0.6 0.66 55 80
i 2 1.2 0.66 60 90
i 2 1.8 0.66 63 85
i 2 2.4 0.66 67 95
i 2 3   0.66 72 110
i 2 3.6 0.66 70 90
i 2 4.2 1.32 67 80
i 2 5.4 3    48 85
i 2 5.4 3    60 85
i 2 5.4 3    63 85
i 2 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
