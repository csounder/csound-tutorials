<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-clock-events-modern.csd: Counting Time to Start Notes
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

instr TimeLoop
  Time:k init 0
  if Time <= 0 then
  event "i", "Play", 0, random:k(1, 5)
  Time = random:k(0.3, 1.5)
  endif
  Time -= 1 / kr
endin

instr Play
  freq1:i = random:i(600, 1000)                // starting frequency
  idiff:i = random:i(100, 300)                 // difference to final frequency
  freq2:i = freq1 - idiff                      // final frequency
  Freq:k = expseg:k(freq1, p3, freq2)          // glissando
  Maxdb:i = random:i(-18, -6)                  // peak randomly between -12 and 0 dB
  Amp:k = transeg:k(ampdb(Maxdb), p3, -10, 0)  // envelope
  aTone:a = poscil:a(Amp, Freq)
  outs aTone, aTone
endin
</CsInstruments>
<CsScore>
i "TimeLoop" 0 30
</CsScore>
</CsoundSynthesizer>
