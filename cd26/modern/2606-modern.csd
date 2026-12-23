<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2606-modern.csd: Grains from a Cellular Automaton
// Eduardo Reck Miranda. From The Csound Book, CD-ROM chapter 26. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i        = ftgen(1, 0, 8192, 10, 1)  // SINE
Frequencies@global:i = ftgen(2, 0, 2500, -23, "chaosynth.txt")  // 2500 FREQUENCIES
Amplitudes@global:i  = ftgen(3, 0, 25, -2, 0.0067, 0.0107, 0.0174, 0.0284, 0.0305, 0.0189, 0.0116, 0.0073, 0.0043, 0.0027, 0.0046, 0.0073, 0.0119, 0.0195, 0.0305, 0.0195, 0.0119, 0.0073, 0.0046, 0.0119, 0.0305, 0.0034, 0.0089, 0.0229, 0.0305)  // 25 AMPLITUDES

instr 1                       // read the output of chaosynth
  igrain:i = 0.035            // every grain lasts 35 ms
  ndx:i = 0
next:
  freq:i = table:i(ndx, 2)    // 25 frequencies for every grain
  ivoice:i = ndx % 25
  amp:i = table:i(ivoice, 3)  // every oscillator has its own amplitude
  eventi "i", 2, int(ndx / 25) * igrain * p4, igrain * p4, amp * p5, freq * p6, ivoice % 2 + 1
  looplt ndx, 1, 2500, next
endin

instr 2                       // one grain of one oscillator
  k1:k = linseg:k(0, p3 * 0.15, 1, p3 * 0.7, 1, p3 * 0.15, 0)
  a1:a = oscili:a(p4, p5, 1)
  outch p6, a1 * k1
endin
</CsInstruments>
<CsScore>
// THE ORIGINAL
//ins  strt  dur  stretch  amp  transp
i 1    0     3.5  1        2    1

// FOUR TIMES SLOWER, AN OCTAVE LOWER
//ins  strt  dur  stretch  amp  transp
i 1    4     14   4        2    .5

// TWO OCTAVES LOWER
//ins  strt  dur  stretch  amp  transp
i 1    18.5  3.5  1        2    .25
</CsScore>
</CsoundSynthesizer>
