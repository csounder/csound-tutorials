<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-01d10-rejection-sampling-modern.csd: Throw Again Until It Fits
// Martin Neukom. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 6, 1, 112, 0, 800, 0, 112, 1)
Tab3@global:i = ftgen(3, 0, 16, -2, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12)
Tab4@global:i = ftgen(4, 0, 16, 2, 1, 2, 3, 4, 5, 6, 5, 4, 3, 2, 1)
Tab5@global:i = ftgen(5, 0, 8, -2, 400, 500, 600, 800)
Tab6@global:i = ftgen(6, 0, 8, 2, .3, .8, .3, .1)

// example by martin neukom

// random number generator to a given density function
// kout random number; k_minimum,k_maximum,i_fn for a density function

opcode rand_density(kmin:k, kmax:k, ifn:i):k

loop:
  rnd1:k = random:k(0, 1)
  rnd2:k = random:k(0, 1)
  k2:k = table:k(rnd1, ifn, 1)
  if rnd2 > k2 kgoto loop
  xout kmin + rnd1 * (kmax - kmin)
endop

// random number generator to a given probability function
// kout random number
// in: i_nr number of possible values
// i_fn1 function for random values
// i_fn2 probability functionExponential: Generate a uniformly distributed number between 0 and 1 and take its natural logarithm.

opcode rand_probability(inr:i, fn1:i, fn2:i):k

loop:
  rnd1:k = random:k(0, inr)
  rnd2:k = random:k(0, 1)
  k2:k = table:k(int(rnd1), fn2, 0)
  if rnd2 > k2 kgoto loop
  kout:k = table:k(rnd1, fn1, 0)
  xout kout
endop

instr 1

  krnd:k = rand_density(400, 800, 2)
  aout:a = poscil:a(0.1, krnd, 1)
  outall aout * 8.5

endin

instr 2

  krnd:k = rand_probability(p4, p5, p6)
  aout:a = poscil:a(0.1, krnd, 1)
  outall aout * 8.5

endin
</CsInstruments>
<CsScore>
// sine
// density function
// random values and their relative probability (two dice)
// random values and their relative probability

i 1 0 10

// i2 0 10 4 5 6
</CsScore>
</CsoundSynthesizer>
