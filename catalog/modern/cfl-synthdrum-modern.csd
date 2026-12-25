<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-synthdrum-modern.csd: Synth Drum
// Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// ; Modeled Analog Kick Drum
// ; by Colman O'Reilly
// ; www.csoundforlive.com

gbrr@global:k init 7                      // Bit Rate Release, 2 to 7
glpfilt@global:k init 1800                // Low Pass, 20 to 5000
gcenttmp@global:k init 0                  // Cents, -100 to 100
gsemi@global:k init 0                     // Semitones, -12 to 12
seed 0

turnon 22
instr 1999                                // the end
  event_i "e", 0, 8
endin

instr 1
  setksmps 1
  // ; Analog Kick Drum

  midinn:i = p4
  kcent:k = gcenttmp * 0.01
  frq:i = cpsmidinn(midinn + i(gsemi) + i(gcenttmp) * 0.01)

  iamp:i = 1 * p5 / 127

  // ifrq cpsmidi

  att:i = frq
  sus:i = frq / 4

  lpfilt:k = tonek(glpfilt, 20)

  cps:k = linseg:k(att, 0.005, sus)       // Quick Pitch envelope
  kamp:k = expsegr:k(1, 0.5, 0.001, 0.01, 0.001) // Amplitude envelope
  kbR:k = linseg:k(2, 0.01, i(gbrr) + 1)  // BitRate envelope

  aout:a = foscil(0.9, cps, 0.25, 0.99, 3, 1)
  // out oscil .9, kcps, 1

  kin:k = downsamp(aout)                  // Downsampler
  kin = kin + 1
  kin = kin * (kbR / 2)
  kin = int(kin)
  aout = upsamp(kin)
  aout = aout * (2 / kbR) - 1
  aout = butterlp(aout, lpfilt)
  outs (aout * (kamp * iamp)) * 0.88, (aout * (kamp * iamp)) * 0.88

endin

// ; Voice "Stealing" Instrument

instr 22
  kinstr:k init 1
  kactive:k = active:k(kinstr)
  if kactive > 24 then
  turnoff2 kinstr, 1, 0.1
  endif
endin
</CsInstruments>
<CsScore>
i 1999 0 8  // stops after 8 seconds

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
