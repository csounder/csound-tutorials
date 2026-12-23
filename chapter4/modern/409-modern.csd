<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 409-modern.csd: The Same FM, Read from a Table
// Paris Smaragdis. From The Csound Book, chapter 4. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// one cycle of the sound of instr 408, worked out once when the orchestra is loaded
ModulatedWave@global:i = ftgen(1, 0, 4096, 2, 0)
pos:i = 0
while pos < 4096 do
  angle:i = pos / 4096 * 6.2831853
  tablew(sin(angle + 15000 / 440 * (1 - cos(angle))), pos, ModulatedWave)
  pos = pos + 1
od

instr 409                                    // optimized static FM
  sig:a = oscil(0.45, 440, ModulatedWave)
  outall(sig)
endin
</CsInstruments>
<CsScore>
//ins  strt  dur
i 409  0     2
</CsScore>
</CsoundSynthesizer>
