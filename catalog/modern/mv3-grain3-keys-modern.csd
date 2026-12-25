<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-grain3-keys-modern.csd: Grain Cloud Keyboard
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab10@global:i = ftgen(10, 0, 4096, 10, 1, 0.5, 0.333333, 0.25, 0.2, 0.166667, 0.142857, 0.125, 0.111111, 0.1)
Tab11@global:i = ftgen(11, 0, 4096, 10, 1, 0, 0.333333, 0, 0.2, 0, 0.142857, 0, 0.111111, 0, 0.090909)
Tab12@global:i = ftgen(12, 0, 4096, 10, 1, 0.111111, 0, 0.04, 0, 0.020408, 0, 0.012346, 0, 0.008197)
Tab13@global:i = ftgen(13, 0, 4096, 10, 1, 0, 0, 0, .1, .1, .1, .1, .1, .1)
Tab14@global:i = ftgen(14, 0, 4096, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1)
Tab15@global:i = ftgen(15, 0, 4096, 10, 1, 0, 1, 0, 1, 0, 1, 0, .1)
Tab16@global:i = ftgen(16, 0, 4096, 10, 1, .9, .8, .7, .6, .5, .4, .3, .2, .1)
Tab17@global:i = ftgen(17, 0, 4096, 10, 1, .1, .2, .4, .1)
Tab18@global:i = ftgen(18, 0, 4096, 10, 1, 0, .1, .2, .3, .2, .1)
Tab19@global:i = ftgen(19, 0, 4096, 10, 1, 0, 0, 0, 1, 0, 0, 0, 1)
Tab20@global:i = ftgen(20, 0, 4096, 10, 1)

// Esempio Cap.9.2_grain3.csd

gsig1@global:a init 0                // riverbero
gsig2@global:a init 0

gWin1@global:i = ftgen(1, 0, 4096, 20, 1, 1) // Hamming

turnon 2                             // riverbero sempre attivo

opcode Granular(cps:i, fmd:k, gdur:k, dens:k, kfn:k, wfn:i):a

  kphs:k = 0.5
  pmd:k = 0.5
  frpow:k = 0
  prpow:k = randomi:k(0.02, 0.5, 2)  // distribution
  iseed:i = 2
  ovrlp:i = 100

  agrain:a = grain3(cps, kphs, fmd, pmd, gdur, dens, ovrlp, kfn, wfn, frpow, -prpow, iseed, 64)

  xout agrain

endop
instr 1999                           // the end
  event_i "e", 0, 11
endin

instr 1

  amp:i = 1 * p5 / 127
  cps:i = cpsmidinn(p4)

  fmd:k init 1                       // controller 1, 1 to 1000
  gdur:k init 0.0105                 // controller 2, .001 to .02
  kfn:k init 15                      // controller 3, 10 to 20
  dens:k init 25.5                   // controller 4, 1 to 50
  band:k init 6050                   // controller 5, 100 to 12000

  winenv:i = 1

  // reinizializza il processo quando kfn cambia valore
  change:k = changed(kfn)
  if kfn=1 then
  reinit trig
  endif
trig:

  // crea intervalli di tempo diversi tra un grano e il successivo
  krnd:k = randomh:k(1, dens, 10)

  // sintesi granulare

  agrain:a = Granular(cps, fmd, gdur, int(krnd) + birnd(0.1), int(kfn), winenv)

  // filtro passa alto
  filt:a = butterhp(agrain, band)

  // aggiusta il livello del segnale in relazione al segnale filtrato
  aout:a = balance(filt, agrain)

  // limiter per evitare il clip
  aclip:a = clip(aout, 2, 0.9)

  // autopan random
  kpan:k = jspline:k(1, 1, 5)
  aL:a, aR:a pan2 aclip, kpan

  // inviluppo
  kadsr:k = mxadsr:k(0.01, 0.7, 0.4, 0.2)

  outs (aL * kadsr) * amp, (aR * kadsr) * amp

  vincr gsig1, (aL * kadsr) * amp
  vincr gsig2, (aR * kadsr) * amp

endin

instr 2                              // reverb

  aL:a, aR:a reverbsc gsig1, gsig2, 0.75, 16000

  outs aL, aR

  clear gsig1, gsig2

endin
</CsInstruments>
<CsScore>
i 1999 0 11  // stops after 11 seconds

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
