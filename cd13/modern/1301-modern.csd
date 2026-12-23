<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1301-modern.csd: A Direct Representation: the Geiger Counter
// Stephen Barrass. From The Csound Book, CD-ROM chapter 13. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Grain@global:i   = ftgen(2, 0, 128, 7, 1, 128, 0)  // a click: ramp from 1 to 0
Density@global:i = ftgen(3, 0, 128, -5, 1, 128, 100)  // exponential from 1 to 100

instr 1                            // a geiger counter
  dens:i = tablei:i(p4 * 12.7, 3)  // from 1 to 100: the density of the grains
  ar:a = grain(dens * 0.012, 600, dens, 0.03, 100, 0.01, 2, 2, 0.03)
  outall ar
endin
</CsInstruments>
<CsScore>
// A WALK: 0 2 4 5 3 7 8
//ins  strt  dur  reading
i 1    0     1    0
i 1    1     1    2
i 1    2     1    4
i 1    3     1    5
i 1    4     1    3
i 1    5     1    7
i 1    6     1    8
</CsScore>
</CsoundSynthesizer>
