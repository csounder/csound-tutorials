<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-reed-retrigger-modern.csd: Risset's Plucked Reed on the Keyboard
// Unknown author. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, .4, .3, .35, .5, .1, .2, .15, 0, .02, .05, .03)
Tab2@global:i = ftgen(2, 0, 512, 7, 0, 86, 1, 85, .8, 85, .6, 85, .7, 85, .6, 86, 0)
Tab3@global:i = ftgen(3, 0, 512, 7, 0, 86, .7, 85, .8, 85, 1, 85, .5, 85, .5, 86, 0)
Tab4@global:i = ftgen(4, 0, 512, 7, 0, 1, .6, 119, .9, 180, .7, 100, .8, 112, .6)
Tab5@global:i = ftgen(5, 0, 512, 7, 0, 1, .5, 239, .6, 272, .5)
Tab6@global:i = ftgen(6, 0, 512, 7, 0, 1, .6, 19, .9, 300, .3, 192, 0)
Tab7@global:i = ftgen(7, 0, 512, 7, 0, 1, .5, 39, .8, 260, .2, 212, 0)
Tab8@global:i = ftgen(8, 0, 513, 5, .00195, 128, .99, 128, .99, 128, .00195, 128, .00195)

// risset "reedy/plucked" #250

instr 1

  note:k = cpsmidinn(p4)
  iveloc:i = 1 * p5 / 127
  gate:k = linenr:k(iveloc / 2, 0, 0.2, 0.01)

  // i1            =         1/p3
  i1:i = 1 / 0.5
  // k1            oscil     p4, i1, p5
  k1:k = oscil:k(0.677, i1, 6)
  // a1            oscili    k1, p6, 1
  a1:a = oscili:a(k1, note, 1)
  outall a1 * gate
endin

instr 2

  note:k = cpsmidinn(p4)
  iveloc:i = 1 * p5 / 127
  gate:k = linenr:k(iveloc / 2, 0, 0.2, 0.01)

  // i1            =         1/p3
  i1:i = 1 / 0.5
  // k1            oscil     p4, i1, p5
  k1:k = oscil:k(0.677, i1, 8)
  // a1            oscili    k1, p6, 1
  a1:a = oscili:a(k1, note, 1)
  outall a1 * gate
endin

instr 3

  note:k = cpsmidinn(p4)
  iveloc:i = 1 * p5 / 127
  gate:k = linenr:k(iveloc, 0, 0.2, 0.01)

  // i1            =         1/p3
  i1:i = 1 / 0.5
  // k1            oscil     p4, i1, p5
  k1:k = oscil:k(0.113, i1, 7)
  // a1            oscili    k1, p6, 1
  a1:a = oscili:a(k1, note, 2)
  outall a1 * gate
endin
</CsInstruments>
<CsScore>
// RISSET "REEDY/PLUCKED" #250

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
</CsScore>
</CsoundSynthesizer>
