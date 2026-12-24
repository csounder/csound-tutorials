<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-vowel2-modern.csd: One Long Vowel That Changes
// Jennifer DeGruttola. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // THE CONTINUAL VOWEL SOUND

instr 1
  attack:i = 0.3
  irelease:i = 0.3
  dur:i = p3
  re1:i = p15 * p3  // p12 is vib rate p13 is vib depth
  del1:i = p14 * p3
  sus:i = p3 * (del1 + re1)
  iamp:i = ampdbfs(p4)
  freq:i = p5
  form1:i = p6
  form2:i = p7
  form3:i = p8
  form4:i = p9
  form5:i = p10
  bandwidth:i = p11
  nnh:i = sr / 2 / freq
  fun:i = 1
  cutoff:i = freq
  k3:k = linseg:k(0, del1, p13, sus, p13, re1, 0)
  k2:k = oscil:k(k3, p12, 1)
  kamp:k = linen:k(iamp, attack, dur, irelease)
  sweep:k = linseg:k(form1, dur, form2, dur, form3, dur, form4, dur, form5)
  sig:a = buzz(1, freq + k2, nnh, fun)
  filt:a = reson(sig, sweep, bandwidth)
  filt2:a = tone(filt, cutoff)
  sound:a = balance(filt2, sig)
  avoice:a = (kamp * sound) * 3.5

  outall avoice
endin
</CsInstruments>
<CsScore>
//ins st dur amp   freq fm1  fm2  fm3  fm4  fm5  bdw vrt vdp vde vre
i 1   0  10  -0.8  220  650  500  330  400  280  60  5.5 7   .6  .4
i 1   0  .   -8.8  .    1100 1750 2000 840  650  55  .   .   .   .
i 1   0  .   -13.8 .    2860 2450 2800 2800 2200 50  .   .   .   .
i 1   0  .   -12.8 .    3300 3350 3650 3250 3450 50  .   .   .   .
i 1   0  .   -19.8 .    4500 5000 5000 4500 4500 50  .   .   .   .
</CsScore>
</CsoundSynthesizer>
