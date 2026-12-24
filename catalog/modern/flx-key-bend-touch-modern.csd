<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-key-bend-touch-modern.csd: Pitch Bend and Aftertouch
// Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSine@global:i = ftgen(0, 0, 2^10, 10, 1) // a sine wave

instr 1
  // pitch bend
  PchBnd:k init 0            // read in pitch bend (range -2 to 2)
  Trig1:k = changed(PchBnd)  // if 'kPchBnd' changes generate a trigger
  if Trig1=1 then

  endif

  // aftertouch
  Afttch:k init 0            // read in aftertouch (range 0 to 0.9)
  Trig2:k = changed(Afttch)  // if 'kAfttch' changes generate a trigger
  if Trig2=1 then

  endif

  // create a sound
  Num:i = p4                 // read in MIDI note number
  // MIDI note number + pitch bend are converted to cycles per seconds
  Sig:a = poscil:a(0.1, cpsmidinn(Num + PchBnd), gSine)
  outall Sig * 2.3           // audio to output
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
e
</CsScore>
</CsoundSynthesizer>
