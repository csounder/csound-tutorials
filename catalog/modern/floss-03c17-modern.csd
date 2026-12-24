<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-03c17-modern.csd: Falling Tones, Each One a New Note
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// example by joachim heintz

gSine@global:i = ftgen(0, 0, 2^10, 10, 1)

instr 1
loop:
  durloop:i = random:i(0.5, 2)         // duration of each loop
  timout 0, durloop, play
  reinit loop
play:
  durins:i = random:i(1, 5)            // duration of the triggered instrument
  event_i "i", 2, 0, durins            // triggers instrument 2
endin

instr 2
  freq1:i = random:i(600, 1000)        // starting frequency
  idiff:i = random:i(100, 300)         // difference to final frequency
  freq2:i = freq1 - idiff              // final frequency
  Freq:k = expseg:k(freq1, p3, freq2)  // glissando
  Maxdb:i = random:i(-12, 0)           // peak randomly between -12 and 0 dB
  Amp:k = transeg:k(ampdb(Maxdb), p3, -10, 0) // envelope
  aTone:a = poscil:a(Amp, Freq, gSine)
  outs aTone * 0.86, aTone * 0.86
endin
</CsInstruments>
<CsScore>
i 1 0 30
</CsScore>
</CsoundSynthesizer>
