<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// csm-volume-modern.csd: COSMO: Volume
// Alex Hofmann and Bernt Isak Wærstad. From The Csound Catalog: COSMO: Csound On Stage Musical Operator. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode Volume(ain:a, Vol0:k):a
  Vol:k = Vol0
  Vol = expcurve(Vol, 30)
  Vol = port(Vol, 0.005)
  aOut:a = ain * Vol
  xout aOut
endop

instr 1
  Level:k init 0.75                         // Level, 0 to 1
  ain:a = diskin2:a("guitar.wav", 1, 0, 1)  // the live input
  aout:a = Volume(ain, Level)
  outs aout, aout
endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
