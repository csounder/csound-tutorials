<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-bp-strings-four-modern.csd: Bohlen-Pierce: Four Strings
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // Sine
Tab3@global:i = ftgen(3, 0, 1024, 10, 1, 0, .3, 0, .2, 0, .14, 0, .111)  // Square
Tab4@global:i = ftgen(4, 0, 1024, 10, 1, 1, 1, 1, .7, .5, .3, .1)  // Pulse
Tab5@global:i = ftgen(5, 0, 1024, 10, 1, 0, .111, 0, .04, 0, .02, 0, .012)  // Triangle
Tab6@global:i = ftgen(6, 0, 1024, 10, 1, .5, .3, .25, .2, .167, .14, .125, .111)  // Sawtooth

ga1@global:a init 0
ga2@global:a init 0

// Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gpierce@global:i = ftgen(2, 0, 32, -2, 13, 3, 261.625565, 60, 1 / 1, 4825 / 4434, 5794 / 4893, 8989 / 6976, 11146 / 7949, 3691 / 2419, 16310 / 9823, 1646 / 911, 7257 / 3691, 8680 / 4057, 19573 / 8407, 21451 / 8467, 25504 / 9251, 3 / 1)

turnon 20
instr 1999            // the end
  event_i "e", 0, 44
endin

instr 1
  vol:k = 0.708661    // controller 7, 0 to 1
  vol = port(vol, 0.1)

  kpan:k = 0.496063   // controller 10, 1 to 0
  kpan = port(kpan, 0.1)

  depth:k = 0.496063  // controller 11, 1 to 0
  depth = port(depth, 0.1)

  amp:i = 10000 * p5 / 127
  frq:i = cpstuni(p4, gpierce)
  gate:k = madsr:k(0.06, 0.21, 0.78, 2)

  lfodel:i = 0.2
  lfodepth:i = 0.5
  lfofunc:i = 1
  lfofreq:i = 4.000

  timout 0, lfodel, output
  rndz:k = randi:k(0.5, 15)
  klfo:k = oscil:k(lfodepth + rndz, lfofreq, lfofunc)
output:

  sig1:a = pluck(amp, frq + klfo, frq, 0, 1)
  sig2:a = pluck(amp, frq + klfo - 0.0008, frq, 4, 1)
  sig3:a = pluck(amp, frq + klfo + 0.0008, frq, 3, 1)
  sig4:a = pluck(amp, frq, frq, 5, 2, 2)

  flt1:a = butbp(sig1 + sig2 + sig3 + sig4, 8110, 800)
  flt2:a = butbp(sig1 + sig2 + sig3 + sig4, 2220, 100)
  flt3:a = butbp(sig1 + sig2 + sig3 + sig4, 600, 200)
  flt4:a = butbp(sig1 + sig2 + sig3 + sig4, 261.625, 120)

  mix:a = flt1 + flt2 + flt3 + flt4

  sig:a = dcblock(mix * gate)

  sig = clip(sig, 1, 22000)

  Left:a = sig * sqrt(kpan)
  Right:a = sig * sqrt(1 - kpan)

  Front:k = sqrt(depth)
  Back:k = sqrt(1 - depth)

  ga1 = ga1 + Left * 0.43
  ga2 = ga2 + Right * 0.43

  outs (Left * Front + Left * Back) / 84021, (Right * Front + Right * Back) / 84021
endin

instr 20
  denorm ga1, ga2
  Lin:a = buthp(ga1, 111)
  Rin:a = buthp(ga2, 111)
  aL:a, aR:a reverbsc Lin, Rin, 0.850, 12000, sr, 0.5, 1
  aL = clip(aL, 1, 30000)
  aR = clip(aR, 1, 30000)
  outs (aL * 0.6 + aL) / 84021, (aR * 0.6 + aR) / 84021
  ga1 = 0
  ga2 = 0
endin
</CsInstruments>
<CsScore>
i 1999 0 44  // stops after 44 seconds
// f2 is gipierce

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
