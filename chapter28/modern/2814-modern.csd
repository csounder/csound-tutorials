<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2814-modern.csd: VPVOC with TABLESEG
// Richard Karpen. From The Csound Book, chapter 28. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Ones@global:i     = ftgen(2, 0, 512, 7, 1, 512, 1)  // all ones
Zeros@global:i    = ftgen(3, 0, 512, 7, 0, 512, 0)  // all zeros
Lowpass@global:i  = ftgen(4, 0, 512, 5, 1, 512, .001)  // lowpass
Highpass@global:i = ftgen(5, 0, 512, 7, .001, 512, 1)  // highpass

instr 2814                                   // one spectral envelope becomes another
  tableseg p5, p3, p6
  outall(vpvoc(line:k(0, p3, p4), 1, "violin.pvx") * 1)
endin
</CsInstruments>
<CsScore>
// FADES OUT
//ins   strt  dur  srcdur  table1  table2
i 2814  0     6    1       2       3

// FROM LOWPASS TO HIGHPASS
//ins   strt  dur  srcdur  table1  table2
i 2814  6.2   6    1       4       5
</CsScore>
</CsoundSynthesizer>
