<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 303-modern.csd: The Simplest MIDI Instrument
// Michael Berry. From The Csound Book, CD-ROM chapter 2. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 4096, 10, 1)  // sine wave

instr 303
  note:i = p4                 // the key from the score, or...
  vel:i = p5
  midinoteonkey note, vel     // ...from a MIDI keyboard
  cps:i = cpsmidinn(note)     // THE SAME AS cpsmidi
  iveloc:i = vel / 128 * 0.3  // THE SAME AS ampmidi .3
  aout:a = oscil:a(iveloc, cps, 1)
  outall aout
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  key  vel
i 303  0     0.4  60   60
i 303  0.5   0.4  64   80
i 303  1     0.4  67   100
i 303  1.5   0.4  72   127
i 303  2     2    48   90
i 303  2     2    60   90
i 303  2     2    67   90
</CsScore>
</CsoundSynthesizer>
