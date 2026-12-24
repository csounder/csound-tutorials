<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-zucco-4-phase-operators-modern.csd: Four Phase Modulation Operators
// Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)
Tab2@global:i = ftgen(2, 0, 129, -7, 0, 128, 1)

// Esempio Cap.7.6_4phasemod

instr 1           // Phase modulation instrument with 4 operators

  carfreq:i = p5
  amp:i = p4

  car:a init 0    // init car1 per feedback
  car2:a init 0   // init car2 per feedback
  car3:a init 0   // init car3 per feedback
  car4:a init 0   // init car4 per feedback

  feed:k = randomi:k(0, p6, 2) // feedback

  // modulanti
  modfreq:k = p7  // mod. freq.
  modfreq2:k = p8
  modfreq3:k = p9
  modfreq4:k = p10
  // indice di modulazione
  index:k = p11
  index2:k = p12
  index3:k = p13
  index4:k = p14

  // operatori

  // OP1
  envindex:k = adsr:k(1, 0.2, 0.7, 0.2)
  modulator:a = oscili:a(index * envindex, modfreq * carfreq, 1)
  phase:a = phasor:a(carfreq)
  car = tablei:a(phase + modulator + (car * feed), 1, 1, 0, 1)

  // OP2
  envindex2:k = adsr:k(0.01, 0.4, 0.7, 0.6)
  modulator2:a = oscili:a(index2 * envindex2, modfreq2 * carfreq, 1)
  phase = phasor:a(carfreq)
  car2 = tablei:a(phase + modulator2 + (car2 * feed), 1, 1, 0, 1)

  // OP3
  envindex3:k = adsr:k(1, 0.2, 0.9, 1)
  modulator3:a = oscili:a(index3 * envindex3, modfreq3 * carfreq, 1)
  phase = phasor:a(carfreq)
  car3 = tablei:a(phase + modulator3 + (car3 * feed), 1, 1, 0, 1)

  // OP4
  envindex4:k = adsr:k(0.4, 0.2, 1, 1)
  modulator4:a = oscili:a(index4 * envindex4, modfreq4 * carfreq, 1)
  phase = phasor:a(carfreq)
  car4 = tablei:a(phase + modulator4 + (car4 * feed), 1, 1, 0, 1)

  algo:k = p15    // sceglie l'algoritmo

  // Algorithm1 (OP1)
  if algo=1 then  // se kalgo = 1 seleziona una combinazione di operatori
  aout:a = car
  // Algorithm2 (OP1+OP2)
  elseif algo=2 then
  aout = (car + car2) / 2
  // Algorithm3 (OP1+OP3)
  elseif algo=3 then
  aout = (car + car3) / 2
  // Algorithm4 (OP1+OP4)
  elseif algo=4 then
  aout = (car + car4) / 2
  // Algorithm5 (OP1+OP2+OP3)
  elseif algo=5 then
  aout = (car + car2 + car3) / 3
  // Algorithm6 (OP2+OP3+OP4)
  elseif algo=6 then
  aout = (car2 + car3 + car4) / 3
  // Algorithm7 (OP1+OP2+OP3+OP4)
  elseif algo=7 then
  aout = (car + car2 + car3 + car4) / 4
  endif
  // random pan
  rndpan:k = randomi:k(0, 1, 4)
  aR:a, aL:a pan2 aout * amp, rndpan
  envamp:k = adsr:k(1, 1, 0.2, 1)
  outs aR * envamp, aL * envamp
endin
</CsInstruments>
<CsScore>
// p4 = amp
// p5 = freq
// p6 = feedback
// p7,p8,p9,p10 = modulante
// p11,p12,p13,p14 = indice di modulazione
// p15 = sceglie l'algoritmo

// a linear rising envelope

i 1 0 5 .8 110 .09 1 2 .1 .2 .1 .2 .3 .4 1
s

i 1 0 5 .8 110 .09 1 2 .1 .2 1.1 1.2 1.3 1.4 2
s

i 1 0 5 .8 110 .09 2 4 6 8 1.1 1.2 1.3 1.4 3
s

i 1 0 5 .8 110 .09 9 8 7 6 2 2 2 2 7
s
</CsScore>
</CsoundSynthesizer>
