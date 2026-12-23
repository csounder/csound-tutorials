<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-envelopefilter-modern.csd: Envelope Follower and Moog Filter
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1               // Moog VCF With Envelope Follower.

  levl:i = p4 * 0.38  // Output level
  depth:i = p5        // Sweep depth
  rez:i = p6          // Resonance

  ain:a = soundin("dl_break1.aif")
  a2:a = follow(ain, 0.025)
  a3:a = butterlp(a2, 25)
  vcf:a = moogvcf(ain, (a3 * 4096) * depth, rez, 1)

  outall vcf * levl

endin
</CsInstruments>
<CsScore>
//  Strt Leng Levl Depth Rez
i 1 0.00 1.47 5.00 1.00  0.91
e
</CsScore>
</CsoundSynthesizer>
