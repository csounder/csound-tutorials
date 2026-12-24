<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-bp-saw-modern.csd: Bohlen-Pierce: FM Saw
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab100@global:i = ftgen(100, 0, 128, 7, 0, 128, 1)

ga1@global:a init 0
ga2@global:a init 0

gsin@global:i = ftgen(1, 0, 16384, 10, 1)

// Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gpierce@global:i = ftgen(22, 0, 32, -2, 13, 3, 261.625565, 60, 1 / 1, 4825 / 4434, 5794 / 4893, 8989 / 6976, 11146 / 7949, 3691 / 2419, 16310 / 9823, 1646 / 911, 7257 / 3691, 8680 / 4057, 19573 / 8407, 21451 / 8467, 25504 / 9251, 3)

turnon 20
instr 1999                              // the end
  event_i "e", 0, 21
endin

instr 1

  vol:k = 0.944882                      // controller 7, 0 to 1
  vol = port(vol, 0.1)

  kpan:k = 0.496063                     // controller 6, 1 to 0
  kpan = port(kpan, 0.1)

  ifc:i = cpstuni(p4, gpierce)
  imax:i = 1 * p5 / 127
  gate:k = linenr:k(imax, 0, 1, 0.01)

  amp:i = 0.188
  fm1:i = ifc
  fm2:i = ifc * 3
  fm3:i = ifc * 4
  ndx1:i = 7.5 / log(ifc)               // range from ca 2 to 1
  ndx2:i = 15 / sqrt(ifc)               // range from ca 2.6 to .5
  ndx3:i = 1.25 / sqrt(ifc)             // range from ca .2 to .038
  vib:k init 0
  timout 0, 0.75, transient             // delays vibrato for p8 seconds
  vbctl:k = linenr:k(1, 0.5, 10, 0.1)   // vibrato control envelope
  krn:k = randi:k(0.0075, 15)           // random deviation in vib width
  vib = oscili:k(vbctl * 0.03 + krn, 5.5 * vbctl, 1) // vibrato generator

transient:
  timout 0.2, 10, resume                // execute for .2 secs only
  trans:k = linsegr:k(1, 0.2, 0, 1, 0)  // transient envelope
  anoise:a = randi:a(trans, 0.2 * ifc)  // noise...
  ttack:a = oscil:a(anoise, 2000, 1)    // ...centered around 2khz

resume:
  mod1:a = oscili:a(fm1 * (ndx1 + trans), fm1, 1)
  mod2:a = oscili:a(fm2 * (ndx2 + trans), fm2, 1)
  mod3:a = oscili:a(fm3 * (ndx3 + trans), fm3, 1)
  sig:a = oscili:a(amp, (ifc + mod1 + mod2 + mod3) * (1 + vib), 1)
  sig = linenr:a(sig + ttack, 0.26, 10, 0.2)

  sig = sig * gate * vol

  sig = clip(sig, 1, 28000)
  aL:a = sig * sqrt(kpan)
  aR:a = sig * sqrt(1 - kpan)
  outs aL, aR
  vincr ga1, aL * 0.44
  vincr ga2, aR * 0.44
endin

instr 20
  denorm ga1, ga2
  Lin:a = buthp(ga1, 111)
  Rin:a = buthp(ga2, 111)
  aL:a, aR:a reverbsc Lin, Rin, 0.80, 12000, sr, 0.5, 1
  aL = clip(aL, 1, 28000)
  aR = clip(aR, 1, 28000)
  outs aL, aR
  clear ga1, ga2
endin
</CsInstruments>
<CsScore>
i 1999 0 21  // stops after 21 seconds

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
