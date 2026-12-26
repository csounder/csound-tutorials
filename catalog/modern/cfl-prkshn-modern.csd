<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-prkshn-modern.csd: Prkshn
// Unknown author. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1)
Tab2@global:i = ftgen(2, 0, 4096, 7, 0, 2048, .5, 2048, 0)

gsound@global:k init 0                  // Sound menu, 0 to 3
genv@global:k init 1                    // Envelope menu, 0 to 6
gnoisefilt_@global:k init 10000         // Noise filter cutoff, 200 to 17000
gnoisefilt@global:k init 10000
gnoisepanfreq_@global:k init 6.5        // Noise pan frequency, 0.5 to 300
gnoisepanfreq@global:k init 6.5
gchordpitch_@global:k init 140          // Chord root pitch, 10 to 5000
gchordpitch@global:k init 140
gchordphs_@global:k init 100            // Chord phase offset frequency, 0.5 to 1000
gchordphs@global:k init 100
gcompindex_@global:k init 1             // Composite FM index, 0.1 to 50
gcompindex@global:k init 1
gcompcarrier_@global:k init 620         // Composite FM carrier, 100 to 800
gcompcarrier@global:k init 620
grissetfreq_@global:k init 0.02         // Glissando frequency, 0.001 to 7
grissetfreq@global:k init 0.02
grissetosc_@global:k init 1000          // Glissando root, 400 to 2000
grissetosc@global:k init 1000

// Original GUI channel defaults; native owner reapplies current state before prime.

seed 0

turnon 10
instr 1999                              // the end
  event_i "e", 0, 12
endin

instr 10                                // from Max / MSP

  gamp@global:i = 1
  kActive:k = active(1)

  if (gsound == 0) then

  gks1@global:k = 1                     // Noise
  gks2@global:k = 0                     // Chord
  gks3@global:k = 0                     // Composite
  gks4@global:k = 0                     // Glissando

  elseif (gsound == 1) then

  gks1 = 0                              // Noise 2
  gks2 = 1                              // Chord 2
  gks3 = 0                              // Composite
  gks4 = 0                              // Glissando

  elseif (gsound == 2) then

  gks1 = 0                              // Noise 2
  gks2 = 0                              // Chord
  gks3 = 1                              // Composite 2
  gks4 = 0                              // Glissando

  elseif (gsound == 3) then

  gks1 = 0                              // Noise 2
  gks2 = 0                              // Chord
  gks3 = 0                              // Composite
  gks4 = 1                              // Glissando 2

  endif

  if (genv == 0) then

  gke1@global:k = 1
  gke2@global:k = 0
  gke3@global:k = 0
  gke4@global:k = 0
  gke5@global:k = 0
  gke6@global:k = 0
  gke7@global:k = 0

  elseif (genv == 1) then

  gke1 = 0
  gke2 = 1
  gke3 = 0
  gke4 = 0
  gke5 = 0
  gke6 = 0
  gke7 = 0

  elseif (genv == 2) then

  gke1 = 0
  gke2 = 0
  gke3 = 1
  gke4 = 0
  gke5 = 0
  gke6 = 0
  gke7 = 0

  elseif (genv == 3) then

  gke1 = 0
  gke2 = 0
  gke3 = 0
  gke4 = 1
  gke5 = 0
  gke6 = 0
  gke7 = 0

  elseif (genv == 4) then

  gke1 = 0
  gke2 = 0
  gke3 = 0
  gke4 = 0
  gke5 = 1
  gke6 = 0
  gke7 = 0

  elseif (genv == 5) then

  gke1 = 0
  gke2 = 0
  gke3 = 0
  gke4 = 0
  gke5 = 0
  gke6 = 1
  gke7 = 0

  elseif (genv == 6) then

  gke1 = 0
  gke2 = 0
  gke3 = 0
  gke4 = 0
  gke5 = 0
  gke6 = 0
  gke7 = 1

  endif

  gnoisefilt = port(gnoisefilt_, 0.1)

  gnoisepanfreq = port(gnoisepanfreq_, 0.1)

  gchordpitch = port(gchordpitch_, 0.1)

  gchordphs = port(gchordphs_, 0.1)

  gcompindex = port(gcompindex_, 0.1)

  gcompcarrier = port(gcompcarrier_, 0.1)

  grissetfreq = port(grissetfreq_, 0.1)

  grissetosc = port(grissetosc_, 0.1)

endin

instr 1                                 // Mh Perc

  // noise

  namp:k = 0.25
  nbeta:k = 1
  nnoise:a = fractalnoise(namp, nbeta)

  nfreq:k = gnoisefilt                  // 10000
  nfilt:a = butterlp(nnoise, nfreq)

  ncps:k = gnoisepanfreq                // 6.5
  npan:k = gaussi:k(1, 1, ncps)

  nleft:a, nright:a pan2 nfilt, npan

  // outs (afilt+aleft)/2, (afilt+aright)/2

  noiseleft:a = (nfilt + nleft) / 2
  noiseright:a = (nfilt + nright) / 2

  // chord

  cmod:k = lfo:k(1, gchordphs)          // 100

  ccps:k = gchordpitch                  // 140
  cfn:k = 1
  cphs:k = cmod

  cosc1:a = osciliktp(ccps, cfn, cphs)
  cosc2:a = osciliktp(ccps * 5 / 4, cfn, -cphs)

  chordleft:a = cosc1 * 0.8
  chordright:a = cosc2 * 0.8

  // outs aleft, aright

  // FM

  findex:k = gcompindex
  flfo2:k = lfo:k(10, 35, 1)
  ffreq:k = 50 * flfo2
  kfmod:k = oscili:k(findex, ffreq, 1)
  fcar:a = oscili:a(0.7, gcompcarrier * kfmod, 1) // 620

  flfo:k = lfo:k(1, 0.35, 0)
  ffilt:a = butterbp(fcar, 1000 + (flfo * 1000), 1000)

  fpan:k = lfo:k(1, 9.5)
  fpan = fpan * flfo
  fmright:a, fmleft:a pan2 ffilt, fpan

  // outs aleft, aright

  // glissando

  gcps:k = grissetfreq                  // .02

  gph1:k = phasor:k(gcps, 0)
  gph2:k = phasor:k(gcps, 0.125)
  gph3:k = phasor:k(gcps, 0.25)
  gph4:k = phasor:k(gcps, 0.375)
  gph5:k = phasor:k(gcps, 0.5)
  gph6:k = phasor:k(gcps, 0.625)
  gph7:k = phasor:k(gcps, 0.75)
  gph8:k = phasor:k(gcps, 0.875)

  gamp1:k = tablei:k(gph1 * 4096, 2)
  gamp2:k = tablei:k(gph2 * 4096, 2)
  gamp3:k = tablei:k(gph3 * 4096, 2)
  gamp4:k = tablei:k(gph4 * 4096, 2)
  gamp5:k = tablei:k(gph5 * 4096, 2)
  gamp6:k = tablei:k(gph6 * 4096, 2)
  gamp7:k = tablei:k(gph7 * 4096, 2)
  gamp8:k = tablei:k(gph8 * 4096, 2)

  goscpitch:k = grissetosc              // 1000

  gosc1:a = oscil:a(gamp1, goscpitch * (1 - gph1), 1)
  gosc2:a = oscil:a(gamp2, goscpitch * (1 - gph2), 1)
  gosc3:a = oscil:a(gamp3, goscpitch * (1 - gph3), 1)
  gosc4:a = oscil:a(gamp4, goscpitch * (1 - gph4), 1)
  gosc5:a = oscil:a(gamp5, goscpitch * (1 - gph5), 1)
  gosc6:a = oscil:a(gamp6, goscpitch * (1 - gph6), 1)
  gosc7:a = oscil:a(gamp7, goscpitch * (1 - gph7), 1)
  gosc8:a = oscil:a(gamp8, goscpitch * (1 - gph8), 1)

  // outs (aosc1+aosc3+aosc5+aosc7)/2, (aosc2+aosc4+aosc6+aosc8)/2

  glissleft:a = (gosc1 + gosc3 + gosc5 + gosc7) / 2
  glissright:a = (gosc2 + gosc4 + gosc6 + gosc8) / 2

  // envelopes

  a1:a = noiseleft
  a2:a = noiseright
  a3:a = chordleft
  a4:a = chordright
  a5:a = fmleft
  a6:a = fmright
  a7:a = glissleft
  a8:a = glissright

  mixL:a = (a1 * gks1) + (a3 * gks2) + (a5 * gks3) + (a7 * gks4)
  mixR:a = (a2 * gks1) + (a4 * gks2) + (a6 * gks3) + (a8 * gks4)

  env1:k = madsr:k(0.0001, 0.1, 1, 0.001) // sustainer
  env2:k = madsr:k(0.0001, 0.06, 0, 0.0001) // quick
  env3:k = madsr:k(0.001, 0.1, 0, 0.1)  // short
  env4:k = madsr:k(0.001, 0.2, 0, 0.2)  // med
  env5:k = madsr:k(0.001, 0.5, 0, 0.3)  // decay
  env6:k = madsr:k(0.2, 1.2, 0, 1.5)    // longer
  env7:k = madsr:k(0.4, 0.0001, 0, 0.001) // no-attack

  menv:k = (env1 * (gke1)) + (env2 * (gke2)) + (env3 * (gke3)) + (env4 * (gke4)) + (env5 * (gke5)) + (env6 * (gke6)) + (env7 * (gke7))

  mixLeft:a = mixL * menv               // *kmenv
  mixRight:a = mixR * menv              // *kmenv

  mixLeft_:a = clip(mixLeft, 2, 0.6)
  mixRight_:a = clip(mixRight, 2, 0.6)

  outs mixLeft_, mixRight_

endin

// Host Off/overflow resets sound voices, not the original control poller.
</CsInstruments>
<CsScore>
i 1999 0 12  // stops after 12 seconds
i 1 0    0.24
i 1 0.25 0.2
i 1 0.5  0.2
i 1 0.75 0.2
i 1 1    0.24
i 1 1.25 0.2
i 1 1.5  0.2
i 1 1.75 0.2
i 1 2    0.24
i 1 2.25 0.2
i 1 2.5  0.2
i 1 2.75 0.2
i 1 3    0.24
i 1 3.25 0.2
i 1 3.5  0.2
i 1 3.75 0.2
i 1 4    0.24
i 1 4.25 0.2
i 1 4.5  0.2
i 1 4.75 0.2
i 1 5    0.24
i 1 5.25 0.2
i 1 5.5  0.2
i 1 5.75 0.2
i 1 6    0.24
i 1 6.25 0.2
i 1 6.5  0.2
i 1 6.75 0.2
i 1 7    0.24
i 1 7.25 0.2
i 1 7.5  0.2
i 1 7.75 0.2
</CsScore>
</CsoundSynthesizer>
