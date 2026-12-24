<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-03c02-modern.csd: A Gate That Opens by Chance
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// example by joachim heintz

seed 0                          // random values each time different
gTone@global:i = ftgen(0, 0, 2^10, 10, 1, 0.5, 0.3, 0.1)

instr 1
  Gate:k = randomi:k(0, 1, 3)   // moves between 0 and 1 (3 new values per second)
  Freq:k = randomi:k(300, 800, 1) // moves between 300 and 800 hz (1 new value per sec)
  kdB:k = randomi:k(-12, 0, 5)  // moves between -12 and 0 dB (5 new values per sec)
  Sig:a = oscil3:a(1, Freq, gTone)
  Vol:k init 0
  if Gate > 0.5 then            // if kGate is larger than 0.5
  Vol = ampdb(kdB)              // open gate
  else
  Vol = 0                       // otherwise close gate
  endif
  Vol = port(Vol, 0.02)         // smooth volume curve to avoid clicks
  aOut:a = Sig * Vol
  outs aOut, aOut
endin
</CsInstruments>
<CsScore>
i 1 0 30
</CsScore>
</CsoundSynthesizer>
