<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1107-modern.csd: Vowel Sounds from Five Formant Filters
// Rajmil Fischman, 1997. From The Csound Book, chapter 11. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i  = ftgen(1, 0, 4096, 10, 1)  // sine wave
Drift@global:i = ftgen(2, 0, 512, 7, 0, 50, .6, 50, .8, 50, .3, 50, .7, 50, .9, 50, .4, 50, .1, 50, .01, 62, .2)  // pitch and random-rate changes

// one formant: a bandpass filter whose center and width wander at random
opcode Formant(in:a, rate:k, seed:i, center:i, spread:i, width:i):(a)
  drift:k = randi(1, rate, seed)
  xout(reson(in, center + drift * spread, width * (1 + drift), 0))
endop

instr 1107
  amp:i = p4
  freq:i = p5                          // fundamental
  attack:i = p6
  decay:i = p7
  slowest:i = p8                       // range of the random rate
  fastest:i = p9

  env:k = linen(amp, attack, p3, decay)
  move:k = oscil1i(0, 0.5, p3, Drift) + 0.5
  rate:k = slowest + (fastest - slowest) * move

  bend:i = freq / 5                  // the pitch moves by up to a fifth of its value
  harms:i = int(sr / 2 / (freq + bend))
  pulse:a = buzz(1, freq + bend * move, harms, Sine)

  form1:a = Formant(pulse, rate, 0.12, 500, 100, 30)
  form2:a = Formant(pulse, rate, 0.23, 1000, 200, 40)
  form3:a = Formant(pulse, rate, 0.34, 2000, 300, 80)
  form4:a = Formant(pulse, rate, 0.45, 3500, 500, 200)
  form5:a = Formant(pulse, rate, 0.56, 4800, 800, 400)
  mix:a = form1 + form2 + form3 + form4 + form5

  sig:a = balance(mix, poscil:a(1, freq, Sine))
  outall(env * sig)
endin
</CsInstruments>
<CsScore>
// one short sound
//ins   strt  dur  amp    frq  atk  dec  minr  maxr
i 1107  0     .5   0.15   70   .1   .1   10    15

// three together
//ins   strt  dur  amp    frq  atk  dec  minr  maxr
i 1107  1     5    0.075  490  4    .5   40    45
i 1107  1     5    0.075  615  4    .5   40    45
i 1107  3.5   7    0.075  60   .5   1.5  3     50
</CsScore>
</CsoundSynthesizer>
