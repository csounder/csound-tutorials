<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-asymetrical-fm-modern.csd: Asymmetrical FM
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 2049, -12, 20)
Tab13@global:i = ftgen(13, 0, 4096, 9, 1, 1, 90, 2)
Tab15@global:i = ftgen(15, 0, 4096, 9, 1, 1, 0)
Tab16@global:i = ftgen(16, 0, 513, 7, 0, 128, .381966, 128, .618034, 256, 1)

// asymFMorc
instr 7, 8, 9
  setksmps 1

  sp1:i = cpspch(p5)                           // fundamental freq

  foct:i = octpch(p5)                          // freq for scaling envlps; goes to ie1

  ie:i = p3 * 0.618034
  ief:i = p3 - ie                              // these are proportions of p3(dur) for envlps
  ie1:i = p3 * ((1 / foct) * 0.51)
  ef1:i = p3 - ie1
  ieg:i = p3 * 0.9381
  ieh:i = p3 - ieg

  amp1:i = (p4 * 100) + 1                      // these are expansions of the score amps
  amp2:i = (p6 * 100) + 1
  amp3:i = (p10 * 100) + 1

  amp:k = expseg:k(amp1, ie, amp2, ief, amp3)  // amp input to aenvr (envlpx)

  ir:i = 0.618034                              // val for r
  ampr:i = (ir - (1 / ir))
  ampr1:i = 0.5 * (ir + (1 / ir))              // ampin fot the 1st modulator; goes to phase of carrier
  ampr2:i = 0.5 * ampr                         // ampin for the 2nd modulator; goes to exp & sqrt of indamp
  ndamp:i = (3.1 / sp1) * ampr                 // "index" * iampr

  via:k = oscil:k(ampr1, (sp1), 15)            // 1st oscil; goes to phase of carrier

  vib:k = oscil:k(ampr2, (sp1), 13)            // 2nd oscil; goes to table multiplier

  a3:a = tablei:a(vib + 256, 2)                // gen12 function table (1) with an oscili a-rate index +256

  scamp:a = ndamp * (1 / (sqrt(a3)))

  fdec:i = (p3 > 4 ? 0.05 : 0.102)
  enva:i = (p7 < 1 ? ie1 : ieg)
  envb:i = (p7 > 1 ? ef1 : ieh)

  envr:a = envlpx:a(amp, enva, p3, envb, 16, 0.006, fdec) // envlp for carrier

  sig:a = oscili:a(envr, sp1, 1, i(via))       // carrier

  scsig:a = a3 * scamp

  siga:a = sig * scsig

  envr = envlpx:a(siga, enva, p3, envb, 16, 0.006, fdec) // main envlp ;*10

  brf1:a = balance(sig, envr)

  envl:a = brf1

  envl1:a = envl * 0

  bout1:a = (p1=7 ? envl : envl1)
  bout2:a = (p1=8 ? envl : envl1)
  bout3:a = (p1=9 ? envl : envl1)
  bout4:a = (p9 > 0 ? bout1 * p9 : bout1)      // i07;patch to raise amps without changing FM configuration
  bout5:a = (p9 > 0 ? bout2 * p9 : bout2)      // i08
  bout6:a = (p9 > 0 ? bout3 * p9 : bout3)      // i09
  outs siga * 3, siga                          // about5*30,about4*30+about6*30
  // i07 out II; i08 out I; i09 out II

endin
</CsInstruments>
<CsScore>
// asymFMsco

i 7 0 10 .45 8.07 .00415 0 2 100 .01  // .07088 .45 .815 1. np2

e
</CsScore>
</CsoundSynthesizer>
