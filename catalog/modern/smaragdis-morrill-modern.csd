<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-morrill-modern.csd: Morrill's Trumpet
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 7, 0.7, 124, 1, 200, 0.7, 700, 0.7)
Tab4@global:i = ftgen(4, 0, 1024, 7, 0.7, 124, 1, 300, 0.5, 150, .07, 450, 0.7)
Tab5@global:i = ftgen(5, 0, 1024, 7, 1, 1024, 1)
Tab6@global:i = ftgen(6, 0, 1024, 7, 1, 1024, 1)

instr 1

  amp:i = 0.702
  fc1:i = 250
  fc2:i = 1500
  ifm:i = 250
  imax:i = 2.66
  ratio:i = 1.8 / 2.66
  att3:i = 0.03
  att4:i = 0.03
  att5:i = 0.03
  dec3:i = 0.15
  dec4:i = 0.01
  dec5:i = 0.3
  randev:i = 0.007
  ifr:i = 125
  vibwth:i = 0.007
  vibrate:i = 7
  portdev:i = 0.03
  att1:i = 0.6
  att2:i = 0.06
  dec1:i = 0.2
  dec2:i = 0.01

  ec1:k = oscil:k(amp, 1 / p3, 2)
  ec2:k = oscil:k(amp * 0.2, 1 / p3, 2)
  kem:k = oscil:k(imax * ifm, 1 / p3, 4)
  kev:k = oscil:k(vibwth, 1 / p3, 5)
  kpd:k = oscil:k(portdev, 1 / p3, 6)

  ke1:k = linen:k(1, att1, p3, dec1)
  ke2:k = linen:k(1, att2, p3, dec2)
  ke3:k = linen:k(1, att3, p3, dec3)
  ke4:k = linen:k(1, att4, p3, dec4)
  ke5:k = linen:k(1, att5, p3, dec5)

  kpd = (kpd * ke2) + 1
  vib:k = oscil:k(ke1 * kev, vibrate, 1)
  kv:k = 1

  am:a = oscil:a(ke4 * kem, ifm * kv, 1)
  ac1:a = oscil:a(ke3 * ec1, (fc1 * kv) + am, 1)
  ac2:a = oscil:a(ke5 * ec2, (fc2 * kv) + (am * ratio), 1)

  outall ac1 + ac2
endin
</CsInstruments>
<CsScore>
// f3 0 1024 7

i 1 1 3
e
</CsScore>
</CsoundSynthesizer>
