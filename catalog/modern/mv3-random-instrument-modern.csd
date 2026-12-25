<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-random-instrument-modern.csd: A Different Instrument Every Time
// Unknown author. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 16384, 10, 0, .1, 0, .2, 0, .3, 0, .4, 0, .5, 0, .6, 0, .7)

ga1@global:a init 0
ga2@global:a init 0
instr 1
  kcount:k init 0
  amp:i = 0.2    // ampmidi 8000
  freq:i = 440   // cpsmidi
  krand:k = 4
  if kcount == 1000 then
  kinstr:k = rnd(krand)
  kcount = 0
  endif
  kcount = kcount + 1
  a10:a = oscili:a(amp, freq, 1)
  a11:a = pluck(amp, freq, 120, 0, 1)
  a12:a = pluck(amp, freq, 1420, 0, 1)
  a13:a = bamboo(amp, 1)
  a14:a = oscili:a(amp, freq, 2)
  if (int(kinstr) == 0) kgoto snd1
  if (int(kinstr) == 1) kgoto snd2
  if (int(kinstr) == 2) kgoto snd3
  if (int(kinstr) == 3) kgoto snd4
  if (int(kinstr) == 4) kgoto snd5
snd1:
  a1:a = a10
  kgoto output
snd2:
  a1 = a11
  kgoto output
snd3:
  a1 = a12
  kgoto output
snd4:
  a1 = a13
  kgoto output
snd5:
  a1 = a14
  kgoto output
output:
  declick:k = 1  // linsegr 0, 0.02, 1, 1 - 0.05, 1, 0.02, 0, 0.01, 0
  outs (a1) * declick, (a1) * declick
  ga1 = (a1 + ga1) / 2
  ga2 = (a1 + ga2) / 2
endin

// reverb
instr 2
  a1:a, a2:a freeverb ga1, ga2, 0.8, 0.35, sr, 0
  outs a1, a2
  ga1 = 0
  ga2 = 0
endin
</CsInstruments>
<CsScore>
i 2 0 14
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
