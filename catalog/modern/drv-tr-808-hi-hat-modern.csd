<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-tr-808-hi-hat-modern.csd: TR-808 Hi-Hat
// Steven Cook. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 7, 1, 2048, 1, 0, 0, 2048, 0)  // Square wave

instr 1                                      // Roland TR808 Cymbal ?

  p3 = (p5=0 ? 1 : 0.15)                     // Select open or closed
  freq:i = p4 * 540                          // Tune

  env:a = expsega(0.1, 0.0005, 30000, p3 - 0.0005, 0.01) // Percussive envelope
  sqr1:a = oscil:a(1, freq, 1, -1)           // Oscillator 1
  sqr2:a = oscil:a(1, freq * 1.4471, 1, -1)  // Oscillator 2
  sqr3:a = oscil:a(1, freq * 1.6170, 1, -1)  // Oscillator 3
  sqr4:a = oscil:a(1, freq * 1.9265, 1, -1)  // Oscillator 4
  sqr5:a = oscil:a(1, freq * 2.5028, 1, -1)  // Oscillator 5
  sqr6:a = oscil:a(1, freq * 2.6637, 1, -1)  // Oscillator 6
  a808:a = sum:a(sqr1, sqr2, sqr3, sqr4, sqr5, sqr6) // Sum
  a808 = butterhp(a808, 5270)                // Highpass filter
  a808 = butterhp(a808, 5270)                // Highpass filter
  outall (a808 * env) / 48188                // Output

endin
</CsInstruments>
<CsScore>
t 0 240
i 1 0.0  1 1   1
i 1 0.5  1 1   1
i 1 1.0  1 1   1
i 1 1.5  1 1   0
i 1 2.0  1 1   1
i 1 2.5  1 1   1
i 1 3.0  1 1   1
i 1 3.5  1 1   0
i 1 4.0  1 1   1
i 1 4.5  1 1   1
i 1 5.0  1 1   1
i 1 5.5  1 1   0
i 1 6.0  1 1   1
i 1 6.5  1 1   1
i 1 7.0  1 1   1
i 1 7.5  1 1   0
i 1 8.0  1 1.2 1
i 1 8.5  1 1.2 1
i 1 9.0  1 1.2 1
i 1 9.5  1 1.2 0
i 1 10.0 1 1.2 1
i 1 10.5 1 1.2 1
i 1 11.0 1 1.2 1
i 1 11.5 1 1.2 0
i 1 12.0 1 1.2 1
i 1 12.5 1 1.2 1
i 1 13.0 1 1.2 1
i 1 13.5 1 1.2 0
i 1 14.0 1 1.2 1
i 1 14.5 1 1.2 1
i 1 15.0 1 1.2 1
i 1 15.5 1 1.2 0
e
</CsScore>
</CsoundSynthesizer>
