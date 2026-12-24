<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-01d13-simple-algorithmic-note-gene-modern.csd: Three Players, Weighted Dice
// Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gNotes@global:i = ftgen(0, 0, -100, -17, 0, 48, 15, 53, 30, 55, 40, 60, 50, 63, 60, 65, 79, 67, 85, 70, 90, 72, 96, 75)
gDurs@global:i = ftgen(0, 0, -100, -17, 0, 2, 30, 0.5, 75, 1, 90, 1.5)

instr 1
  Dur:k init 0.5                       // initial rhythmic duration
  Trig:k = metro(2 / Dur)              // metronome freq. 2 times inverse of duration
  Ndx:k = trandom(Trig, 0, 1)          // create a random index upon each metro 'click'
  Dur = table:k(Ndx, gDurs, 1)         // read a note duration value
  schedkwhen Trig, 0, 0, 2, 0, 1       // trigger a note!
endin

instr 2
  Note:i = table:i(rnd(1), gNotes, 1)  // read a random value from the function table
  Env:a = linsegr:a(0, 0.005, 1, p3 - 0.105, 1, 0.1, 0) // amplitude envelope
  Plk:i = random:i(0.1, 0.3)           // point at which to pluck the string
  Dtn:i = random:i(-0.05, 0.05)        // random detune
  Sig:a = wgpluck2(0.98, 0.2, cpsmidinn(Note + Dtn), Plk, 0.06)
  outall Sig * Env
endin
</CsInstruments>
<CsScore>
i 1 0    40  // start 3 long notes close after one another
i 1 0.01 40
i 1 0.02 40
e
</CsScore>
</CsoundSynthesizer>
