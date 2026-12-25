<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smd-stuttering-freeze-modern.csd: Stuttering Freeze
// Victor Lazzarini. From The Csound Catalog: Spectral Music Design, by Victor Lazzarini. Modern (Csound 7) style.
// From the book Spectral Music Design by Victor Lazzarini (Oxford University Press): https://find.library.upenn.edu/catalog/9978022934003681

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  siz:i = 2048
  k1:k = oscili:k(1.5, 0.8)
  kfa:k = abs(k1)
  k2:k = oscili:k(1.5, 0.7)
  kff:k = abs(k2)
  as:a = diskin2:a("fox.wav", 1, 0, 1)
  fs1:f = pvsanal(as, siz, siz / 8, siz, 1)
  outall pvsynth(pvsfreeze(fs1, kfa, kff))
endin
</CsInstruments>
<CsScore>
i 1 0 11
e
</CsScore>
</CsoundSynthesizer>
