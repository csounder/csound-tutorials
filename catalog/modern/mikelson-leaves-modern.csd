<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-leaves-modern.csd: Bubbling Cauldron
// Eloy Anzola. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab13@global:i = ftgen(13, 0, 2049, 7, 0, 200, 1, 200, .5, 1200, .5, 448, 0)
Tab14@global:i = ftgen(14, 0, 2048, 7, 0, 1024, 1, 1024, 0)

// bubbling cauldron from cubewater , variation on kim cascone's water by eloy anzola

instr 8

  igain:i = p4
  freq:i = p5                     // must be values < or close to 1, controls pitch
  krt:k = p6                      // this is the frq of the randh output & clk osc
  pantab:i = p7

  ksh:k = randh:k(5000, krt)

  // a2       oscil     2, 100, 1           ;SINE OSC (F1) CONTROLLED BY S&H
  a2:a = rand:a(0.458)

  ksh = ksh * freq                // * .5

  a4:a = butterhp(a2, ksh)        // ,50 ;filter with s&h controling the fco
  a3:a = oscil:a(a4, 1 / p3, 13)  // a3 is the output f13 ADSR

  a3 = a3 * igain

  kpan:k = oscil:k(1, 0.14, pantab)

  outl:a = a3 * (1 - kpan)
  outr:a = a3 * kpan

  outs outl, outr

endin
</CsInstruments>
<CsScore>
//  Sta Dur Gain Fqc Krt PanTab
i 8 0   2   .8   4   40  14
</CsScore>
</CsoundSynthesizer>
