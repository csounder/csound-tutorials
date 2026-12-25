<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-vs-fm-three-carriers-modern.csd: Virtual Sound: One Modulator, Three Carriers
// Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Modern (Csound 7) style.
// From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// fm1.orc
instr 1
  camp:i = p4                                        // 1st carrier amp
  cfrq:i = p5                                        // 1st carrier freq
  mfrq:i = p6                                        // modulator freq
  ndx:i = p7                                         // max index value
  camp2:i = p8                                       // 2nd carrier amp
  cfrq2:i = p9                                       // 2nd carrier freq
  camp3:i = p10                                      // 3rd carrier amp
  cfrq3:i = p11                                      // 3rd carrier freq

  envcar:k = linseg:k(0, p3 / 2, camp, p3 / 2, 0)    // 1st indx envelope
  envcar2:k = linseg:k(0, p3 / 2, camp2, p3 / 2, 0)  // 2nd indx envelope
  envcar3:k = linseg:k(0, p3 / 2, camp3, p3 / 2, 0)  // 3rd indx evnelope
  envindx:k = linseg:k(0, p3 / 4, ndx, p3 / 4, 0, p3 / 4, ndx, p3 / 4, 0)

  car1:a = foscili(envcar, 1, cfrq, mfrq, envindx, 1)
  car2:a = foscili(envcar2, 1, cfrq2, mfrq, envindx, 1)
  car3:a = foscili(envcar3, 1, cfrq3, mfrq, envindx, 1)

  outall car1 + car2 + car3

endin
</CsInstruments>
<CsScore>
// fm1.sco
//      icamp icfrq imfrq indx icamp2   icfrq2  icamp3  icfrq3
i 1 0  6 .322 100 100 5 .322 200 .215 300
i 1 7  6 .322 100 113 5 .322 258 .215 356
i 1 14 6 .322 100 107 5 .322 111 .215 117
</CsScore>
</CsoundSynthesizer>
