<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-record-play-table-modern.csd: Record into a Table and Play It Back
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// size for 5 seconds of recording control data
gControl@global:i = ftgen(0, 0, -5 * kr, 2, 0)
// size for 5 seconds of recording audio data
gAudio@global:i = ftgen(0, 0, -5 * sr, 2, 0)
gWave@global:i = ftgen(0, 0, 2^10, 10, 1, 0.5, 0.3, 0.1) // waveform for oscillator
seed 0

// ;recording of a random frequency movement for 5 seconds, and playing it
instr 1
  Freq:k = randomi:k(400, 1000, 1)       // random frequency
  Snd:a = poscil:a(0.2, Freq, gWave)     // play it
  outs Snd, Snd
  // ;record the k-signal with a phasor as index
  // create a writing pointer in the table,
  // moving in 5 seconds from index 0 to the end
  indx:k = phasor:k(1 / 5)
  // write the k-signal
  tablew Freq, indx, gControl, 1
endin

instr 2                                  // read the values of the table and play it with poscil
  Freq:k = poscil:k(1, 1 / 5, gControl)
  Snd:a = poscil:a(0.2, Freq, gWave)     // play it
  outs Snd, Snd
endin

instr 3                                  // record live input
  tim:k = timeinsts()                    // playing time of the instrument in seconds
  BeepEnv:k = linseg:k(0, 1, 0, 0.01, 1, 0.5, 1, 0.01, 0)
  Beep:a = oscils(0.2, 600, 0)
  outs Beep * BeepEnv, Beep * BeepEnv
  // ;record the audiosignal after 2 seconds
  if tim > 2 then
  ain:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  // create a writing pointer in the table,
  // moving in 5 seconds from index 0 to the end
  indx:a = phasor:a(1 / 5)
  // write the k-signal
  tablew ain, indx, gAudio, 1
  endif
endin

instr 4                                  // read the values from the table and play it with poscil
  Snd:a = poscil:a(0.5, 1 / 5, gAudio)
  outs Snd, Snd
endin
</CsInstruments>
<CsScore>
i 1 0  5
i 2 6  5
i 3 12 7
i 4 20 5
</CsScore>
</CsoundSynthesizer>
