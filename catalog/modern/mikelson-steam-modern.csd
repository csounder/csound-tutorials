<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-steam-modern.csd: Steam
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// steam

instr 1

  sig:a init 1
  var:k = randi:k(3000, 0.7)
  freq:k = 3190 + var
  fun:a = rand:a(0.029, 1000)
  sig = butterlp(fun + 0.9 * sig, freq)
  outall sig
endin
</CsInstruments>
<CsScore>
i 1 0 20
e
</CsScore>
</CsoundSynthesizer>
