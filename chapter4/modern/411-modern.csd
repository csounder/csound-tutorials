<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 411-modern.csd: A Sine from a Table
// Paris Smaragdis. From The Csound Book, chapter 4. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i      = ftgen(1, 0, 512, 10, 1)  // sine
SineTable@global:i = ftgen(2, 0, 4096, 10, 1)  // sine

instr 411                                    // using table lookup
  amp:i = p4
  phase:a = oscil(p5, 440, Sine)             // in table positions: 4096 is one turn
  sine:a = table(phase, SineTable, 0, 0, 1)
  outall(sine * amp)
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  amp  index
i 411  0     2    .3   651.9
s
//ins  strt  dur  amp  index
i 411  0     2    .3   6519
s
//ins  strt  dur  amp  index
i 411  0     2    .3   65189.9
</CsScore>
</CsoundSynthesizer>
