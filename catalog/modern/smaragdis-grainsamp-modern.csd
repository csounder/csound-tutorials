<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-grainsamp-modern.csd: Hello, Taken Apart
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab5@global:i = ftgen(5, 0, 512, 20, 2)  // Hanning window
Tab10@global:i = ftgen(10, 0, 131072, 1, "hellorcb.aif", 0, 4, 0)

// bug - it has to be the randh.  It used to work fine.
// rand workis fine too.  In this case, explosion at the onset!

// Rick

instr 1
  nsnd:i = 10
  basfrq:i = sr / ftlen(nsnd)  // USE ORIGINAL SAMPLE RATE OF insnd FILE
  // kamp    expseg    4000, p3/2, 4000, p3/2, 8000
  amp:k = randh:k(8000, 20)
  kpitch:k = line:k(basfrq, p3, basfrq * 4)
  dens:k = line:k(500, p3, 25)
  aoff:k = line:k(0, p3, 8000)
  poff:k = line:k(0, p3, basfrq * 0.5)
  gdur:k = line:k(0.4, p3, 0.01)
  maxgdur:i = 0.5
  sig:a = grain(amp, kpitch, dens, aoff, poff, gdur, nsnd, 5, maxgdur, 0)
  outall sig / 32768
endin
</CsInstruments>
<CsScore>
i 1 0 15
</CsScore>
</CsoundSynthesizer>
