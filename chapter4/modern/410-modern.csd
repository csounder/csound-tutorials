<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 410-modern.csd: A Sine from a Function Call
// Paris Smaragdis. From The Csound Book, chapter 4. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 512, 10, 1)  // sine

instr 410                                    // using function calls
  amp:i = p4
  phase:a = oscil(p5, 440, Sine)
  outall(sin(phase) * amp)
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  amp  index
i 410  0     2    .3   1
s
//ins  strt  dur  amp  index
i 410  0     2    .3   10
s
//ins  strt  dur  amp  index
i 410  0     2    .3   100
</CsScore>
</CsoundSynthesizer>
