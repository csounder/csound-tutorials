<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-zucco-orchestra-modern.csd: Eight Ways to Make a Sound
// Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)
Tab2@global:i = ftgen(2, 0, 16384, 19, 0.5, 0.5, 270, 0.5)

// Esempio Cap3.1

instr 1
  a1:a = vco2(0.5, 220, 0, 0.8)                      // sawtooth
  outs a1, a1
endin

instr 2
  a1:a = bamboo(0.5, 0)                              // modello di bamboo
  outs a1, a1
endin

instr 3
  a1:a = buzz(0.5, 220, 8, 1)                        // serie di armoniche sinusoidali
  outs a1, a1
endin

instr 4
  a1:a = foscil(0.5, 220, 400, 200, 2, 1)            // sintesi fm
  outs a1, a1
endin

instr 5
  k1:k = randomi:k(260, 550, 3)
  a1:a = fof(0.5, 220, k1, 0, 50, 0.003, 0.02, 0.007, 100, 1, 2, p3) // sintesi per formanti
  outs a1, a1
endin

instr 6
  a1:a = soundin("sample1.wav")                      // sample player
  outs a1, a1
endin

instr 7
  xcite:a = oscil:a(1, 1, 1)
  a1:a = wgpluck(440, 0.5, 0.3, 0, 10, 2000, xcite)  // modello di corda pizzicata
  outs a1, a1
endin

instr 8
  a1:a = rand:a(1)                                   // rumore bianco
  a2:a = tonex(a1, 3000, 8)                          // filtro
  outs a2, a2
endin
</CsInstruments>
<CsScore>
i 1 0 3.5
s
i 2 0 3.5
s
i 3 0 3.5
s
i 4 0 3.5
s
i 5 0 3.5
s
i 6 0 3.5
s
i 7 0 3.5
s
i 8 0 3.5
</CsScore>
</CsoundSynthesizer>
