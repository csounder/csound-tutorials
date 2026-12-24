<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-grainer-modern.csd: Rain on a Roof of FM
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, -5, 1, 256, 10, 256, 100, 256, 4000, 256, 1)
Tab3@global:i = ftgen(3, 0, 4096, 7, 0, 3072, 0, 512, 1, 512, 0)
Tab4@global:i = ftgen(4, 0, 4096, 7, 0, 512, 1, 512, 0, 3072, 0)

instr 1

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)
  irate:i = p6
  pulse1:i = p7
  pulse2:i = p8

  krate:k = oscil:k(1, 1 / dur, p6)
  amp1:k = oscil:k(amp, krate, pulse1)
  amp2:k = oscil:k(amp, krate, pulse2)

  // Amp     Fqc   Car   Mod   MAmp           Wave
  afout:a = foscil(amp1, fqc, 1, 2.72, 1 + 3 * (1 + amp2), 1)
  rnd1:a = rand:a(amp2)
  rout:a = butterbp(rnd1, fqc, fqc / 2)

  outs afout + rout * 16, afout + rout * 16

endin
</CsInstruments>
<CsScore>
//  Sta Dur Amp  Pitch Rate Pulse1 Pulse2
i 1 0   8   .244 8.00  2    3      4
</CsScore>
</CsoundSynthesizer>
