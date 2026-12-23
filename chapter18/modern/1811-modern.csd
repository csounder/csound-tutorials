<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1811-modern.csd: Two Instruments that Pass a Signal Back and Forth
// Martin Dupras. From The Csound Book, chapter 18. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8193, 10, 1)  // sine

send@global:a = init(0)
back@global:a = init(0)

instr 1823                                   // sends a sine, and plays what comes back
  send = oscil(1, p5, Sine)
  outall(linen:a(back, 0.1, p3, 0.2) * p4)
endin

instr 1824                                   // ring modulates it with another sine
  back = oscil:a(1, p5, Sine) * send
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  amp  freq
i 1823  0     4    0.6  200
i 1823  +     4    0.6  300
//ins   strt  dur  unused  freq
i 1824  0     2    0       50
i 1824  +     .    .       75
i 1824  +     .    .       150
i 1824  +     .    .       800
</CsScore>
</CsoundSynthesizer>
