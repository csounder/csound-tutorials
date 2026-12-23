<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1606-modern.csd: Nine Distributions You Can Hear
// John ffitch. From The Csound Book, chapter 16. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8192, 10, 1, .3, .1)  // sine

seed(0)                                      // different every time. Try 16 instead of 0

// a random number from 0 to 1, drawn from one of nine distributions
opcode draw(kind:i):(i)
  value:i = 0
  switch kind
    case 1
      value = unirand(1)                  // uniform
    case 2
      value = linrand(1)                  // low values are likelier
    case 3
      value = (trirand(1) + 1) / 2        // triangular
    case 4
      value = (gauss(1) + 1) / 2          // Gaussian
    case 5
      value = (cauchy(40) + 1) / 2        // Cauchy
    case 6
      value = exprand(0.2)                // exponential
    case 7
      value = weibull(0.4, 3)             // Weibull
    case 8
      value = betarand(1, 0.2, 0.4)       // beta: the ends are likelier
    case 9
      value = poisson(4) / 12             // Poisson
  endsw
  xout(limit(value, 0, 1))
endop

instr 1606                                   // starts twelve notes a second
  schedkwhen(metro(12), 0, 0, 2, 0, 0.6, p4)
endin

instr 2                                      // one note, at a random pitch
  place:i = draw(p4)
  // 0 to 1 becomes three and a half octaves, in quarter tones, and left to right
  pitch:i = cpsoct(6.5 + int(place * 84) / 24)
  sound:a = oscili(expseg:k(0.2, p3, 0.0005), pitch, Sine)
  outch(1, sound * sqrt(1 - place), 2, sound * sqrt(place))
endin
</CsInstruments>
<CsScore>
// UNIFORM
//ins   strt  dur  kind
i 1606  0     5.4  1

// LINEAR
//ins   strt  dur  kind
i 1606  6     5.4  2

// TRIANGULAR
//ins   strt  dur  kind
i 1606  12    5.4  3

// GAUSSIAN
//ins   strt  dur  kind
i 1606  18    5.4  4

// CAUCHY
//ins   strt  dur  kind
i 1606  24    5.4  5

// EXPONENTIAL
//ins   strt  dur  kind
i 1606  30    5.4  6

// WEIBULL
//ins   strt  dur  kind
i 1606  36    5.4  7

// BETA
//ins   strt  dur  kind
i 1606  42    5.4  8

// POISSON
//ins   strt  dur  kind
i 1606  48    5.4  9
</CsScore>
</CsoundSynthesizer>
